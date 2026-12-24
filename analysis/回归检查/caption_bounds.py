"""Check native caption bounds on an isolated desktop without sending any input."""
import ctypes as c
from ctypes import wintypes as w
import json
import os
from pathlib import Path
import sys
import time
import traceback
from types import SimpleNamespace
import uuid

from background_desktop import PREFIX, checked, run_on_private_desktop, thread_desktop

HERE = Path(__file__).resolve().parent


def measure(name):
    if not name.startswith(PREFIX) or thread_desktop() != name:
        raise RuntimeError("未进入专属私有桌面")
    sys.path.insert(0, str(HERE.parents[1] / "explorer-display"))
    from launch import api
    from window_bar import WindowBar
    create = api("CreateWindowExW", w.HWND, w.DWORD, w.LPCWSTR, w.LPCWSTR, w.DWORD,
                 w.INT, w.INT, w.INT, w.INT, w.HWND, w.HMENU, w.HINSTANCE, c.c_void_p)
    destroy = api("DestroyWindow", w.BOOL, w.HWND)
    prop = api("SetPropW", w.BOOL, w.HWND, w.LPCWSTR, w.HANDLE)
    remove = api("RemovePropW", w.HANDLE, w.HWND, w.LPCWSTR)
    # Use only our own dummy HWNDs. Neither AIR nor Magpie is started.
    proc = SimpleNamespace(pid=os.getpid(), poll=lambda: None)
    handles = []
    report = {}
    try:
        for title in ("source", "output"):
            handles.append(checked(create(0x08000000, "STATIC", title, 0x80000000, 90, 130,
                                          940, 590, None, None, None, None)))
        source, output = handles
        checked(prop(output, "Magpie.Windowed", 1))
        for explore in (False, True):
            bar = WindowBar(api, source, proc, proc, lambda: output, lambda: output, explore=explore)
            try:
                bar.last_active = time.monotonic()
                bar.follow()
                rect = w.RECT()
                checked(bar.get_rect(bar.caption, c.byref(rect)))
                target = w.RECT()
                checked(bar.get_rect(output, c.byref(target)))
                report["explore" if explore else "baseline"] = dict(
                    dpi=bar.dpi(output), top=rect.top, bottom=rect.bottom, output=target.top,
                    overlap=rect.bottom-target.top, width=rect.right-rect.left, shown=bool(bar.visible(bar.caption)))
            finally:
                bar.dispose()
    finally:
        if len(handles) == 2:
            remove(handles[1], "Magpie.Windowed")
        for window in reversed(handles):
            destroy(window)
    return report


if __name__ == "__main__":
    if len(sys.argv) == 2:
        name = sys.argv[1]
        if name != thread_desktop() or not name.startswith(PREFIX):
            raise RuntimeError("桌面名称不符")
        path = HERE / "sandbox/reports" / (name + ".json")
        try:
            result = measure(name)
            path.write_text(json.dumps(result), encoding="utf8")
            current = result["explore"]
            assert current["shown"] and current["width"] == 940
            assert current["top"] < current["bottom"] == current["output"]
        except Exception:
            path.with_suffix(".log").write_text(traceback.format_exc(), encoding="utf8")
            raise
    else:
        name = PREFIX + uuid.uuid4().hex
        path = HERE / "sandbox/reports" / (name + ".json")
        path.parent.mkdir(parents=True, exist_ok=True)
        code = run_on_private_desktop(name, [sys.executable, "-B", "-X", "utf8", str(Path(__file__).resolve()), name],
                                      HERE, deadline=30)
        for file in (path, path.with_suffix(".log")):
            if file.exists():
                print(file.name, file.read_text("utf8"))
        sys.exit(code)
