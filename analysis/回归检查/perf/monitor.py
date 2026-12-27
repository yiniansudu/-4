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


class ProcessEntry(c.Structure):
    _fields_ = [
        ("size", w.DWORD),
        ("usage", w.DWORD),
        ("pid", w.DWORD),
        ("heap", c.c_size_t),
        ("module", w.DWORD),
        ("threads", w.DWORD),
        ("parent", w.DWORD),
        ("priority", w.LONG),
        ("flags", w.DWORD),
        ("image", w.WCHAR * 260),
    ]


def snapshot(kernel):
    """Keep only numeric links and base names transiently. Never query command lines."""
    create = kernel.CreateToolhelp32Snapshot
    create.argtypes = [w.DWORD, w.DWORD]
    create.restype = w.HANDLE
    handle = create(2, 0)  # TH32CS_SNAPPROCESS
    if handle == c.c_void_p(-1).value:
        raise c.WinError(c.get_last_error())
    rows = {}
    try:
        obj = ProcessEntry()
        obj.size = c.sizeof(obj)
        handle = w.HANDLE(handle)
        if not kernel.Process32FirstW(handle, c.byref(obj)):
            raise c.WinError(c.get_last_error())
        while True:
            name = obj.image.lower()
            rows[obj.pid] = (
                obj.parent,
                obj.threads,
                name if name in ("adl.exe", "conhost.exe", "aircaptiveruntime.exe") else "other",
            )
            if not kernel.Process32NextW(handle, c.byref(obj)):
                if c.get_last_error() != 18:  # ERROR_NO_MORE_FILES
                    raise c.WinError(c.get_last_error())
                break
    finally:
        kernel.CloseHandle(handle)
    return rows


def family(rows, root):
    """Snapshot parent links only, no CPU attribution or control of children."""
    if root not in rows or rows[root][2] != "adl.exe" or rows[root][1] < 1:
        raise ValueError("ADL 快照缺失")
    seen = {root}
    result = []
    frontier = [root]
    while frontier:
        parent = frontier.pop()
        for pid, (owner, threads, name) in rows.items():
            if owner == parent and pid not in seen:
                seen.add(pid)
                frontier.append(pid)
                result.append(
                    [
                        pid,
                        parent,
                        threads,
                        name
                        if name in ("adl.exe", "conhost.exe", "aircaptiveruntime.exe")
                        else "other",
                    ]
                )
    return rows[root][1], sorted(result)


def observe_tree(proc, dest):
    """Optional observer on a diagnostic run. Discard any snapshot crossing ADL exit."""
    handle = w.HANDLE(int(proc._handle))
    kernel = c.WinDLL("kernel32", use_last_error=True)
    created, kernel_time, user_time, stopped = [c.c_ulonglong() for _ in range(4)]
    if kernel.GetProcessId(handle) != proc.pid or not kernel.GetProcessTimes(
        handle, c.byref(created), c.byref(stopped), c.byref(kernel_time), c.byref(user_time)
    ):
        raise ValueError("采样进程句柄或创建时间无效")
    start = time.monotonic()
    rows = []
    while proc.poll() is None and time.monotonic() - start < 1700:
        age = (time.time_ns() // 100 + 116444736000000000 - created.value) / 10000
        t = time.perf_counter()
        processes = snapshot(kernel)
        if proc.poll() is not None:
            break
        threads, children = family(processes, proc.pid)
        rows.append([round(age, 2), threads, children, round((time.perf_counter() - t) * 1000, 2)])
        del processes
        time.sleep(1)
    r.dump(dest / "tree.json", dict(pid=proc.pid, created=created.value, rows=rows))


def check_tree(tree, usage):
    if tree["pid"] != usage["pid"] or tree["created"] != usage["created"]:
        raise ValueError("进程树与 CPU 采样未指向同一进程")
    rows = tree["rows"]
    if len(rows) < 3 or any(x[0] >= y[0] for x, y in zip(rows, rows[1:])):
        raise ValueError("进程树采样不足或时钟异常")
    return dict(
        samples=len(rows),
        threads=[min(q[1] for q in rows), max(q[1] for q in rows)],
        childPeak=max(len(q[2]) for q in rows),
        images=sorted({child[3] for q in rows for child in q[2]}),
        maxProbeMs=max(q[3] for q in rows),
    )
