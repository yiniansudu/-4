import ctypes as c
import time
from ctypes import wintypes as w


LRESULT = c.c_ssize_t
WNDPROC = c.WINFUNCTYPE(LRESULT, w.HWND, w.UINT, w.WPARAM, w.LPARAM)
WINEVENTPROC = c.WINFUNCTYPE(None, w.HANDLE, w.DWORD, w.HWND, w.LONG, w.LONG, w.DWORD, w.DWORD)
EVENT_SYSTEM_MINIMIZESTART, EVENT_SYSTEM_MINIMIZEEND = 0x0016, 0x0017
EVENT_SYSTEM_FOREGROUND = 0x0003
EVENT_OBJECT_LOCATIONCHANGE = 0x800B
TITLE = '造梦西游4 · 探索版'
CLASS = 'ZaomengExplorerCaption'
WM_MOUSEACTIVATE, MA_NOACTIVATE = 0x0021, 3
WM_TIMER, WM_NCHITTEST, WM_SYSCOMMAND = 0x0113, 0x0084, 0x0112
SWP_ASYNCWINDOWPOS = 0x4000


class WindowClass(c.Structure):
    _fields_ = [('size', w.UINT), ('style', w.UINT), ('proc', WNDPROC),
                ('class_extra', c.c_int), ('window_extra', c.c_int),
                ('instance', w.HINSTANCE), ('icon', w.HANDLE), ('cursor', w.HANDLE),
                ('background', w.HANDLE), ('menu', w.LPCWSTR), ('name', w.LPCWSTR),
                ('small_icon', w.HANDLE)]


def session_command(win, game, source, magpie, command):
    """Dispatch Magpie's own shortcut command synchronously, only for this AIR."""
    find = win('FindWindowExW', w.HWND, w.HWND, w.HWND, w.LPCWSTR, w.LPCWSTR)
    pid_of = win('GetWindowThreadProcessId', w.DWORD, w.HWND, c.POINTER(w.DWORD))
    foreground = win('GetForegroundWindow', w.HWND)
    enabled = win('IsWindowEnabled', w.BOOL, w.HWND)
    iconic = win('IsIconic', w.BOOL, w.HWND)
    send = win('SendMessageTimeoutW', c.c_size_t, w.HWND, w.UINT, w.WPARAM,
               w.LPARAM, w.UINT, w.UINT, c.POINTER(c.c_size_t))
    hwnd = None
    while magpie.poll() is None and game.poll() is None:
        hwnd = find(w.HWND(-3), hwnd, 'Magpie_Hotkey', None)
        if not hwnd:
            return False
        pid = w.DWORD()
        pid_of(hwnd, c.byref(pid))
        if pid.value != magpie.pid:
            continue
        if hasattr(magpie, 'available_for') and not magpie.available_for(source):
            return False
        pid_of(source, c.byref(pid))
        if pid.value != game.pid or not enabled(source) or iconic(source) or foreground() != source:
            return False
        result = c.c_size_t()
        # WM_HOTKEY is the Magpie control channel. No input injection or global shortcut.
        return bool(send(hwnd, 0x0312, command, 0, 2, 500, c.byref(result)))
    return False


class WindowBar:
    surface = None
    background = False
    restore_after = 0.0
    restore_attempts = 0
    had_windowed = False
    live_output = None
    live_since = None
    last_output_mode = None
    fullscreen_transition_since = None
    layout_retries = 0
    native_title = False
    track_destination = False
    geometry_dirty = True
    last_geometry = None
    fullscreen_toggle_until = 0.0
    last_f11 = False
    last_escape = False

    def __init__(self, win, source, game, magpie, scaled_window, capture_window, *, explore=False, track_destination=False, native_title=False):
        self.win, self.source = win, source
        self.explore = explore
        self.track_destination = track_destination
        self.native_title = native_title
        self.title_suppressed = False
        self.maximize_pending = False
        # launch.py has already seen a windowed output before constructing us.
        self.had_windowed = explore
        # Keep Magpie alive while another application occludes the game.  The
        # former DirectSurface fallback resized AIR and caused a blurred frame
        # on return to the desktop.
        self.surface = None
        self.activation = dict(attempts=0, refused=0, modal=0, caption=0)
        self.enabled = win('IsWindowEnabled', w.BOOL, w.HWND)
        self.visible = win('IsWindowVisible', w.BOOL, w.HWND)
        self.popup = win('GetLastActivePopup', w.HWND, w.HWND)
        self.owner = win('GetWindow', w.HWND, w.HWND, w.UINT)
        self.game, self.magpie, self.scaled_window = game, magpie, scaled_window
        self.capture_window = capture_window
        self.was_minimized = False
        self.minimize_sent = 0.0
        self.last_output_mode = None
        self.fullscreen_transition_since = None
        self.restore_pending = False
        self.ready_since = None
        self.restore_hook = None
        self.foreground_hook = None
        self.caption = None
        self.timer = 0
        self.full = False
        self.geometry_dirty = True
        self.last_geometry = None
        self.fullscreen_toggle_until = 0.0
        self.last_f11 = False
        self.last_escape = False
        self.collapsed = True
        self.strip_until = 0.0
        self.await_leave = False
        self.foreign_since = None
        self.obstruction = None
        self.suspend_time = 0.0
        self.suspended = None
        self.f10 = False
        self.frame_inset = 0
        self.frame_left_inset = 0
        self.frame_right_inset = 0
        self.key = win('GetAsyncKeyState', c.c_short, w.INT)
        self.pointer = win('GetCursorPos', w.BOOL, c.POINTER(w.POINT))
        self.frame_bounds = c.WinDLL('dwmapi').DwmGetWindowAttribute
        self.frame_bounds.argtypes = [w.HWND, w.DWORD, c.c_void_p, w.DWORD]
        self.drag = None
        self.placement = None
        self.shown = False
        self.last_active = 0.0
        self.post = win('PostMessageW', w.BOOL, w.HWND, w.UINT, w.WPARAM, w.LPARAM)
        self.foreground = win('GetForegroundWindow', w.HWND)
        self.focus = win('SetForegroundWindow', w.BOOL, w.HWND)
        self.get_rect = win('GetWindowRect', w.BOOL, w.HWND, c.POINTER(w.RECT))
        self.move = win('SetWindowPos', w.BOOL, w.HWND, w.HWND, w.INT, w.INT, w.INT, w.INT, w.UINT)
        self.get_prop = win('GetPropW', w.HANDLE, w.HWND, w.LPCWSTR)
        self.find_child = win('FindWindowExW', w.HWND, w.HWND, w.HWND, w.LPCWSTR, w.LPCWSTR)
        self.get_pid = win('GetWindowThreadProcessId', w.DWORD, w.HWND, c.POINTER(w.DWORD))
        self.show = win('ShowWindow', w.BOOL, w.HWND, w.INT)
        self.iconic = win('IsIconic', w.BOOL, w.HWND)
        self.send_timeout = win('SendMessageTimeoutW', c.c_size_t, w.HWND, w.UINT, w.WPARAM,
                                w.LPARAM, w.UINT, w.UINT, c.POINTER(c.c_size_t))
        self.unhook = win('UnhookWinEvent', w.BOOL, w.HANDLE)
        self.event_callback = WINEVENTPROC(self.on_restore_event)
        self.dpi = win('GetDpiForWindow', w.UINT, w.HWND)
        self.metric = win('GetSystemMetricsForDpi', w.INT, w.INT, w.UINT)
        self.default = win('DefWindowProcW', LRESULT, w.HWND, w.UINT, w.WPARAM, w.LPARAM)
        self.callback = WNDPROC(self.on_message)
        get_module = c.WinDLL('kernel32', use_last_error=True).GetModuleHandleW
        get_module.argtypes, get_module.restype = [w.LPCWSTR], w.HMODULE
        self.instance = get_module(None)
        load_cursor = win('LoadCursorW', w.HANDLE, w.HINSTANCE, c.c_void_p)
        get_class_icon = win('GetClassLongPtrW', c.c_size_t, w.HWND, w.INT)
        load_icon = win('LoadIconW', w.HANDLE, w.HINSTANCE, c.c_void_p)
        icon = get_class_icon(source, -14) or load_icon(None, 32512)
        cls = WindowClass(c.sizeof(WindowClass), 8, self.callback, 0, 0, self.instance,
                          icon, load_cursor(None, 32512), None, None, CLASS, icon)
        register = win('RegisterClassExW', w.ATOM, c.POINTER(WindowClass))
        self.unregister = win('UnregisterClassW', w.BOOL, w.LPCWSTR, w.HINSTANCE)
        self.destroy = win('DestroyWindow', w.BOOL, w.HWND)
        self.post_quit = win('PostQuitMessage', None, w.INT)
        self.quit = False
        self.kill_timer = win('KillTimer', w.BOOL, w.HWND, c.c_size_t)
        if not register(c.byref(cls)):
            raise c.WinError(c.get_last_error())
        create = win('CreateWindowExW', w.HWND, w.DWORD, w.LPCWSTR, w.LPCWSTR, w.DWORD,
                     w.INT, w.INT, w.INT, w.INT, w.HWND, w.HMENU, w.HINSTANCE, c.c_void_p)
        # Use the OS-drawn frame, caption and caption buttons.
        self.caption = create(0x08000000, CLASS, TITLE, 0x00CF0000, 0, 0, 600, 100,
                              source, None, self.instance, None)
        if not self.caption:
            code = c.get_last_error()
            self.unregister(CLASS, self.instance)
            raise c.WinError(code)
        set_timer = win('SetTimer', c.c_size_t, w.HWND, c.c_size_t, w.UINT, c.c_void_p)
        self.timer = set_timer(self.caption, 1, 50, None)
        if not self.timer:
            code = c.get_last_error()
            self.dispose()
            raise c.WinError(code)

        hook = win('SetWinEventHook', w.HANDLE, w.DWORD, w.DWORD, w.HMODULE, WINEVENTPROC,
                   w.DWORD, w.DWORD, w.DWORD)
        self.restore_hook = hook(EVENT_SYSTEM_MINIMIZESTART, EVENT_SYSTEM_MINIMIZEEND,
                                 None, self.event_callback, game.pid, 0, 0)
        self.activation_callback = WINEVENTPROC(self.on_output_foreground)
        self.foreground_hook = hook(EVENT_SYSTEM_FOREGROUND, EVENT_SYSTEM_FOREGROUND,
                                    None, self.activation_callback, magpie.pid, 0, 0)
        # Geometry notifications mark the caption dirty.  The timer remains for
        # lifecycle and key-edge checks and never repositions an unchanged bar.
        self.geometry_callback = WINEVENTPROC(self.on_geometry_event)
        self.geometry_hook = hook(EVENT_OBJECT_LOCATIONCHANGE, EVENT_OBJECT_LOCATIONCHANGE,
                                  None, self.geometry_callback, 0, 0, 0)

    def on_geometry_event(self, hook, event, hwnd, obj, child, thread, timestamp):
        if obj or child or not hwnd:
            return
        if hwnd == self.source or hwnd == self.caption or hwnd == self.scaled_window():
            self.geometry_dirty = True

    def on_output_foreground(self, hook, event, hwnd, obj, child, thread, timestamp):
        if hwnd and not obj and not child and hwnd == self.scaled_window():
            self.activate_source(hwnd)

    def activate_source(self, scaled):
        if (not self.drag and time.monotonic() >= self.minimize_sent
                and self.game.poll() is None and not self.iconic(self.source)
                and self.get_prop(scaled, 'Magpie.Windowed') and self.foreground() == scaled):
            self.return_focus(scaled)

    def return_focus(self, origin):
        if not self.explore:
            return self.focus(self.source)
        if (not origin or self.drag or self.game.poll() is not None or self.iconic(self.source)
                or time.monotonic() < self.minimize_sent):
            return False
        target = self.source
        if not self.enabled(target):
            # A disabled AIR owner must not be raised over its own dialog.
            target = self.popup(self.source)
            pid = w.DWORD()
            if not target or self.owner(target, 4) != self.source:
                return False
            self.get_pid(target, c.byref(pid))
            if pid.value != self.game.pid or not self.enabled(target) or not self.visible(target):
                return False
            self.activation['modal'] += 1
        if self.foreground() != origin:
            return False
        self.activation['attempts'] += 1
        if not self.focus(target):
            self.activation['refused'] += 1
            return False
        return True

    def on_restore_event(self, hook, event, hwnd, obj, child, thread, timestamp):
        if hwnd != self.source or obj or child:
            return
        if event == EVENT_SYSTEM_MINIMIZESTART:
            self.was_minimized = True
            self.hide()
        elif self.was_minimized:
            self.restore_pending = True
            self.ready_since = None
            self.geometry_dirty = True

    def hide(self):
        if self.shown:
            self.show(self.caption, 0)
            self.shown = False

    def fullscreen(self):
        return self.toggle_fullscreen()

    def source_title(self, show):
        # Magpie 0.13 captures the client only for WS_THICKFRAME without
        # WS_CAPTION. Keep the AIR client and its pixel mapping unchanged.
        if not self.native_title or self.title_suppressed == (not show):
            return True
        pid = w.DWORD()
        self.get_pid(self.source, c.byref(pid))
        if pid.value != self.game.pid or self.game.poll() is not None:
            return False
        get = self.win('GetWindowLongW', w.LONG, w.HWND, w.INT)
        put = self.win('SetWindowLongW', w.LONG, w.HWND, w.INT, w.LONG)
        style = get(self.source, -16)
        caption = 0x00c00000
        if not show and (style & 0x00c40000) != 0x00c40000:
            return False
        value = style | caption if show else style & ~caption
        if not put(self.source, -16, value):
            return False
        self.title_suppressed = not show
        return True

    def toggle_fullscreen(self):
        # Serialize one Magpie mode change for this game only.
        now = time.monotonic()
        if now < self.fullscreen_toggle_until or self.game.poll() is not None:
            return False
        self.restore_pending = False
        self.focus(self.source)
        if self.foreground() != self.source:
            return False
        command = 1 if getattr(self, 'full', False) else 0
        if not self.source_title(command == 1):
            return False
        sent = bool(self.send_hotkey(command))
        if not sent:
            self.source_title(command != 1)
        if sent:
            self.fullscreen_toggle_until = now + 0.9
            self.activation["fullscreenCommands"] = self.activation.get("fullscreenCommands", 0) + 1
        return sent

    def poll_shortcuts(self, foreground, scaled, now):
        # Handle explicit F11/Esc edges without changing background geometry.
        active = bool(scaled or getattr(self, 'full', False)) and foreground in (self.source, self.caption, scaled)
        f11 = bool(self.key(0x7A) & 0x8000)
        escape = bool(self.key(0x1B) & 0x8000)
        if active and not self.iconic(self.source):
            if f11 and not self.last_f11:
                self.toggle_fullscreen()
            elif escape and not self.last_escape and getattr(self, 'full', False):
                self.toggle_fullscreen()
        self.last_f11, self.last_escape = f11, escape

    def send_hotkey(self, command):
        if self.explore:
            return session_command(self.win, self.game, self.source, self.magpie, command)
        # This message-only window belongs to the Magpie instance that we started.
        hwnd = None
        while self.magpie.poll() is None:
            hwnd = self.find_child(w.HWND(-3), hwnd, 'Magpie_Hotkey', None)
            if not hwnd:
                return
            pid = w.DWORD()
            self.get_pid(hwnd, c.byref(pid))
            if pid.value == self.magpie.pid:
                return bool(self.post(hwnd, 0x0312, command, 0))

    def bounds(self, hwnd):
        rect = w.RECT()
        if self.frame_bounds(hwnd, 9, c.byref(rect), c.sizeof(rect)) != 0:
            if not self.get_rect(hwnd, c.byref(rect)):
                return None
        return rect

    def blocked(self, foreground, scaled):
        # When source and destination are differently occluded Magpie handles a
        # press as activation only. Test both mapped rectangles, in screen pixels.
        other = self.bounds(foreground)
        if not other or not self.visible(foreground) or self.iconic(foreground):
            return False
        def rectangle(prefix):
            return w.RECT(*(c.c_ssize_t(self.get_prop(scaled, 'Magpie.' + prefix + side) or 0).value
                            for side in ('Left', 'Top', 'Right', 'Bottom')))
        src, dest = rectangle('Src'), rectangle('Dest')
        if (src.left < src.right and src.top < src.bottom and dest.left < dest.right
                and dest.top < dest.bottom and other.left < src.right and other.right > src.left
                and other.top < src.bottom and other.bottom > src.top
                and (other.left > dest.left or other.right < dest.right or
                     other.top > dest.top or other.bottom < dest.bottom)):
            return other, src, dest

    def input_conflict(self, rectangles):
        # Magpie maps the cursor itself except when a visible destination pixel
        # maps behind a different foreground window (ScalingWindow, WM_LBUTTONDOWN).
        other, src, dest = rectangles
        point = w.POINT()
        if not self.pointer(c.byref(point)):
            return False

        def contains(rect, x, y):
            return rect.left <= x < rect.right and rect.top <= y < rect.bottom

        if not contains(dest, point.x, point.y) or contains(other, point.x, point.y):
            return False
        # Match CursorManager::ScalingToSrc in Magpie 0.13.0. Pixel centers
        # run from 0 to size-1, rounded to nearest (including at negative origins).
        def offset(position, source_size, output_size):
            return int(position / (output_size - 1) * (source_size - 1) + .5)

        if dest.right - dest.left <= 1 or dest.bottom - dest.top <= 1:
            return False
        x = src.left + offset(point.x - dest.left, src.right - src.left, dest.right - dest.left)
        y = src.top + offset(point.y - dest.top, src.bottom - src.top, dest.bottom - dest.top)
        return contains(other, x, y)

    def direct_input(self, foreground, scaled, now):
        # Don't activate anything or forward a mouse message. Remove only our
        # own conflicting scale surface. AIR receives both halves of the next
        # physical press with AIR fitted to exactly the previous render area.
        if (not foreground or not scaled or self.suspended == scaled or self.drag
                or self.iconic(self.source) or now < self.minimize_sent or
                not self.enabled(self.source) or self.get_prop(scaled, 'Magpie.SrcHWND') != self.source
                or any(self.key(k) & 0x8000 for k in (1, 2, 4))
                or not self.get_prop(scaled, 'Magpie.Windowed')):
            self.foreign_since = None
            return
        rectangles = self.blocked(foreground, scaled)
        if not rectangles:
            self.foreign_since = None
            return
        if self.foreign_since is None or self.obstruction != (foreground, scaled):
            self.foreign_since = now
            self.obstruction = (foreground, scaled)
        elif (now - self.foreign_since >= .18 and self.input_conflict(rectangles)
              and self.capture_window() == scaled
              and self.foreground() == foreground
              and (not self.surface or self.surface.remember(scaled))
              and self.post(scaled, 0x0010, 0, 0)):
            self.suspend_time = now
            self.suspended = scaled
            self.restore_pending = True
            self.ready_since = None
            self.activation['direct'] = self.activation.get('direct', 0) + 1
            if self.surface:
                self.surface.cover(self.surface.target)
                # Close is asynchronous. Check again before the next ordinary
                # 50 ms tick so the smaller source doesn't show for a full tick.
                for _ in range(8):
                    if not self.capture_window():
                        self.surface.fit()
                        self.surface.clear_preview()
                        self.suspended = None
                        break
                    time.sleep(.002)

    def place(self, placement):
        if not self.shown or self.placement != placement:
            # HWND_NOTOPMOST clears any stale topmost state left by older
            # versions, then places the caption in the ordinary z-order.
            self.move(self.caption, w.HWND(-2), *placement, 0x0250 if self.explore else 0x0050)
            self.shown, self.placement = True, placement

    def handle_foreign_foreground(self, foreground, scaled, now):
        # Let ordinary owned-window z-order cover the caption naturally. Hiding
        # and showing it on activation made the strip visibly blink in the background.
        self.direct_input(foreground, scaled, now)

    def toggle_strip(self):
        # A hidden strip cannot receive another right click. The top edge
        # reopens it on hover and F10 works even with a captured cursor.
        self.collapsed = self.shown
        self.await_leave = self.collapsed
        self.strip_until = 0.0
        if self.collapsed:
            self.hide()

    def destination(self, scaled, outer):
        # Magpie publishes these screen coordinates separately from WM_WINDOWPOSCHANGED.
        dest = w.RECT(*(c.c_ssize_t(self.get_prop(scaled, 'Magpie.Dest' + side) or 0).value
                        for side in ('Left', 'Top', 'Right', 'Bottom')))
        if (outer.left <= dest.left < dest.right <= outer.right and
                outer.top <= dest.top < dest.bottom <= outer.bottom):
            return dest
        return outer

    def display_strip(self, scaled, rect, windowed):
        dpi = self.dpi(scaled)
        frame = self.metric(33, dpi) + self.metric(92, dpi)
        height = self.metric(4, dpi) + 2 * frame
        if not self.explore:
            self.place((rect.left, rect.top - height + frame, rect.right - rect.left, height))
            return
        if self.full == windowed:
            self.full, self.collapsed = not windowed, True
            self.f10 = self.await_leave = False
            self.strip_until = time.monotonic() + 1.5
            self.placement = None
        if self.full:
            down = bool(self.key(0x79) & 0x8000)  # F10 in this session only
            if down and not self.f10:
                self.toggle_strip()
            self.f10 = down
            point = w.POINT()
            width = min(rect.right - rect.left, 400 * dpi // 96)
            left = (rect.left + rect.right - width) // 2
            # Cursor can be in either Magpie's physical source or output coordinates.
            top = c.c_ssize_t(self.get_prop(scaled, 'Magpie.SrcTop') or 0).value
            now = time.monotonic()
            at_top = self.pointer(c.byref(point)) and (
                (left <= point.x < left + width and rect.top <= point.y <= rect.top + (height if self.shown else 4))
                or (self.get_prop(scaled, 'Magpie.SrcBottom') and top <= point.y <= top + 3))
            if not at_top:
                self.await_leave = False
            elif not self.await_leave:
                self.strip_until = now + 1.2
            if self.collapsed and now >= self.strip_until:
                self.hide()
            else:
                self.place((left, rect.top, width, height))
            return
        # DWM includes an invisible sizing border in GetWindowRect. The visible
        # bottom must touch the rendered destination, not the outer HWND.
        y = c.c_ssize_t(self.get_prop(scaled, 'Magpie.DestTop') or 0).value
        edge = y if self.get_prop(scaled, 'Magpie.DestBottom') and rect.top <= y < rect.bottom else rect.top
        if self.track_destination:
            edge = rect.top
            # Until WM_DPICHANGED reaches our own HWND, Windows still enforces
            # the minimum non-client height at the caption's previous DPI.
            own = self.dpi(self.caption)
            height = max(height, self.metric(4, own) + 2 * (self.metric(33, own) + self.metric(92, own)))
        self.place((rect.left - self.frame_left_inset,
                    edge - height + self.frame_inset,
                    rect.right - rect.left + self.frame_left_inset + self.frame_right_inset,
                    height))
        outer, visible = w.RECT(), self.bounds(self.caption)
        if visible and self.get_rect(self.caption, c.byref(outer)):
            inset = outer.bottom - visible.bottom
            if 0 <= inset <= frame and inset != self.frame_inset:
                self.frame_inset = inset
                self.place((rect.left - self.frame_left_inset,
                            edge - height + inset,
                            rect.right - rect.left + self.frame_left_inset + self.frame_right_inset,
                            height))
                outer = w.RECT()
                visible = self.bounds(self.caption)
                self.get_rect(self.caption, c.byref(outer))
            if visible:
                left_inset = max(0, visible.left - outer.left)
                right_inset = max(0, outer.right - visible.right)
                if self.track_destination and max(left_inset, right_inset) > frame:
                    return  # Ignore stale DWM bounds while a resize is in flight.
                if left_inset != self.frame_left_inset or right_inset != self.frame_right_inset:
                    self.frame_left_inset, self.frame_right_inset = left_inset, right_inset
                    self.place((rect.left - left_inset,
                                edge - height + self.frame_inset,
                                rect.right - rect.left + left_inset + right_inset,
                                height))
            self.activation['frameInset'] = self.frame_inset
            self.activation['frameLeftInset'] = self.frame_left_inset
            self.activation['frameRightInset'] = self.frame_right_inset

    def monitor_output(self, scaled, now):
        # Fullscreen switches can hide or replace the output between shortcut
        # dispatch and the next visible frame. Do not issue a windowed retry in
        # that transition. Keep the existing bounded loss recovery as a fallback.
        candidate = scaled or self.capture_window()
        belongs = (candidate and
                   self.get_prop(candidate, 'Magpie.SrcHWND') == self.source)
        if belongs and not self.get_prop(candidate, 'Magpie.Windowed'):
            if self.last_output_mode != 'fullscreen':
                self.fullscreen_transition_since = now
                self.geometry_dirty = True
            self.last_output_mode = 'fullscreen'
            self.had_windowed = False
            self.live_output = None
            if (scaled or self.fullscreen_transition_since is None
                    or now - self.fullscreen_transition_since < 5.0):
                return
        if scaled and belongs:
            if self.last_output_mode != 'windowed':
                self.geometry_dirty = True
            self.last_output_mode = 'windowed'
            self.fullscreen_transition_since = None
            self.had_windowed = True
            if self.live_output != scaled:
                self.live_output = scaled
                self.live_since = now
            elif now - self.live_since >= 1.1:
                self.restore_attempts = 0
                self.restore_after = 0.0
            return
        self.live_output = None
        if (self.last_output_mode == 'fullscreen' and self.fullscreen_transition_since is not None
                and now - self.fullscreen_transition_since < 5.0):
            return
        was_fullscreen = self.last_output_mode == 'fullscreen'
        self.last_output_mode = None
        self.fullscreen_transition_since = None
        if (self.had_windowed or was_fullscreen) and not self.suspended and not self.restore_pending:
            self.restore_pending = True
            self.ready_since = None
            self.activation['outputLosses'] = self.activation.get('outputLosses', 0) + 1
        self.had_windowed = False

    def follow(self):
        if self.game.poll() is not None:
            self.quit = True
            self.post_quit(0)
            return
        if self.drag:
            return
        scaled = self.scaled_window()
        now = time.monotonic()
        if self.iconic(self.source):
            self.was_minimized = True
            self.ready_since = None
            self.hide()
            return
        if self.was_minimized:
            self.was_minimized = False
            self.minimize_sent = 0.0
            self.restore_pending = True
            self.ready_since = None
        elif now < self.minimize_sent:
            return

        rect = w.RECT()
        foreground = self.foreground()
        if scaled and foreground == scaled and not self.restore_pending:
            self.activate_source(scaled)
            foreground = self.foreground()
        if self.native_title and not self.full and foreground == self.source:
            if self.win('IsZoomed', w.BOOL, w.HWND)(self.source):
                # Native maximize and a double click on the integrated title
                # should enter the same HD fullscreen path as F11.
                if not self.maximize_pending:
                    self.maximize_pending = True
                    self.post(self.source, WM_SYSCOMMAND, 0xF120, 0)
                return
            if self.maximize_pending:
                self.maximize_pending = False
                self.toggle_fullscreen()
                return
        if self.explore:
            self.monitor_output(scaled, now)
        self.poll_shortcuts(foreground, scaled, now)
        if self.surface:
            self.surface.update(scaled, now)
        if self.explore and self.suspended:
            if self.capture_window() != self.suspended:
                if self.surface and not self.capture_window():
                    self.surface.fit()
                if self.surface:
                    self.surface.clear_preview()
                self.suspended = None
            elif now - self.suspend_time >= 2.0:
                # A posted WM_CLOSE is not confirmation. Never toggle a live
                # capture off or post further close requests to a hung surface.
                self.activation['suspendTimeout'] = self.activation.get('suspendTimeout', 0) + 1
                self.restore_pending = False
                self.suspended = None
                self.foreign_since = now + 8
                if self.surface:
                    self.surface.clear_preview()
        if self.restore_pending and not self.suspended:
            if foreground in (self.caption, scaled) and foreground:
                # Only hand back activation from windows belonging to this session.
                self.return_focus(foreground)
                foreground = self.foreground()
            if scaled:
                self.restore_pending = False
                if not self.explore:
                    self.restore_attempts = 0
                    self.restore_after = 0.0
                self.ready_since = None
            elif now < self.restore_after:
                self.ready_since = None
            elif self.restore_attempts >= 2:
                self.activation['restoreTimeouts'] = self.activation.get('restoreTimeouts', 0) + 1
                self.restore_pending = False
                self.restore_attempts = 0
                self.restore_after = 0.0
                self.ready_since = None
            elif (foreground == self.source and not self.capture_window() and
                  (not self.explore or (self.enabled(self.source) and
                   not any(self.key(k) & 0x8000 for k in (1, 2, 4))))):
                if self.ready_since is None:
                    self.ready_since = now
                elif now - self.ready_since >= 0.65:
                    # Let Magpie's own restoration finish first. The shortcut toggles a
                    # live capture off, so do not send it while an output is being created.
                    result = c.c_size_t()
                    if (self.send_timeout(self.source, 0, 0, 0, 2, 100, c.byref(result))
                            and self.foreground() == self.source and not self.capture_window()):
                        self.ready_since = None
                        if self.surface and not self.surface.resume(now):
                            return
                        # WM_HOTKEY acknowledgement is not proof of a live WGC
                        # output. Keep watching through the direct surface timeout.
                        self.source_title(True)
                        sent = self.send_hotkey(1)
                        self.restore_attempts += 1
                        self.restore_after = now + 3.5
                        if self.explore:
                            self.activation['restoreSent'] = bool(sent)
                            self.activation['restoreCommands'] = self.activation.get('restoreCommands', 0) + 1
            else:
                self.ready_since = None
        pid = w.DWORD()
        if foreground:
            self.get_pid(foreground, c.byref(pid))
        active = foreground == self.caption or pid.value in (self.game.pid, self.magpie.pid)
        if active:
            self.last_active = now
        active = now - self.last_active < 0.45
        if self.explore:
            foreign = (not foreground or (foreground not in (self.source, self.caption, scaled)
                       and pid.value not in (self.game.pid, self.magpie.pid)))
            if self.background != foreign:
                self.background = foreign
            if foreign:
                # Ordinary z-order naturally occludes the caption.  Do not
                # hide/show it or close the capture while another app is active.
                self.foreign_since = None
                return
            self.foreign_since = None
            if not self.enabled(self.source) or foreground not in (self.source, scaled, self.caption):
                return
        if scaled and active and self.get_rect(scaled, c.byref(rect)):
            windowed = bool(self.get_prop(scaled, 'Magpie.Windowed'))
            if self.native_title and windowed:
                if self.title_suppressed and now >= self.fullscreen_toggle_until:
                    self.source_title(True)
                # The source non-client title and game are rendered in a
                # single Magpie surface. Never stack a second caption on it.
                self.hide()
                self.full = False
                self.geometry_dirty = True
                return
            if self.explore or windowed:
                if self.track_destination and windowed:
                    rect = self.destination(scaled, rect)
                geometry = (rect.left, rect.top, rect.right, rect.bottom, windowed,
                            self.dpi(scaled))
                if self.track_destination and windowed:
                    geometry += (self.dpi(self.caption),)
                if (getattr(self, "geometry_dirty", True) or
                        getattr(self, "last_geometry", None) != geometry or
                        getattr(self, "full", False)):
                    if self.track_destination and windowed and geometry != self.last_geometry:
                        self.layout_retries = 3
                    self.display_strip(scaled, rect, windowed)
                    self.last_geometry = geometry
                    self.geometry_dirty = False
                    if self.track_destination and windowed and self.layout_retries:
                        # DWM may report the previous frame for one tick after a DPI change.
                        visible = self.bounds(self.caption)
                        if not visible or (visible.left, visible.bottom, visible.right) != (
                                rect.left, rect.top, rect.right):
                            self.layout_retries -= 1
                            self.placement = None
                            self.geometry_dirty = True
                return

    def on_message(self, hwnd, message, wp, lp):
        if message == WM_TIMER:
            self.follow()
            return 0
        if message == WM_MOUSEACTIVATE and self.explore:
            # A physical press on the title belongs to the strip. Keep non-client
            # button handling and dragging native, without activating the strip.
            if (lp & 0xffff) == 2 and not self.drag and self.enabled(self.source):
                self.activation['caption'] += 1
                if self.foreground() != self.source and not self.iconic(self.source):
                    self.focus(self.source)
            return MA_NOACTIVATE
        if self.explore and self.full and message in (0x00A4, 0x0204, 0x00A5, 0x0205):
            if message in (0x00A5, 0x0205):
                self.toggle_strip()
            return 0
        if message == WM_NCHITTEST:
            hit = self.default(hwnd, message, wp, lp)
            if self.explore and self.frame_inset and not self.full:
                y = c.c_short(lp >> 16).value
                if self.placement and y >= self.placement[1] + self.placement[3] - self.frame_inset:
                    return -1
            if hit in (10, 11, 12, 13, 14, 15, 16, 17):
                return 2  # The strip moves, while Magpie manages game resizing.
            return hit
        if message == WM_SYSCOMMAND:
            action = wp & 0xFFF0
            if self.explore and (self.game.poll() is not None or not self.enabled(self.source)):
                return 0
            if action == 0xF030:  # Maximize or restore the capture.
                if self.explore and self.enabled(self.source):
                    self.toggle_fullscreen()
                return 0
            if action == 0xF020:
                # The caption can be the foreground during a native button press.
                # Minimize only the game and leave Windows to activate the next app.
                self.minimize_sent = time.monotonic() + 0.3
                self.hide()
                self.post(self.source, WM_SYSCOMMAND, action, 0)
                return 0
            if action == 0xF060:
                self.post(self.source, WM_SYSCOMMAND, action, 0)
                return 0
            if self.explore and self.full and action == 0xF010:
                return 0
            if action == 0xF000:  # The system menu must not resize the strip.
                return 0
        if message == 0x0010:
            self.post(self.source, 0x0010, 0, 0)
            return 0
        if message == 0x0231:  # WM_ENTERSIZEMOVE
            bar, source = w.RECT(), w.RECT()
            if self.get_rect(hwnd, c.byref(bar)) and self.get_rect(self.source, c.byref(source)):
                self.drag = source.left - bar.left, source.top - bar.top
        elif message == 0x0216 and self.drag:  # WM_MOVING
            rect = c.cast(lp, c.POINTER(w.RECT)).contents
            dx, dy = self.drag
            self.move(self.source, None, rect.left + dx, rect.top + dy,
                      0, 0, 0x0015 | SWP_ASYNCWINDOWPOS)
            return 1
        elif message == 0x0232:  # WM_EXITSIZEMOVE
            self.drag = None
            self.placement = None
            if self.foreground() == hwnd:
                self.return_focus(hwnd)
        return self.default(hwnd, message, wp, lp)

    def dispose(self):
        self.source_title(True)
        if self.surface:
            self.surface.clear_preview()
        if self.foreground_hook:
            self.unhook(self.foreground_hook)
        if getattr(self, "geometry_hook", None):
            self.unhook(self.geometry_hook)
        if self.restore_hook:
            self.unhook(self.restore_hook)
        if self.timer:
            self.kill_timer(self.caption, self.timer)
        if self.caption:
            self.destroy(self.caption)
        self.unregister(CLASS, self.instance)

    def wait(self):
        msg = w.MSG()
        get_message = self.win('GetMessageW', w.BOOL, c.POINTER(w.MSG), w.HWND, w.UINT, w.UINT)
        translate = self.win('TranslateMessage', w.BOOL, c.POINTER(w.MSG))
        dispatch = self.win('DispatchMessageW', LRESULT, c.POINTER(w.MSG))
        try:
            self.follow()
            while not self.quit:
                result = get_message(c.byref(msg), None, 0, 0)
                if result < 0:
                    raise c.WinError(c.get_last_error())
                if not result:
                    break
                translate(c.byref(msg))
                dispatch(c.byref(msg))
        finally:
            self.dispose()
        return self.game.wait()
