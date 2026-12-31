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
            bar = WindowBar(api, source, proc, proc, lambda: output, lambda: output, explore=explore, track_destination=explore)
            try:
                bar.foreground = lambda: source  # private desktops may have no active window
                bar.last_active = time.monotonic()
                bar.follow()
                rect = w.RECT()
                checked(bar.get_rect(bar.caption, c.byref(rect)))
                target = w.RECT()
                checked(bar.get_rect(output, c.byref(target)))
                report["explore" if explore else "baseline"] = dict(
                    dpi=bar.dpi(output), top=rect.top, bottom=rect.bottom, output=target.top,
                    visibleBottom=bar.bounds(bar.caption).bottom, inset=bar.frame_inset,
                    overlap=rect.bottom-target.top, width=rect.right-rect.left,
                    visibleLeft=bar.bounds(bar.caption).left, visibleRight=bar.bounds(bar.caption).right,
                    outputLeft=target.left, outputRight=target.right, shown=bool(bar.visible(bar.caption)))
                if explore:
                    # Real Windows geometry and hit-testing. The foreground and
                    # Magpie HWND properties are supplied by this isolated test.
                    other = checked(create(0x08000000, "STATIC", "other", 0x80000000,
                                           110, 150, 450, 700, None, None, None, None))
                    handles.append(other)
                    bar.show(other, 4)
                    checked(prop(output, "Magpie.SrcHWND", source))
                    for key, values in (("Src",(90,130,1030,720)), ("Dest",(10,131,1202,879))):
                        for edge, value in zip(("Left","Top","Right","Bottom"), values):
                            checked(prop(output,"Magpie."+key+edge,value))
                    bar.move(output,None,10,130,1192,749,0x14)
                    bar.follow()
                    out = report["explore"]
                    out["hdVisibleBottom"] = bar.bounds(bar.caption).bottom
                    out["hdWidth"] = bar.placement[2]
                    out["hdVisibleLeft"] = bar.bounds(bar.caption).left
                    out["hdVisibleRight"] = bar.bounds(bar.caption).right
                    out["hdOutputLeft"] = bar.bounds(output).left
                    out["hdOutputRight"] = bar.bounds(output).right
                    # A property update can follow the HWND resize without a second
                    # location event. Exercise real HWNDs with simulated DPI metrics.
                    original_dpi = bar.dpi
                    out["resize"] = []
                    for dpi, x, y, width, height, pad in (
                            (120, 40, 100, 1440, 900, 4), (144, 30, 145, 1600, 1000, 9),
                            (96, 100, 180, 940, 590, 0), (96, 10, 130, 1192, 749, 0)):
                        bar.dpi = lambda hwnd: dpi if hwnd == output else original_dpi(hwnd)
                        checked(bar.move(output, None, x, y, width, height, 0x14))
                        bar.follow()
                        expected = [x + pad, y + 1, x + width - pad]
                        for side, value in zip(("Left","Top","Right","Bottom"), expected + [y + height]):
                            checked(prop(output, "Magpie.Dest" + side, value))
                        bar.geometry_dirty = False
                        bar.follow()
                        visible = bar.bounds(bar.caption)
                        actual = [visible.left, visible.bottom, visible.right]
                        out["resize"].append(dict(dpi=dpi, size=[width,height], expected=expected,
                                                  actual=actual, captionHeight=bar.placement[3],
                                                  expectedHeight=max(bar.metric(4, d) + 2 * (bar.metric(33, d) + bar.metric(92, d))
                                                                     for d in (dpi, original_dpi(bar.caption)))))
                    bar.dpi = original_dpi
                    out["partial"] = bool(bar.blocked(other,output))
                    bar.move(other,None,0,0,1300,950,0x14)
                    out["total"] = bool(bar.blocked(other,output))
                    bar.move(other,None,1220,10,200,200,0x14)
                    out["outside"] = bool(bar.blocked(other,output))
                    remove(output,"Magpie.Windowed")
                    bar.follow()
                    out["fullscreen"] = bar.full and bar.shown
                    bar.on_message(bar.caption,0x00A5,0,0)
                    out["folded"] = not bar.shown
                    bar.key = lambda k: 0x8000 if k == 0x79 else 0
                    bar.follow()
                    out["reopened"] = bar.shown
                    # WM_CLOSE is posted only to a dummy window in this process.
                    checked(prop(output,"Magpie.Windowed",1))
                    bar.move(other,None,110,150,450,700,0x14)
                    bar.foreground = lambda: other
                    direct_input = bar.direct_input
                    bar.direct_input = lambda *args: None
                    bar.handle_foreign_foreground(other,output,9)
                    out["backgroundStillVisible"] = bool(bar.visible(bar.caption))
                    stable_geometry = None
                    stable_samples = 0
                    stable_until = time.monotonic() + 30.0
                    while time.monotonic() < stable_until:
                        bar.handle_foreign_foreground(other,output,time.monotonic())
                        current_rect = w.RECT()
                        current_visible = bar.bounds(bar.caption)
                        checked(bar.get_rect(bar.caption,c.byref(current_rect)))
                        geometry = (current_rect.left,current_rect.top,current_rect.right,current_rect.bottom,
                                    current_visible.left,current_visible.top,current_visible.right,current_visible.bottom)
                        if stable_geometry is None:
                            stable_geometry = geometry
                        if geometry != stable_geometry or not bar.visible(bar.caption):
                            raise AssertionError({"backgroundGeometryChanged":geometry,"baseline":stable_geometry})
                        stable_samples += 1
                        time.sleep(.1)
                    out["backgroundStability"] = {"seconds":30,"samples":stable_samples,
                        "rect":stable_geometry,"visible":bool(bar.visible(bar.caption))}
                    bar.direct_input = direct_input
                    bar.show(bar.caption,5)
                    bar.shown = True
                    def pointer(ptr):
                        ptr._obj.x, ptr._obj.y = 36,160
                        return True
                    bar.pointer = pointer
                    bar.direct_input(other,output,10)
                    bar.direct_input(other,output,11)
                    msg = w.MSG()
                    peek = api("PeekMessageW",w.BOOL,c.POINTER(w.MSG),w.HWND,w.UINT,w.UINT,w.UINT)
                    out["pausePosted"] = bool(peek(c.byref(msg),output,0x10,0x10,1))
                    out["activation"] = bar.activation
            finally:
                bar.dispose()
    finally:
        if len(handles) >= 2:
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
            assert current["shown"]
            assert current["width"] == (current["outputRight"] - current["outputLeft"]
                                         + current["activation"]["frameLeftInset"]
                                         + current["activation"]["frameRightInset"])
            assert current["top"] < current["bottom"] == current["output"] + current["inset"]
            assert current["visibleBottom"] == current["output"]
            assert current["visibleLeft"] == current["outputLeft"]
            assert current["visibleRight"] == current["outputRight"]
            assert current["hdVisibleBottom"] == 131
            assert current["hdVisibleRight"] - current["hdVisibleLeft"] == 1192
            assert current["hdVisibleLeft"] == current["hdOutputLeft"]
            assert current["hdVisibleRight"] == current["hdOutputRight"]
            assert all(item["actual"] == item["expected"] for item in current["resize"]), current["resize"]
            assert all(item["captionHeight"] == item["expectedHeight"] for item in current["resize"])
            assert current["partial"] and not current["total"] and not current["outside"]
            assert current["fullscreen"] and current["folded"] and current["reopened"]
            assert current["pausePosted"] and current["backgroundStillVisible"] and current["activation"]["attempts"] == 0
            assert current["backgroundStability"]["seconds"] == 30
            assert current["backgroundStability"]["samples"] >= 250
            assert current["backgroundStability"]["visible"]
        except Exception:
            path.with_suffix(".log").write_text(traceback.format_exc(), encoding="utf8")
            raise
    else:
        name = PREFIX + uuid.uuid4().hex
        path = HERE / "sandbox/reports" / (name + ".json")
        path.parent.mkdir(parents=True, exist_ok=True)
        code = run_on_private_desktop(name, [sys.executable, "-B", "-X", "utf8", str(Path(__file__).resolve()), name],
                                      HERE, deadline=60)
        for file in (path, path.with_suffix(".log")):
            if file.exists():
                print(file.name, file.read_text("utf8"))
        sys.exit(code)
