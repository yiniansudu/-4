"""Read-only identity checks for an idle, previously launched portable Magpie."""
import ctypes as c
from ctypes import wintypes as w
from pathlib import Path
import re

kernel = c.WinDLL('kernel32', use_last_error=True)


def _function(name, result, *args):
    func = getattr(kernel, name)
    func.restype, func.argtypes = result, args
    return func


_open = _function('OpenProcess', w.HANDLE, w.DWORD, w.BOOL, w.DWORD)
_close = _function('CloseHandle', w.BOOL, w.HANDLE)
_wait = _function('WaitForSingleObject', w.DWORD, w.HANDLE, w.DWORD)
_image = _function('QueryFullProcessImageNameW', w.BOOL, w.HANDLE, w.DWORD, w.LPWSTR, c.POINTER(w.DWORD))
_times = _function('GetProcessTimes', w.BOOL, w.HANDLE, *([c.POINTER(w.FILETIME)] * 4))


def previous_air_exited(pid):
    if type(pid) is not int or not 0 < pid < 2**32:
        return False
    handle = _open(0x100000, False, pid)  # SYNCHRONIZE only
    if not handle:
        return c.get_last_error() == 87  # ERROR_INVALID_PARAMETER, PID no longer exists
    try:
        return _wait(handle, 0) == 0
    finally:
        _close(handle)


class BorrowedMagpie:
    """No configuration writes or termination rights, even on failed start."""
    def __init__(self, pid, handle, win, window_pid, output_class):
        self.pid, self.handle = pid, handle
        self.win, self.window_pid, self.output_class = win, window_pid, output_class

    def poll(self):
        return None if self.handle and _wait(self.handle, 0) == 258 else 1

    def close(self):
        if self.handle:
            _close(self.handle)
            self.handle = None

    def matches(self, exe, config_time):
        size = w.DWORD(32768)
        path = c.create_unicode_buffer(size.value)
        if not _image(self.handle, 0, path, c.byref(size)) or Path(path.value) != exe:
            return False
        created, end, system, user = (w.FILETIME() for _ in range(4))
        if not _times(self.handle, c.byref(created), c.byref(end), c.byref(system), c.byref(user)):
            return False
        started = ((created.dwHighDateTime << 32) | created.dwLowDateTime) / 1e7 - 11644473600
        # configure_magpie atomically installs the profile immediately before Popen.
        return -.1 <= started - config_time <= 3

    def available_for(self, source):
        # Recheck before each shortcut. Never toggle somebody else's output.
        find = self.win('FindWindowExW', w.HWND, w.HWND, w.HWND, w.LPCWSTR, w.LPCWSTR)
        visible = self.win('IsWindowVisible', w.BOOL, w.HWND)
        owner = self.win('GetWindow', w.HWND, w.HWND, w.UINT)
        name = self.win('GetClassNameW', c.c_int, w.HWND, w.LPWSTR, c.c_int)
        rect = self.win('GetWindowRect', w.BOOL, w.HWND, c.POINTER(w.RECT))
        buf, r = c.create_unicode_buffer(256), w.RECT()
        hwnd = None
        seen = set()
        while True:
            hwnd = find(None, hwnd, None, None)
            if hwnd in seen:
                return False
            seen.add(hwnd)
            if not hwnd:
                return self.poll() is None
            if self.window_pid(hwnd) != self.pid:
                continue
            if not name(hwnd, buf, len(buf)):
                return False
            if buf.value == self.output_class:
                if not source or owner(hwnd, 4) != source:
                    return False
            elif visible(hwnd):
                # Magpie 0.13 creates visible top-level resize helpers. Verify
                # helper -> scaling window -> this AIR, even if listed first.
                if source and buf.value == 'Magpie_ScalingBorderHelper':
                    output = owner(hwnd, 4)
                    if (not output or self.window_pid(output) != self.pid
                            or not name(output, buf, len(buf)) or buf.value != self.output_class
                            or owner(output, 4) != source):
                        return False
                    continue
                # The tray helper has a visible but empty toast even while idle.
                if (buf.value != 'Magpie_Toast' or not rect(hwnd, c.byref(r))
                        or r.right != r.left or r.bottom != r.top):
                    return False


def borrow_idle(app, folder, settings, read, win, window_pid, output_class):
    config = folder / 'config/config.json'
    stamp = config.stat().st_mtime
    data = read(config)
    session = Path(data['profiles'][1]['screenshotsDir'])
    if (not re.fullmatch('run-[0-9a-f]{12}', session.name)
            or session.parent != app / 'sessions' or data != settings(session, True)):
        return None
    old = read(session / 'explorer-display.json')
    if (old['app'] != str(app) or old['mode'] != 'hd' or old['profile'] != 'play'
            or read(session / 'result.json')['entry'] != 'Preload'
            or not previous_air_exited(old['source']['pid'])):
        return None
    find = win('FindWindowExW', w.HWND, w.HWND, w.HWND, w.LPCWSTR, w.LPCWSTR)
    hotkey = find(w.HWND(-3), None, 'Magpie_Hotkey', None)
    if not hotkey or find(w.HWND(-3), hotkey, 'Magpie_Hotkey', None):
        return None
    pid = window_pid(hotkey)
    handle = _open(0x101000, False, pid)  # SYNCHRONIZE | PROCESS_QUERY_LIMITED_INFORMATION
    if not handle:
        return None
    proc = BorrowedMagpie(pid, handle, win, window_pid, output_class)
    try:
        if (proc.matches(folder / 'Magpie.exe', stamp) and proc.available_for(None)
                and config.stat().st_mtime == stamp):
            return proc
    except Exception:
        proc.close()
        raise
    proc.close()
    return None
