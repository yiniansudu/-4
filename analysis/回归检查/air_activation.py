"""Private desktop only. Switch between the sandbox AIR and our own test HWND.
The harness exercises AS3 event handlers. No OS keyboard or pointer input is sent.
"""
import ctypes as c
from ctypes import wintypes as w
from pathlib import Path
import sys
import time
import traceback
import uuid

import run
from background_desktop import PREFIX, checked, run_on_private_desktop, thread_desktop, get_desktop, object_name


def exercise(name, report):
    if not name.startswith(PREFIX) or thread_desktop() != name:
        raise RuntimeError("未绑定到专属私有桌面")
    launcher = run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    report.update(game=game, sha256=digest, transitions=[])
    api = launcher.api
    create = api("CreateWindowExW",w.HWND,w.DWORD,w.LPCWSTR,w.LPCWSTR,w.DWORD,
                 w.INT,w.INT,w.INT,w.INT,w.HWND,w.HMENU,w.HINSTANCE,c.c_void_p)
    destroy = api("DestroyWindow",w.BOOL,w.HWND)
    show = api("ShowWindow",w.BOOL,w.HWND,w.INT)
    iconic = api("IsIconic",w.BOOL,w.HWND)
    active = api("SetForegroundWindow",w.BOOL,w.HWND)
    foreground = api("GetForegroundWindow",w.HWND)
    find = api("FindWindowW",w.HWND,w.LPCWSTR,w.LPCWSTR)
    owner = api("GetWindowThreadProcessId",w.DWORD,w.HWND,c.POINTER(w.DWORD))

    def observe(proc, dest):
        other = checked(create(0,"STATIC","Round 4",0x00CF0000,100,110,480,470,None,None,None,None))
        try:
            for label in ("bag", "settings", "map"):
                deadline = time.monotonic()+26
                while not (dest / ("obs-"+label+".json")).exists():
                    if proc.poll() is not None or time.monotonic() > deadline:
                        raise RuntimeError("未取得面板观测 " + label)
                    time.sleep(.05)
                hwnd = checked(find(None,"造梦西游4 · 探索版"))
                pid = w.DWORD()
                thread = owner(hwnd,c.byref(pid))
                if proc.poll() is not None or pid.value != proc.pid or object_name(get_desktop(thread)) != name:
                    raise RuntimeError("非本次私有桌面 AIR")
                show(other,5)
                away = bool(active(other))
                time.sleep(.4)
                away_seen = foreground()==other
                back = bool(active(hwnd)) if proc.poll() is None else False
                time.sleep(.3)
                report["transitions"].append(dict(panel=label,away=away,awaySeen=away_seen,
                                                  back=back,backSeen=foreground()==hwnd))
                show(other,0)
                # On an inactive desktop Windows may deny foreground changes.
                # Measure native minimize/restore separately, without synthetic input.
                if proc.poll() is not None or owner(hwnd,c.byref(pid)) != thread or pid.value != proc.pid:
                    raise RuntimeError("私有桌面 AIR 已退出")
                show(hwnd,6)
                time.sleep(.24)
                report["transitions"][-1]["minimized"] = bool(iconic(hwnd))
                if proc.poll() is not None or owner(hwnd,c.byref(pid)) != thread or pid.value != proc.pid:
                    raise RuntimeError("私有桌面 AIR 已退出")
                show(hwnd,9)
                time.sleep(.25)
                report["transitions"][-1]["restored"] = bool(launcher.visible(hwnd) and not iconic(hwnd))
        finally:
            destroy(other)

    settings = "modules.systemset::SystemSetModule"
    profile = run.profile(lambda f:f[0]["data"]["p1"].update(level=80))
    steps = run.BASE+[run.click(11500,"btn_bb"),run.obs(13600,"bag",run.BAG),
            run.nth(16300,run.BAG,"btn_close"),run.obs(17600,"bagClosed",run.BAG),
            [18100,"notify","CMD_CREATE_SYSTEMSET"],run.obs(20200,"settings",settings),
            run.nth(22900,settings,"btn_close"),run.obs(24100,"settingsClosed",settings),
            run.click(24700,"btn_sj"),run.obs(26700,"map","st2"),run.click(29400,"st2"),
            [36700,"r3-state","scene"],[37300,"shot"],[38000,"exit"]]
    dest = run.native(game,profile,steps,observer=observe)
    report.update(session=dest.name,process=run.load(dest/"process.json"),result=run.load(dest/"result.json"),
                  input=[line for line in (dest/"events.log").read_text("utf8").splitlines() if "air-input" in line],
                  panels=[run.get_obs(dest,k) for k in ("bag","bagClosed","settings","settingsClosed","map")],
                  xumi='"mid":1004' in (dest/"events.log").read_text("utf8") and
                       "::TownBattleMap " in (dest/"37300.txt").read_text("utf8"))
    report["restoreVerified"] = len(report["transitions"]) == 3 and all(
        r["minimized"] and r["restored"] for r in report["transitions"])
    report["foregroundVerified"] = all(r["awaySeen"] and r["backSeen"] for r in report["transitions"])
    assert report["restoreVerified"]
    assert run.result_ok(dest) and report["process"]["exit"] == 0
    assert report["panels"] == [True,False,True,False,True] and report["xumi"]


def main():
    if len(sys.argv)==2:
        name=sys.argv[1]
        if thread_desktop()!=name or not name.startswith(PREFIX):
            raise RuntimeError("非私有桌面")
        report={"desktop":name}
        try:
            exercise(name,report)
        except Exception:
            report["error"]=traceback.format_exc()
            return 1
        finally:
            run.dump(run.SANDBOX/"reports"/(name+"-air.json"),report)
        return 0
    name=PREFIX+uuid.uuid4().hex
    with run.run_lock():
        run.scratch_inventory()
        protected=run.protected_paths()
        path=run.SANDBOX/"reports"/(name+"-air.json")
        path.parent.mkdir(parents=True,exist_ok=True)
        try:
            code=run_on_private_desktop(name,[sys.executable,"-B","-X","utf8",str(Path(__file__).resolve()),name],
                                        run.HERE,deadline=240)
            report=run.load(path)
            changed=run.check_protection(report,protected)
            run.dump(path,report)
            print(path,report)
            return code or int(bool(changed))
        finally:
            run.cleanup_sandbox()


if __name__=="__main__":
    sys.exit(main())
