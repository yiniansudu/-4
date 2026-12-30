import ctypes as c
import time
from ctypes import wintypes as w

import run as r


class Memory(c.Structure):
    _fields_ = [("cb", w.DWORD), ("faults", w.DWORD)] + [
        (name, c.c_size_t)
        for name in ("peak", "working", "pp", "p", "np", "n", "page", "peakPage", "private")
    ]


def monitor(proc, dest):
    """Use the handle returned by CreateProcess, never look up AIR by image name."""
    handle = w.HANDLE(int(proc._handle))
    kernel = c.WinDLL("kernel32", use_last_error=True)
    psapi = c.WinDLL("psapi", use_last_error=True)
    assert kernel.GetProcessId(handle) == proc.pid
    mem = Memory()
    mem.cb = c.sizeof(mem)
    handles = w.DWORD()
    stamps = [c.c_ulonglong() for _ in range(4)]
    system = [c.c_ulonglong() for _ in range(3)]
    rows = []
    elapsed = []
    start = time.monotonic()
    while proc.poll() is None and time.monotonic() - start < 1700:
        if not (
            kernel.GetProcessTimes(handle, *(c.byref(x) for x in stamps))
            and psapi.GetProcessMemoryInfo(handle, c.byref(mem), mem.cb)
            and kernel.GetProcessHandleCount(handle, c.byref(handles))
        ):
            if proc.poll() is None:
                raise c.WinError(c.get_last_error())
            break
        if not kernel.GetSystemTimes(*(c.byref(x) for x in system)):
            raise c.WinError(c.get_last_error())
        age = (time.time_ns() // 100 - (stamps[0].value - 116444736000000000)) / 10000
        elapsed.append(round((time.monotonic() - start) * 1000, 2))
        rows.append(
            [
                round(age, 2),
                (stamps[2].value + stamps[3].value) / 1e7,
                mem.working,
                mem.private,
                mem.peak,
                handles.value,
                *(x.value for x in system),
            ]
        )
        time.sleep(0.2)
    r.dump(
        dest / "usage.json", dict(pid=proc.pid, created=stamps[0].value, rows=rows, elapsedMs=elapsed)
    )
