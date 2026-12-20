"""Win32 observations. Mouse injection is limited to this run's own windows."""
import ctypes as c
import sys
from pathlib import Path
from ctypes import wintypes as w
import shutil
import subprocess
import threading
import time

from run import APP, SANDBOX, DESCRIPTOR, TOOLS, BASE, click, load, dump, log, profile, require
import launch as m
from window_bar import CLASS, TITLE

win = m.api
foreground = win("GetForegroundWindow", w.HWND)
focus = win("SetForegroundWindow", w.BOOL, w.HWND)
is_iconic = win("IsIconic", w.BOOL, w.HWND)
post = win("PostMessageW", w.BOOL, w.HWND, w.UINT, w.WPARAM, w.LPARAM)
show = win("ShowWindowAsync", w.BOOL, w.HWND, w.INT)
prop = win("GetPropW", w.HANDLE, w.HWND, w.LPCWSTR)
rect_fn = win("GetWindowRect", w.BOOL, w.HWND, c.POINTER(w.RECT))
window_at = win("WindowFromPoint", w.HWND, w.POINT)
ancestor = win("GetAncestor", w.HWND, w.HWND, w.UINT)
mouse = win("mouse_event", None, w.DWORD, w.DWORD, w.DWORD, w.DWORD, c.c_size_t)
cursor = win("GetCursorPos", w.BOOL, c.POINTER(w.POINT))
metric = win("GetSystemMetrics", w.INT, w.INT)
find_child = win("FindWindowExW", w.HWND, w.HWND, w.HWND, w.LPCWSTR, w.LPCWSTR)


def startup_sample(proc, dest, started):
    """Observe the instrumented AIR wrapper until its actual menu button exists."""
    hung_count = timeout_count = samples = 0
    events = dest / "events.log"
    while proc.poll() is None and time.monotonic() - started < 35:
        if events.exists() and b"login ready" in events.read_bytes():
            return dict(menu=True, hung=hung_count, timeouts=timeout_count, samples=samples,
                        seconds=round(time.monotonic() - started, 2))
        h = m.find_window(m.SOURCE_CLASS, m.SOURCE_TITLE)
        if h and m.window_pid(h) == proc.pid and m.visible(h):
            samples += 1
            hung_count += bool(m.hung(h))
            result = c.c_size_t()
            timeout_count += not bool(m.send_timeout(h, 0, 0, 0, 2, 60, c.byref(result)))
        time.sleep(.10)
    return dict(menu=False, hung=hung_count, timeouts=timeout_count, samples=samples)


def until(fn, seconds, reason):
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        got = fn()
        if got:
            return got
        time.sleep(.08)
    raise RuntimeError(reason)


def coords(hwnd):
    r = w.RECT()
    if not rect_fn(hwnd, c.byref(r)):
        raise RuntimeError("目标窗口无坐标")
    return r.left, r.top, r.right, r.bottom


def place(x, y):
    l, t, width, height = (metric(v) for v in (76, 77, 78, 79))
    mouse(0xC001, round((x-l)*65535/(width-1)), round((y-t)*65535/(height-1)),0,0)


def position():
    p = w.POINT()
    cursor(c.byref(p))
    return p.x,p.y


def hit_caption(bar, code):
    l,t,r,_=coords(bar)
    for y in range(t+12,t+37,3):
        hits=[]
        for x in range(r-16,r-203,-5):
            out=c.c_size_t()
            if m.send_timeout(bar,0x84,0,((y&65535)<<16)|(x&65535),2,200,c.byref(out)) and out.value==code:
                hits.append(x)
        if len(hits)>=3:
            return hits[len(hits)//2],y
    raise RuntimeError(f"系统标题栏没有找到按钮 {code}")


def aim(target, x, y):
    for _ in range(10):
        place(x,y)
        time.sleep(.075)
        at=position()
        if abs(at[0]-x)<=4 and abs(at[1]-y)<=4 and ancestor(window_at(w.POINT(*at)),2)==target:
            return
    raise RuntimeError(f"模拟指针没有到达目标窗口 {target}，目标坐标 {x},{y}")


def press():
    mouse(2,0,0,0,0)
    try:
        time.sleep(.12)
    finally:
        mouse(4,0,0,0,0)


def test_control(launcher, evidence, name, restore_bag, move, switch, close_button, launcher_pid):
    report=None
    seen={}
    try:
        def find_record():
            for path in (APP/"sessions").glob("run-*/explorer-display.json"):
                try:
                    record=load(path)
                except (ValueError,OSError):
                    continue
                if record.get("profile")==name and record.get("controls"):
                    return path.parent,record
        report,seen=until(find_record,34,"找不到本次高清与系统标题栏")
        source=m.find_window(m.SOURCE_CLASS,m.SOURCE_TITLE)
        game_pid=seen["source"]["pid"]
        magpie_pid=seen["output"]["pid"]
        if m.window_pid(source)!=game_pid:
            raise RuntimeError("源窗口不属于本次测试")
        def scaled():
            h=m.find_window(m.MAGPIE_CLASS,None)
            return h if h and m.visible(h) and m.window_pid(h)==magpie_pid else None
        def bar():
            h=m.find_window(CLASS,TITLE)
            return h if h and m.visible(h) and m.window_pid(h)==launcher_pid else None
        evidence["foreground_before_actions"]=m.window_pid(foreground()) if foreground() else None
        focus(source)
        evidence["capture"]=dict(source=seen["source"],output=seen["output"])
        if move:
            try:
                caption=until(bar,5,"未显示原生标题栏")
                l,t,_,_=coords(caption)
                x,y=l+210,t+24
                focus(source)
                aim(caption,x,y)
                mouse(2,0,0,0,0)
                try:
                    for j in range(1,11):
                        place(x+j*4,y+j*4)
                        time.sleep(.045)
                finally:
                    mouse(4,0,0,0,0)
                updated=until(lambda:(p:=coords(caption)) and p[0]>=l+20 and p[1]>=t+20 and p,
                              5,"标题栏未随拖动移动")
                evidence["drag"]=[l,t,updated[0],updated[1]]
            except RuntimeError as exc:
                evidence["drag_error"]=str(exc)
        if switch:
            try:
                h=until(bar,5,"标题栏不可见")
                aim(h,*hit_caption(h,9))
                press()
                full=until(lambda:(v:=scaled()) and not prop(v,"Magpie.Windowed") and v,
                           8,"最大化未进入高清全屏")
                evidence["fullscreen"]=m.describe(full)
                key=None
                while True:
                    key=find_child(w.HWND(-3),key,"Magpie_Hotkey",None)
                    if not key:
                        raise RuntimeError("找不到本次 Magpie 的窗口化命令")
                    if m.window_pid(key)==magpie_pid:
                        break
                post(key,0x312,1,0)
                back=until(lambda:(v:=scaled()) and prop(v,"Magpie.Windowed") and v,
                           9,"未恢复窗口模式")
                evidence["windowed"]=m.describe(back)
            except RuntimeError as exc:
                evidence["switch_error"]=str(exc)
        if restore_bag:
            try:
                bag=report/"bag-live.json"
                until(bag.is_file,25,"没有打开背包")
                before=load(bag)
                post(source,0x112,0xF020,0)
                until(lambda:is_iconic(source),4,"无法从游戏窗口最小化")
                start=time.monotonic()
                time.sleep(30)
                assert is_iconic(source),"最小化状态提前结束"
                evidence["minimized_seconds"]=round(time.monotonic()-start,2)
                show(source,9)
                focus(source)
                until(lambda:not is_iconic(source) and foreground()==source,5,"无法恢复游戏前台")
                # Magpie moves the real cursor back to AIR coordinates. Validate the real hit target.
                key, tab=("btn_zb",0) if before["tab"]==1 else ("btn_dj",1)
                x,y=before["buttons"][key]
                d=m.describe(source)
                place(5,125)
                time.sleep(.15)
                scaled_shape=m.describe(scaled() or source)
                place(round(scaled_shape["left"]+x*scaled_shape["width"]/940),
                      round(scaled_shape["top"]+y*scaled_shape["height"]/590))
                time.sleep(.18)
                aim(source,round(d["left"]+x*d["width"]/940),round(d["top"]+y*d["height"]/590))
                sent=log(report).count("physical-click")
                press()
                until(lambda:log(report).count("physical-click")>sent,2,"恢复后第一次点击没有到达 AIR")
                until(lambda:load(bag)["tab"]==tab,2,"恢复后第一次点击未切换背包标签")
                until(scaled,4,"恢复后没有高清输出")
                evidence["restore"]=[before["tab"],tab]
            except (RuntimeError,AssertionError) as exc:
                evidence["restore_error"]=str(exc)
        if close_button:
            try:
                h=until(bar,6,"恢复后标题栏不可见")
                # Leave the scaled client so Magpie releases mouse remapping first.
                place(5,125)
                time.sleep(.16)
                aim(h,*hit_caption(h,20))
                press()
                evidence["close_clicked"]=True
                return
            except RuntimeError as exc:
                evidence["close_error"]=str(exc)
        if m.window_pid(source)==game_pid:
            post(source,0x10,0,0)
    except Exception as exc:
        evidence["error"]=str(exc)
        if "source" in seen:
            source=m.find_window(m.SOURCE_CLASS,m.SOURCE_TITLE)
            if source and m.window_pid(source)==seen["source"]["pid"]:
                post(source,0x10,0,0)


def use_disposable_magpie(launcher):
    app=SANDBOX/"magpie"
    real=TOOLS/"Zaomeng4-Explorer-HD/magpie"
    if not (real/"Magpie.exe").is_file():
        raise RuntimeError("缺少本机便携 Magpie")
    if app.resolve().parent!=SANDBOX.resolve() or (app/"config").resolve()!=app.resolve()/"config":
        raise RuntimeError("隔离 Magpie 目录指向外部")
    copied=subprocess.run(["robocopy",str(real),str(app),"/E","/R:1","/W:0","/XJ",
                          "/XD","config","cache","logs","/NFL","/NDL","/NJH","/NJS","/NP"],
                          capture_output=True,timeout=120)
    if copied.returncode>=8:
        raise RuntimeError("无法复制便携高清工具")
    (app/"config").mkdir(exist_ok=True)
    launcher.MAGPIE=app


def hd_window(results, launcher):
    ids=("HD-CAPTURE","HD-DRAG","HD-SWITCH","HD-EXIT","HD-BAG-RESTORE")
    if launcher.existing_magpie() or any(launcher.find_window(launcher.SOURCE_CLASS,t)
                                         for t in (launcher.SOURCE_TITLE,launcher.ORIGINAL_TITLE)):
        results.blocked(ids,"已有游戏或 Magpie。未发送模拟输入")
        return
    try:
        use_disposable_magpie(launcher)
    except (OSError, RuntimeError, subprocess.SubprocessError) as exc:
        results.blocked(ids,str(exc))
        return
    name=profile()
    restore=results.should("HD-BAG-RESTORE")
    steps=[]
    if restore:
        steps=[[11500,"click","btn_start"],[12500,"click","start_save_btn"],click(16500,"btn_bb"),
               [18000,"bag-tab","btn_dj"],[18500,"bag-probe"]]
        steps += [[i,"bag-probe"] for i in range(19000,105000,750)]
    steps += [[110000 if restore else 44000,"exit"]]
    evidence={}
    steps_path = APP/"test-data"/(name+"-steps.json")
    dump(steps_path,steps)
    cmd = [sys.executable,"-B","-X","utf8",str(Path(__file__).with_name("hd_child.py")),
           str(SANDBOX),name,results.variant]
    with (SANDBOX/(name+"-launcher.log")).open("wb") as fd:
        proc=subprocess.Popen(cmd,cwd=SANDBOX,stdout=fd,stderr=subprocess.STDOUT)
        worker=threading.Thread(target=test_control,args=(launcher,evidence,name,restore,
                   results.should("HD-DRAG"),results.should("HD-SWITCH"),results.should("HD-EXIT"),
                   proc.pid),daemon=True)
        worker.start()
        try:
            code=proc.wait(timeout=160)
        except subprocess.TimeoutExpired:
            # The AIR script has its own exit deadline. Leave its cleanup time before terminating.
            worker.join(timeout=3)
            proc.terminate()
            proc.wait(timeout=10)
            code=None
        worker.join(timeout=4)
    matching=[p.parent for p in (APP/"sessions").glob("run-*/explorer-display.json")
              if load(p).get("profile")==name]
    if len(matching)!=1 or code not in (0,1):
        results.blocked(ids,f"高清子进程无完整报告，见 sandbox/{name}-launcher.log")
        return
    dest=matching[0]
    final=load(dest/"explorer-display.json")
    dump(dest/"window-evidence.json",evidence)
    def capture():
        assert final["capture"] and final.get("controls") and final["source"]["width"]==940 and final["source"]["height"]==590,final.get("hd_warning")
        assert final["output"]["width"]>940 and final["output"]["height"]>590,final["output"]
        return {"源客户区":[940,590],"高清客户区":[final["output"]["width"],final["output"]["height"]]}
    results.add("HD-CAPTURE",capture,dest)
    results.add("HD-DRAG",lambda:require("drag" in evidence,evidence.get("drag_error") or evidence.get("error")),dest)
    results.add("HD-SWITCH",lambda:require(evidence.get("fullscreen") and evidence.get("windowed"),
                evidence.get("switch_error") or "系统最大化后调用 Magpie 的窗口化命令通过"),dest)
    results.add("HD-EXIT",lambda:require(evidence.get("close_clicked") and final.get("game_exit")==0 and
                final.get("magpie_exited") and not launcher.existing_magpie(),
                evidence.get("close_error") or "标题栏关闭，游戏及本次 Magpie 均退出"),dest)
    results.add("HD-BAG-RESTORE",lambda:require(evidence.get("restore") and evidence.get("minimized_seconds",0)>=30,
                evidence.get("restore_error") or "背包最小化 30 秒，恢复后首击切页且高清恢复"),dest)
