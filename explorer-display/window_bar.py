import ctypes as c
import time
from ctypes import wintypes as w


LRESULT = c.c_ssize_t
WNDPROC = c.WINFUNCTYPE(LRESULT, w.HWND, w.UINT, w.WPARAM, w.LPARAM)
WINEVENTPROC = c.WINFUNCTYPE(None, w.HANDLE, w.DWORD, w.HWND, w.LONG, w.LONG, w.DWORD, w.DWORD)
EVENT_SYSTEM_MINIMIZESTART, EVENT_SYSTEM_MINIMIZEEND = 0x0016, 0x0017
EVENT_SYSTEM_FOREGROUND = 0x0003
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


class WindowBar:
    def __init__(self, win, source, game, magpie, scaled_window, capture_window, *, explore=False):
        self.explore = explore
        self.activation = dict(attempts=0, refused=0, modal=0, caption=0)
        self.enabled = win('IsWindowEnabled', w.BOOL, w.HWND)
        self.visible = win('IsWindowVisible', w.BOOL, w.HWND)
        self.popup = win('GetLastActivePopup', w.HWND, w.HWND)
        self.owner = win('GetWindow', w.HWND, w.HWND, w.UINT)
        self.win, self.source = win, source
        self.game, self.magpie, self.scaled_window = game, magpie, scaled_window
        self.capture_window = capture_window
        self.was_minimized = False
        self.minimize_sent = 0.0
        self.restore_pending = False
        self.ready_since = None
        self.restore_hook = None
        self.foreground_hook = None
        self.caption = None
        self.timer = 0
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

    def hide(self):
        if self.shown:
            self.show(self.caption, 0)
            self.shown = False

    def fullscreen(self):
        self.restore_pending = False
        self.focus(self.source)
        if self.foreground() == self.source:
            self.send_hotkey(0)

    def send_hotkey(self, command):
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
        if self.restore_pending:
            if foreground in (self.caption, scaled) and foreground:
                # Only hand back activation from windows belonging to this session.
                self.return_focus(foreground)
                foreground = self.foreground()
            if scaled:
                self.restore_pending = False
            elif foreground == self.source and not self.capture_window():
                if self.ready_since is None:
                    self.ready_since = now
                elif now - self.ready_since >= 0.65:
                    # Let Magpie's own restoration finish first. The shortcut toggles a
                    # live capture off, so do not send it while an output is being created.
                    result = c.c_size_t()
                    if (self.send_timeout(self.source, 0, 0, 0, 2, 100, c.byref(result))
                            and self.foreground() == self.source and not self.capture_window()):
                        self.restore_pending = False
                        self.send_hotkey(1)
            else:
                self.ready_since = None
        pid = w.DWORD()
        if foreground:
            self.get_pid(foreground, c.byref(pid))
        active = foreground == self.caption or pid.value in (self.game.pid, self.magpie.pid)
        if active:
            self.last_active = now
        active = now - self.last_active < 0.45
        if scaled and self.get_prop(scaled, 'Magpie.Windowed') and active and self.get_rect(scaled, c.byref(rect)):
            dpi = self.dpi(scaled)
            frame = self.metric(33, dpi) + self.metric(92, dpi)
            # Windows enforces the native minimum height, including both frames.
            # Move the whole caption above the output instead of clipping its buttons.
            height = self.metric(4, dpi) + 2 * frame
            top = rect.top - height + (0 if self.explore else frame)
            placement = (rect.left, top, rect.right - rect.left, height)
            if not self.shown or self.placement != placement:
                self.move(self.caption, w.HWND(-1), *placement, 0x0050)
                self.shown, self.placement = True, placement
        else:
            self.hide()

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
        if message == WM_NCHITTEST:
            hit = self.default(hwnd, message, wp, lp)
            if hit in (10, 11, 12, 13, 14, 15, 16, 17):
                return 2  # The strip moves, while Magpie manages game resizing.
            return hit
        if message == WM_SYSCOMMAND:
            action = wp & 0xFFF0
            if action == 0xF030:  # Maximize the capture.
                self.fullscreen()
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
        if self.foreground_hook:
            self.unhook(self.foreground_hook)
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
