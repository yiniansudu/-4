"""Optional Windows PDH sampling. Track only the ADL handle returned by this run."""

import ctypes as c
import math
import time
from ctypes import wintypes as w


class Value(c.Structure):
    _fields_ = [("status", w.DWORD), ("number", c.c_double)]


class Item(c.Structure):
    _fields_ = [("name", w.LPWSTR), ("value", Value)]


def open_api():
    api = c.WinDLL("pdh")

    def define(name, *args):
        fn = getattr(api, name)
        fn.restype = w.DWORD
        fn.argtypes = args
        return fn

    return (
        define("PdhOpenQueryW", w.LPCWSTR, c.c_size_t, c.POINTER(w.HANDLE)),
        define("PdhAddEnglishCounterW", w.HANDLE, w.LPCWSTR, c.c_size_t, c.POINTER(w.HANDLE)),
        define("PdhCollectQueryData", w.HANDLE),
        define(
            "PdhGetFormattedCounterArrayW",
            w.HANDLE,
            w.DWORD,
            c.POINTER(w.DWORD),
            c.POINTER(w.DWORD),
            c.c_void_p,
        ),
        define("PdhCloseQuery", w.HANDLE),
    )


def check(code):
    if code:
        raise OSError(f"PDH 0x{code:08x}")


def extract(read, counter, prefix):
    """The instance set can change between the size query and the read."""
    capacity = w.DWORD()
    count = w.DWORD()
    raw = None
    for _ in range(4):
        code = read(counter, 0x200, c.byref(capacity), c.byref(count), raw)
        if code == 0x800007D2:  # PDH_MORE_DATA
            if not 0 < capacity.value < 64 * 1024 * 1024:
                raise ValueError("PDH 缓冲区异常")
            raw = c.create_string_buffer(capacity.value)
            continue
        check(code)
        if not raw or count.value * c.sizeof(Item) > len(raw):
            raise ValueError("PDH 计数项异常")
        rows = {}
        errors = 0
        records = c.cast(raw, c.POINTER(Item))
        for index in range(count.value):
            entry = records[index]
            if not entry.name or not entry.name.startswith(prefix):
                continue
            value = entry.value.number
            if entry.value.status not in (0, 1) or not math.isfinite(value) or not 0 <= value <= 100:
                errors += 1
                continue
            rows[entry.name] = round(value, 6)
        return rows, errors
    raise ValueError("PDH 实例未稳定")


def sample(proc, dest):
    """Collect in memory until ADL has exited, then publish to this session only."""
    import run as r

    handle = w.HANDLE(int(proc._handle))
    kernel = c.WinDLL("kernel32", use_last_error=True)
    if kernel.GetProcessId(handle) != proc.pid:
        raise ValueError("ADL 句柄不符")
    stamps = [c.c_ulonglong() for _ in range(4)]
    if not kernel.GetProcessTimes(handle, *(c.byref(x) for x in stamps)):
        raise c.WinError(c.get_last_error())
    birth = stamps[0].value
    prefix = f"pid_{proc.pid}_"
    opened, add, collect, read, close = open_api()
    query = w.HANDLE()
    counter = w.HANDLE()
    check(opened(None, 0, c.byref(query)))
    try:
        check(add(query, r"\GPU Engine(*)\Utilization Percentage", 0, c.byref(counter)))
        result = dict(pid=proc.pid, created=birth, rows=[], errors=[])

        def age():
            return (time.time_ns() // 100 + 116444736000000000 - birth) / 10000

        last = None
        begin = time.monotonic()
        while proc.poll() is None and time.monotonic() - begin < 300:
            before = age()
            status = collect(query)
            end = age()
            if proc.poll() is not None:
                break
            at = (before + end) * 0.5
            if status:
                result["errors"].append([at, f"collect 0x{status:08x}"])
                last = None
            elif last is not None:
                try:
                    rows, errors = extract(read, counter, prefix)
                except (ValueError, OSError) as exc:
                    result["errors"].append([at, str(exc)])
                else:
                    if proc.poll() is not None:
                        break
                    if errors:
                        result["errors"].append([at, errors])
                    result["rows"].append([last, at, end - before, rows])
            if status == 0:
                last = at
            time.sleep(1)
    finally:
        check(close(query))
    r.dump(dest / "gpu.json", result)


def summarize(gpu, usage, offset, times):
    from statistics import median

    if any(usage[k] != gpu[k] for k in ("pid", "created")):
        raise ValueError("GPU 计数与进程不同")
    groups = {}
    for field, start, end in (
        ("entry", 11300, 17100),
        ("controls", 18000, 38300),
        ("return", 42900, 48700),
    ):
        # Only accept intervals entirely inside the measured window. Keep devices and engines separate.
        window = [
            (a, b, c, d)
            for a, b, c, d in gpu["rows"]
            if times[start] <= a + offset < b + offset <= times[end]
        ]
        if len(window) < 3 or not all(
            d and 0 <= c < 100 and 500 < b - a < 1600 for a, b, c, d in window
        ):
            continue
        prefix = f"pid_{gpu['pid']}_"
        keys = set.intersection(*(set(item[3]) for item in window))
        if not keys or any(not k.startswith(prefix) for k in keys):
            continue
        engines = {}
        for k in sorted(keys):
            vals = [row[k] for a, b, c, row in window]
            if max(vals) > 0:
                engines[k[len(prefix) :]] = [median(vals), max(vals)]
        groups[field] = dict(
            count=len(window),
            engineCount=len(keys),
            active=engines,
            worstCollectMs=max(c for a, b, c, d in window),
            coveredMs=sum(b - a for a, b, c, d in window),
        )
    return dict(windows=groups, errors=len(gpu["errors"]))
