"""Windows desktop isolation for the automatic regression worker."""
from __future__ import annotations

import ctypes as c
from ctypes import wintypes as w
from pathlib import Path
import subprocess
import time

K = c.WinDLL("kernel32", use_last_error=True)
U = c.WinDLL("user32", use_last_error=True)
WTS = c.WinDLL("wtsapi32", use_last_error=True)
PREFIX = "ZaomengRegression-"


def api(dll, name, result, *args):
    f = getattr(dll, name)
    f.restype, f.argtypes = result, args
    return f


def checked(value):
    if not value:
        raise c.WinError(c.get_last_error())
    return value


class Startup(c.Structure):
    _fields_ = [("cb", w.DWORD), ("reserved", w.LPWSTR), ("desktop", w.LPWSTR),
                ("title", w.LPWSTR)] + [(n, w.DWORD) for n in (
                    "x", "y", "width", "height", "columns", "rows", "fill", "flags")] + [
                    ("show", w.WORD), ("reserved_count", w.WORD), ("reserved_bytes", c.c_void_p),
                    ("std_in", w.HANDLE), ("std_out", w.HANDLE), ("std_err", w.HANDLE)]


class Process(c.Structure):
    _fields_ = [("handle", w.HANDLE), ("thread", w.HANDLE),
                ("pid", w.DWORD), ("tid", w.DWORD)]


class Limits(c.Structure):
    _fields_ = [("process_time", c.c_longlong), ("job_time", c.c_longlong), ("flags", w.DWORD),
                ("min_ws", c.c_size_t), ("max_ws", c.c_size_t), ("active", w.DWORD),
                ("affinity", c.c_size_t), ("priority", w.DWORD), ("scheduling", w.DWORD)]


class Extended(c.Structure):
    _fields_ = [("basic", Limits), ("io", c.c_ulonglong * 6),
                ("memory", c.c_size_t * 4)]


class Accounting(c.Structure):
    _fields_ = [("times", c.c_longlong * 4), ("faults", w.DWORD), ("total", w.DWORD),
                ("active", w.DWORD), ("terminated", w.DWORD)]


create_desktop = api(U, "CreateDesktopW", w.HANDLE, w.LPCWSTR, w.LPCWSTR, c.c_void_p,
                     w.DWORD, w.DWORD, c.c_void_p)
close_desktop = api(U, "CloseDesktop", w.BOOL, w.HANDLE)
get_station = api(U, "GetProcessWindowStation", w.HANDLE)
get_desktop = api(U, "GetThreadDesktop", w.HANDLE, w.DWORD)
get_thread = api(K, "GetCurrentThreadId", w.DWORD)
get_name = api(U, "GetUserObjectInformationW", w.BOOL, w.HANDLE, c.c_int, c.c_void_p,
               w.DWORD, c.POINTER(w.DWORD))
open_input = api(U, "OpenInputDesktop", w.HANDLE, w.DWORD, w.BOOL, w.DWORD)
create_job = api(K, "CreateJobObjectW", w.HANDLE, c.c_void_p, w.LPCWSTR)
close = api(K, "CloseHandle", w.BOOL, w.HANDLE)
set_job = api(K, "SetInformationJobObject", w.BOOL, w.HANDLE, c.c_int, c.c_void_p, w.DWORD)
query_job = api(K, "QueryInformationJobObject", w.BOOL, w.HANDLE, c.c_int, c.c_void_p,
                w.DWORD, c.POINTER(w.DWORD))
assign = api(K, "AssignProcessToJobObject", w.BOOL, w.HANDLE, w.HANDLE)
stop_job = api(K, "TerminateJobObject", w.BOOL, w.HANDLE, w.UINT)
stop_process = api(K, "TerminateProcess", w.BOOL, w.HANDLE, w.UINT)
create_process = api(K, "CreateProcessW", w.BOOL, w.LPCWSTR, w.LPWSTR, c.c_void_p, c.c_void_p,
                     w.BOOL, w.DWORD, c.c_void_p, w.LPCWSTR, c.POINTER(Startup), c.POINTER(Process))
resume = api(K, "ResumeThread", w.DWORD, w.HANDLE)
wait = api(K, "WaitForSingleObject", w.DWORD, w.HANDLE, w.DWORD)
exit_code = api(K, "GetExitCodeProcess", w.BOOL, w.HANDLE, c.POINTER(w.DWORD))
query_session = api(WTS, "WTSQuerySessionInformationW", w.BOOL, w.HANDLE, w.DWORD,
                    c.c_int, c.POINTER(c.c_void_p), c.POINTER(w.DWORD))
free_session = api(WTS, "WTSFreeMemory", None, c.c_void_p)


def object_name(handle):
    buf = c.create_unicode_buffer(256)
    needed = w.DWORD()
    checked(get_name(checked(handle), 2, buf, c.sizeof(buf), c.byref(needed)))
    return buf.value


def thread_desktop():
    return object_name(get_desktop(get_thread()))


def foreground_desktop_ready():
    """Fail closed if the explicit foreground path cannot use this desktop."""
    value, size = c.c_void_p(), w.DWORD()
    if not query_session(None, 0xffffffff, 25, c.byref(value), c.byref(size)):
        return False
    try:
        if size.value < 20:
            return False
        info = c.cast(value, c.POINTER(w.LONG))
        if info[0] != 1 or info[3] != 0 or info[4] != 1:  # WTSActive and unlocked
            return False
    finally:
        free_session(value)
    desk = open_input(0, False, 1)  # DESKTOP_READOBJECTS, never switch
    if not desk:
        return False
    try:
        return object_name(desk) == thread_desktop()
    finally:
        close_desktop(desk)


def run_on_private_desktop(name, argv, cwd: Path, deadline=1800):
    """Start a suspended worker on an unseen desktop; own only its process tree."""
    station = object_name(get_station())
    desktop = checked(create_desktop(name, None, None, 0, 0x00c7, None))
    job, joined = None, False
    proc = Process()
    try:
        job = checked(create_job(None, None))
        limits = Extended()
        # Kill descendants on controller exit. Lower priority leaves interactive work first.
        limits.basic.flags = 0x2000 | 0x20
        limits.basic.priority = 0x4000  # BELOW_NORMAL_PRIORITY_CLASS
        checked(set_job(job, 9, c.byref(limits), c.sizeof(limits)))
        startup = Startup()
        startup.cb = c.sizeof(startup)
        startup.desktop = station + "\\" + name
        cmd = c.create_unicode_buffer(subprocess.list2cmdline(argv))
        # Inherit no handles. The worker explicitly writes its own diagnostic log.
        checked(create_process(argv[0], cmd, None, None, False,
                               0x4 | 0x08000000 | 0x4000, None, str(cwd),
                               c.byref(startup), c.byref(proc)))
        checked(assign(job, proc.handle))
        joined = True
        if resume(proc.thread) == 0xffffffff:
            raise c.WinError(c.get_last_error())
        end = time.monotonic() + deadline
        while time.monotonic() < end:
            result = wait(proc.handle, 250)
            if result == 0:
                code = w.DWORD()
                checked(exit_code(proc.handle, c.byref(code)))
                return code.value
            if result != 258:
                raise c.WinError(c.get_last_error())
        raise TimeoutError(f"私有桌面工作进程超过 {deadline} 秒")
    finally:
        try:
            if joined:
                # Never enumerate or terminate applications by name.
                checked(stop_job(job, 1))
                active = Accounting()
                end = time.monotonic() + 10
                while True:
                    checked(query_job(job, 1, c.byref(active), c.sizeof(active), None))
                    if not active.active:
                        break
                    if time.monotonic() >= end:
                        raise RuntimeError("专属作业中的进程未在 10 秒内退出")
                    time.sleep(.05)
            elif proc.handle:
                checked(stop_process(proc.handle, 1))
                wait(proc.handle, 10000)
        finally:
            if proc.thread:
                close(proc.thread)
            if proc.handle:
                close(proc.handle)
            if job:
                close(job)
            checked(close_desktop(desktop))
