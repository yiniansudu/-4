from __future__ import annotations
import ctypes as c
from ctypes import wintypes as w
import json, sys, time, threading, traceback, uuid
from pathlib import Path
from types import SimpleNamespace
from background_desktop import PREFIX, run_on_private_desktop, thread_desktop
import run

def measure(name):
    if thread_desktop() != name or not name.startswith(PREFIX):
        raise RuntimeError("未绑定私有桌面")
    launcher = run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    api = launcher.api
    rect_fn = api("GetWindowRect", w.BOOL, w.HWND, c.POINTER(w.RECT))
    visible = api("IsWindowVisible", w.BOOL, w.HWND)
    iconic = api("IsIconic", w.BOOL, w.HWND)
    show = api("ShowWindow", w.BOOL, w.HWND, w.INT)
    focus = api("SetForegroundWindow", w.BOOL, w.HWND)
    post = api("PostMessageW", w.BOOL, w.HWND, w.UINT, w.WPARAM, w.LPARAM)
    create = api("CreateWindowExW", w.HWND, w.DWORD, w.LPCWSTR, w.LPCWSTR, w.DWORD, w.INT, w.INT, w.INT, w.INT, w.HWND, w.HMENU, w.HINSTANCE, c.c_void_p)
    destroy = api("DestroyWindow", w.BOOL, w.HWND)
    prop = api("GetPropW", w.HANDLE, w.HWND, w.LPCWSTR)
    foreground = api("GetForegroundWindow", w.HWND)
    report = {"desktop": name, "game": game, "sha256": digest, "samples": [], "background": {}, "minimize": {}}
    state = {}
    def rect(hwnd):
        r = w.RECT()
        return (r.left, r.top, r.right, r.bottom) if hwnd and rect_fn(hwnd, c.byref(r)) else None
    def sample(label, source, output, caption, proc_alive=True):
        item = {"label": label, "t": round(time.monotonic()-started,3), "source": rect(source),
                "output": rect(output), "caption": rect(caption), "captionVisible": bool(caption and visible(caption)),
                "sourceIconic": bool(source and iconic(source)), "outputIconic": bool(output and iconic(output)),
                "foreground": int(foreground() or 0), "processAlive": proc_alive}
        if output: item["windowed"] = bool(prop(output, "Magpie.Windowed"))
        report["samples"].append(item)
    result = {}
    def run_game():
        try:
            result["session"] = launcher.run("hd", profile="play", steps=(), version="explore")
        except BaseException:
            result["error"] = traceback.format_exc()
    thread = threading.Thread(target=run_game, daemon=True)
    thread.start()
    started = time.monotonic()
    source = output = caption = None
    try:
        deadline = started + 45
        while time.monotonic() < deadline and thread.is_alive():
            source = launcher.find_window(launcher.SOURCE_CLASS, launcher.SOURCE_TITLE)
            state_path = max((p for p in (run.APP/"sessions").glob("run-*/explorer-display.json") if p.is_file()), key=lambda p: p.stat().st_mtime, default=None)
            if source and state_path:
                try:
                    state_data = run.load(state_path)
                    if state_data.get("controls") and state_data.get("capture"):
                        pid = state_data["source"]["pid"]
                        output = launcher.find_window(launcher.MAGPIE_CLASS, None)
                        caption = launcher.find_window("ZaomengExplorerCaption", "造梦西游4 · 探索版")
                        if launcher.window_pid(source) != pid:
                            source = None
                        if output and launcher.window_pid(output) == state_data["output"]["pid"]:
                            break
                except (OSError, ValueError, KeyError): pass
            time.sleep(.2)
        if not (source and output and caption):
            raise RuntimeError("高清窗口或顶栏未在 45 秒内建立")
        for _ in range(8):
            sample("foreground", source, output, caption, True); time.sleep(.25)
        other = create(0, "STATIC", "window stability cover", 0x00CF0000, 100, 120, 500, 400, None, None, None, None)
        try:
            focus(other)
            background_start = time.monotonic()
            while time.monotonic() - background_start < 30:
                sample("background", source, output, caption, thread.is_alive()); time.sleep(.25)
            report["background"] = {"seconds": round(time.monotonic()-background_start,2), "captionVisibleAll": all(x["captionVisible"] for x in report["samples"] if x["label"]=="background"), "sourceRects": sorted({x["source"] for x in report["samples"] if x["label"]=="background"}), "outputRects": sorted({x["output"] for x in report["samples"] if x["label"]=="background"}), "captionRects": sorted({x["caption"] for x in report["samples"] if x["label"]=="background"})}
        finally:
            show(other, 0); destroy(other)
        focus(source); time.sleep(.4)
        show(source, 6); minimized_start = time.monotonic()
        while time.monotonic() - minimized_start < 3:
            sample("minimized", source, output, caption, thread.is_alive()); time.sleep(.25)
        show(source, 9); focus(source); restored_start = time.monotonic()
        while time.monotonic() - restored_start < 5:
            sample("restored", source, output, caption, thread.is_alive()); time.sleep(.25)
        report["minimize"] = {"seconds": round(time.monotonic()-minimized_start,2), "iconicAll": all(x["sourceIconic"] for x in report["samples"] if x["label"]=="minimized"), "restoredVisible": any(not x["sourceIconic"] and x["captionVisible"] for x in report["samples"] if x["label"]=="restored")}
        post(source, 0x10, 0, 0); thread.join(15)
        if thread.is_alive(): raise RuntimeError("游戏未在关闭后退出")
        report["session"] = str(result.get("session",""))
        if result.get("error"): raise RuntimeError(result["error"])
        stable = [x for x in report["samples"] if x["label"]=="background"]
        assert report["background"]["captionVisibleAll"] and len({x["source"] for x in stable})==1 and len({x["output"] for x in stable})==1 and len({x["caption"] for x in stable})==1
        assert report["minimize"]["iconicAll"] and report["minimize"]["restoredVisible"]
    finally:
        if thread.is_alive() and source: post(source, 0x10, 0, 0)
        thread.join(15)
    return report

def main():
    if len(sys.argv) == 2:
        name = sys.argv[1]; path = run.SANDBOX/"reports"/(name+"-window-stability.json")
        try: report=measure(name); run.dump(path,report); return 0
        except BaseException: path.write_text(json.dumps({"error":traceback.format_exc()},ensure_ascii=False,indent=2),encoding="utf-8"); return 1
    name = PREFIX + uuid.uuid4().hex
    with run.run_lock():
        protected = run.protected_paths(); path=run.SANDBOX/"reports"/(name+"-window-stability.json")
        code=run_on_private_desktop(name,[sys.executable,"-B","-X","utf8",str(Path(__file__).resolve()),name],run.HERE,deadline=180)
        print(path.read_text(encoding="utf-8"))
        return code

if __name__ == "__main__": raise SystemExit(main())
