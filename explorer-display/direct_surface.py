"""Keep the AIR client on Magpie's last rendered pixels during direct input."""
import ctypes as c
from ctypes import wintypes as w


class Thumbnail(c.Structure):
    _fields_ = [('flags', w.DWORD), ('dest', w.RECT), ('src', w.RECT),
                ('opacity', w.BYTE), ('visible', w.BOOL), ('client_only', w.BOOL)]


class DirectSurface:
    def __init__(self, bar):
        self.bar = bar
        self.client_rect = bar.win('GetClientRect', w.BOOL, w.HWND, c.POINTER(w.RECT))
        self.origin = bar.win('ClientToScreen', w.BOOL, w.HWND, c.POINTER(w.POINT))
        self.target = self.native = self.fitted = None
        self.preview = self.thumbnail = None
        self.deadline = 0

    def client(self):
        rect, p = w.RECT(), w.POINT()
        hwnd = self.bar.source
        if self.client_rect(hwnd, c.byref(rect)) and self.origin(hwnd, c.byref(p)):
            return p.x, p.y, rect.right, rect.bottom

    def remember(self, scaled):
        b = self.bar
        native = self.client()
        left, top, right, bottom = (c.c_ssize_t(b.get_prop(scaled, 'Magpie.Dest' + edge) or 0).value
                                   for edge in ('Left', 'Top', 'Right', 'Bottom'))
        width, height = right - left, bottom - top
        if (not native or native[2:] != (940, 590) or width < 940 or height < 590
                or abs(width / 940 - height / 590) >= .004):
            return False
        r = w.RECT()
        if not b.get_rect(scaled, c.byref(r)):
            return False
        self.output = r.left, r.top, r.right - r.left, r.bottom - r.top
        self.native = native
        self.target = left, top, width, height
        b.activation['renderRect'] = self.target
        return True

    def resize(self, target):
        # GetWindowRect includes DPI-dependent invisible borders. Measure the
        # real client offset instead of assuming a particular Windows theme.
        b = self.bar
        r, pid = w.RECT(), w.DWORD()
        b.get_pid(b.source, c.byref(pid))
        current = self.client()
        if (not current or b.game.poll() is not None or pid.value != b.game.pid
                or b.iconic(b.source) or not b.get_rect(b.source, c.byref(r))):
            return False
        delta = [a - v for a, v in zip(target, current)]
        return bool(b.move(b.source, None, r.left + delta[0], r.top + delta[1],
                           r.right - r.left + delta[2], r.bottom - r.top + delta[3],
                           0x0214))  # NOACTIVATE | NOZORDER | NOOWNERZORDER

    def fit(self):
        if self.target and self.resize(self.target):
            self.fitted = self.client()
            self.bar.activation['directRect'] = self.fitted
            return self.fitted == self.target
        return False

    def resume(self, now):
        if not self.fitted:
            return True
        # Preserve a drag performed with the native title while HD was off.
        current = self.client()
        # Do not undo native sizing or maximize while direct input is active.
        # Resume WGC when the user restores the previous fitted client.
        if (not current or current[2:] != self.fitted[2:] or
                self.bar.win('IsZoomed', w.BOOL, w.HWND)(self.bar.source)):
            return False
        dx, dy = current[0] - self.fitted[0], current[1] - self.fitted[1]
        self.output = self.output[0] + dx, self.output[1] + dy, *self.output[2:]
        self.native = self.native[0] + dx, self.native[1] + dy, 940, 590
        self.target = current
        self.fitted = current
        self.cover(current)
        if not self.resize(self.native) or self.client() != self.native:
            self.clear_preview()
            self.fit()
            return False
        self.fitted = None
        self.deadline = now + 3
        return True

    def update(self, scaled, now):
        if self.deadline and scaled:
            # Magpie defaults to its initial zoom on a new capture. Put a
            # manually sized output back just once, before removing the cover.
            b = self.bar
            r = w.RECT()
            if (b.capture_window() == scaled and b.get_prop(scaled, 'Magpie.SrcHWND') == b.source
                    and b.get_prop(scaled, 'Magpie.Windowed') and b.get_rect(scaled, c.byref(r))
                    and not any(b.key(k) & 0x8000 for k in (1, 2, 4))
                    and (r.left, r.top, r.right-r.left, r.bottom-r.top) != self.output):
                b.activation['restoreBounds'] = bool(b.move(scaled, None, *self.output, 0x0214))
            self.clear_preview()
            self.target = None
        elif self.deadline and now >= self.deadline:
            # A failed restart must not strand an unchanged source at native
            # size. Preserve any resize the user made while restoration waited.
            current = self.client()
            if not self.bar.capture_window() and current == self.fitted:
                self.fit()
            self.clear_preview()
            self.bar.activation['resumeTimeout'] = True

    def cover(self, rect):
        # Live DWM thumbnail for the brief WGC startup. Owned by AIR, never
        # topmost and click-through. No screen capture or replayed input.
        b = self.bar
        create = b.win('CreateWindowExW', w.HWND, w.DWORD, w.LPCWSTR, w.LPCWSTR, w.DWORD,
                       w.INT, w.INT, w.INT, w.INT, w.HWND, w.HMENU, w.HINSTANCE, c.c_void_p)
        self.preview = create(0x080800a0, 'STATIC', '', 0x80000000, *rect, b.source, None, None, None)
        if not self.preview:
            return
        dwm = c.WinDLL('dwmapi')
        register = dwm.DwmRegisterThumbnail
        register.argtypes = [w.HWND, w.HWND, c.POINTER(w.HANDLE)]
        update = dwm.DwmUpdateThumbnailProperties
        update.argtypes = [w.HANDLE, c.POINTER(Thumbnail)]
        thumb = w.HANDLE()
        if register(self.preview, b.source, c.byref(thumb)) == 0:
            self.thumbnail = thumb
            props = Thumbnail(0x19, w.RECT(0, 0, *rect[2:]), w.RECT(), 255, True, True)
            alpha = b.win('SetLayeredWindowAttributes', w.BOOL, w.HWND, w.DWORD, w.BYTE, w.DWORD)
            if alpha(self.preview, 0, 255, 2) and update(thumb, c.byref(props)) == 0:
                b.show(self.preview, 4)
                b.activation['preview'] = True
                return
        self.clear_preview()

    def clear_preview(self):
        if self.thumbnail:
            c.WinDLL('dwmapi').DwmUnregisterThumbnail(self.thumbnail)
        if self.preview:
            self.bar.destroy(self.preview)
        self.preview = self.thumbnail = None
        self.deadline = 0
