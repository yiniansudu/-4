"""仅在私有桌面用外部测试副本逐局采样。"""
import argparse
import re
from timelines import ASSETS
import json
import shutil
import subprocess
import sys
import tempfile
import threading
import traceback
import uuid
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import run as r
import background_desktop as desktop
from process_cpu import monitor
from process_gpu import sample

BOSS = {2126: (2127, 4060), 2067: (2080, 3600), 2054: (2054, 3471)}
GEAR = dict(suit=341071801, fashionWeapon=342071801, zhouYin=930002006, wing=600006)
MODES = ("full", "sealBody", "wing", "suit", "seal", "pet")


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def setup(profile, cut):
    save = r.load(profile)
    d = save[0]["data"]
    p = d["p1"]
    eq = p["equipments"]
    require(p["charID"] == 20002 and p["showFashion"] == 2, "第一槽需为显示时装的哪吒")
    require(all(eq[k]["id"] == v for k,v in GEAR.items()), "装备不匹配")
    pet = d["petList"]["pets"][0]
    skills = pet["fightSkills"]
    require(pet["id"] == 2002031 and pet["status"] == 1 and len({s["skillId"] for s in skills}) == 17
            and sum(s["type"] == "passive" for s in skills) == 13, "请检查出战狐狸和技能")
    p["level"] = 100
    eq["title"].update(atk="800000", hpMax="900000", mpMax="90000", hit="1")
    d["copyHistory"].extend(dict(id=i, num=1, level=1) for i in (28,46)
                            if not any(x["id"] == i for x in d["copyHistory"]))
    for slot in {"suit": ["suit","fashionWeapon"], "wing":["wing"], "seal":["zhouYin"]}.get(cut, []):
        eq[slot] = -1
    if cut == "pet":
        pet["fightSkills"] = [s for s in skills if s["type"] == "passive"]
    name = "new-" + uuid.uuid4().hex[:12]
    path = r.APP / "test-data" / (name + ".json")
    r.dump(path, save)
    return path


def compile_driver(source):
    r.prepare()
    with tempfile.TemporaryDirectory(dir=r.SANDBOX) as temp:
        folder = shutil.copytree(source / "harness", Path(temp) / "harness")
        # 只在临时驱动记录收到现有日志的时刻。内存缓冲，触发时不写磁盘。
        handler = folder/"com/dusk/AUtils/fileHandler.as"
        body = handler.read_text(encoding="utf8")
        for old, new in [
            ("public static var writes:int", "public static var sealTicks:Array=[]; public static var writes:int"),
            ("buffer += param1.substr(0,350);",
             'if(param1.indexOf("ZhouYin trigger:")>=0 && param1.indexOf("skill=9300320 ")>=0) '
             'sealTicks.push(getTimer()); buffer += param1.substr(0,350);'),
        ]:
            require(body.count(old)==1, "日志插入点变化 "+old)
            body = body.replace(old,new)
        handler.write_bytes(body.encode())
        path = folder / "DevLauncher.as"
        body = path.read_text(encoding="utf8")
        for old, new in [
            ("private var lastFrame:int;", (HERE/"pixels.as").read_text(encoding="utf8") + (HERE/"drive.as").read_text(encoding="utf8") + "\nprivate var lastFrame:int;"),
            ("lastFrame=now;", "lastFrame=now; sampleFrame(now);"),
            ("a = this.script.shift();", "a = this.script.shift(); markStep(a);"),
            ('this.dump("frames.json",JSON.stringify(frames));', 'this.dump("frames.json",JSON.stringify(frames)); flushPerf();'),
            ("frames.length < 3600", "frames.length < 54000"),
        ]:
            require(body.count(old) == 1, "插入点变化 " + old)
            body = body.replace(old, new)
        path.write_bytes(body.encode())
        out = r.APP / "test-data/Regression.swf"
        cmd = [str(r.JAVA), f"-Dapplication.home={r.SDK}", "-Dfile.encoding=UTF-8", "-Duser.language=en",
               "-jar", str(r.SDK / "lib/mxmlc.jar"), "-load-config=",
               f"-compiler.external-library-path={r.TOOLS / 'FFDec/flashlib/airglobal.swc'}",
               "-compiler.source-path=harness", "-target-player=30.0", "-swf-version=17",
               f"-output={out}", "harness/DevLauncher.as"]
        with (r.SANDBOX/"wing-compile.log").open("wb") as log:
            subprocess.run(cmd, cwd=temp, stdout=log, stderr=subprocess.STDOUT, check=True, timeout=90)


def validate(dest, du, cut):
    result = r.load(dest/"result.json")
    require(not any(result[k] for k in ["requests","denied","errors","blocked"]), "AIR 错误或越界请求")
    require(r.load(dest/"process.json")["exit"] == 0, "AIR 退出失败")
    if cut=="sealPixels":
        rows = r.load(dest/"seal-pixels.json")
        expected = [["idle",3],["effect1",43]] + [
            ["zhouyineffect1_"+str(i),n] for i,n in enumerate([16,10,16,18,18],1)]
        require([row[:2] for row in rows]==expected and all(row[3]>0 for row in rows[1:]), "咒印像素审计不完整")
        return "两图集及七个动作像素、矩形一致"
    if cut=="pixels":
        data = r.load(dest/"pixels.json")
        require([row[0] for row in data]==["assets/man/"+n+".swf" for n in ASSETS] and all(row[2] for row in data), "像素审计不完整")
        return "像素一致"
    w = r.load(dest/"wing.json")
    ev = w["events"]
    room, boss = BOSS[du]
    def time_of(tag, *args):
        hit = next((x[0] for x in ev if x[1:2+len(args)] == [tag,*args]),None)
        require(hit is not None, f"缺少阶段 {tag} {args}")
        return hit
    require(time_of("enter",du) < time_of("hero") < time_of("spawn",boss) < time_of("kill",boss)
            < time_of("return-click",True) < time_of("town"), "未完整胜利回图")
    if du == 2126:
        require(time_of("spawn",4059)<time_of("kill",4059)<time_of("return-click",True), "缺至阳祖巫")
    if room!=du:
        require(time_of("gate",du) < time_of("level",room), "缺少换房")
    require(time_of("kill",boss) < max(x[0] for x in ev if x[1:]==["gate",room]),"缺少离场门")
    require(time_of("level",room) < time_of("spawn",boss) and sum(x[1]=="kill" for x in ev)>20, "缺阶段")
    require(not any(x[1]=="error" for x in ev), "驱动异常")
    require(any(x[1] for x in w["ws"]) == (cut!="suit"), "无双触发与分组不符")
    if cut=="sealBody":
        require(any(e[1:]==["sealBody",1,2] for e in ev), "咒印显示设置异常")
    gear = next(x[2] for x in ev if x[1]=="gear")
    expected = [0 if k in {"suit":["suit","fashionWeapon"],"seal":["zhouYin"],"wing":["wing"]}.get(cut,[]) else v
                for k,v in GEAR.items()]
    fox = next(x[2:] for x in ev if x[1]=="fox")
    require(fox[:2]==[2002031,13 if cut=="pet" else 17], f"狐狸 {fox}")
    require(cut=="suit" or (fox[2]==6009400 and not fox[3]), f"无双时装技能 {fox}")
    if cut!="suit":
        require(time_of("charge",10000) < next(t for t,active,_ in w["ws"] if active), "未触发无双")
    require(gear == expected, f"装备 {gear}")
    log = (dest/"events.log").read_text(encoding="utf8",errors="replace")
    if cut == "full":
        require(len(w["sealTicks"]) == log.count("zhouYin=930002006 skill=9300320 nextCd=") > 0,
                "明王咒印触发与计时不符")
        require("SWF_LOADER_DONE assets/wing/610006/1.swf" in log, "刑天之翼未加载")
        require(any(e[1:]==["visible",2,2,2] for e in ev), "全开组隐藏了特效")
        require(any(e[1]=="foxAction" and (71<=e[2]<=75 or 711<=e[2]<=756) for e in ev), "未观察到狐仙技能动作")
    require(("ZhouYin trigger:" in log)==(cut!="seal"), "明王咒印分组错误")
    require(not any(s in log for s in ["RESOURCE_TIMEOUT","RESOURCE_FAILED","REAL_BUNDLE_FAIL","资源加载阶段超时","资源加载失败收敛","素材解码失败","资源失败回调异常"]), "资源错误")
    require(len(r.load(dest/"frames.json")) < 54000, "采样不完整")
    require(len(r.load(dest/"usage.json")["rows"]) > 100, "资源监测缺失")
    return "完整"


def worker(args, log):
    require(desktop.thread_desktop() == args.worker, "非隔离桌面")
    source = args.project / "analysis/回归检查"
    r.PROJECT, r.LIVE = args.project, args.project / "造梦西游4"
    require(args.profile.resolve().name.lower() != "play.json" and args.profile.is_file(), "仅允许隔离副本")
    protected = r.protected_paths()
    init = r.sha(args.profile)
    with r.run_lock():
        compile_driver(source)
        game = args.build.name
        digest = r.sha(args.build)
        require(game == "game-"+digest[:16]+".swf", "构建 SHA 不符")
        shutil.copy2(args.build, r.APP/game)
        require(r.sha(r.APP/game)==digest, "复制失败")
        def play(label):
            audit = label in ("pixels","sealPixels")
            du, cut = (0,label) if audit else label.split(":")
            du = int(du)
            require(audit or (du in BOSS and cut in MODES), label)
            def check(result):
                steps = [[6500,"click","btn_start"],[7500,"click","start_save_btn"],
                         [11500,"notify","cmdCreateBattle",du,args.debug,cut],[280000,"exit"]]
                if cut=="pixels":
                    steps = [[7000,"pixels",["assets/man/"+n+".swf" for n in ASSETS]],[90000,"exit"]]
                if cut=="sealPixels":
                    steps = [[7000,"sealPixels"],[90000,"exit"]]
                threads, errors = [], []
                def observe(proc, dest):
                    log("start", label, dest.name, digest)
                    def watch():
                        try:
                            monitor(proc,dest)
                        except Exception:
                            errors.append(traceback.format_exc())
                    def watch_gpu():
                        try:
                            sample(proc, dest)
                        except (OSError,ValueError) as exc:
                            log("GPU unavailable",dest.name,str(exc))
                    for fn in (watch, watch_gpu):
                        t = threading.Thread(target=fn)
                        t.start()
                        threads.append(t)
                refs = []
                profile = setup(args.profile,cut)
                try:
                    if cut=="sealPixels":
                        folder = r.APP/"assets/man/9300300"
                        for name in ("man","skill"):
                            src = folder/(name+".swf")
                            ref = folder/(name+"_reference.swf")
                            with ref.open("xb") as out:
                                refs.append(ref)
                                out.write(src.read_bytes())
                            require(r.sha(src)==r.sha(ref), "咒印参照文件不一致")
                    dest = r.native(game,profile.stem,steps,observer=observe)
                finally:
                    for t in threads:
                        t.join(10)
                    profile.unlink(missing_ok=True)
                    for ref in refs:
                        ref.unlink(missing_ok=True)
                require(not errors and not any(t.is_alive() for t in threads), str(errors))
                result.add("WING", lambda:validate(dest,du,cut),dest)
            res = r.run_parallel_group("explore",game,{"WING"},check)["WING"]
            after = r.protected_paths()
            require(after==protected and init==r.sha(args.profile), "保护路径变化")
            log("finish",label,json.dumps(res,ensure_ascii=False),len(protected),0)
            return res["状态"]=="通过"

        failed = []
        for label in args.jobs:
            if not play(label):
                failed.append(label)
                if label in ("pixels","sealPixels") or len(failed)>=2:
                    break
        require(not failed, "未完成 "+str(failed))


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--worker")
    ap.add_argument("--project",type=Path,default=r.PROJECT)
    ap.add_argument("--profile",type=Path,required=True)
    ap.add_argument("--build",type=Path)
    ap.add_argument("--reverse",action="store_true",help="三关反序复跑")
    ap.add_argument("--debug", action="store_true")
    ap.add_argument("jobs",nargs="*")
    args=ap.parse_args()
    suite = not args.jobs
    if not suite and args.reverse:
        ap.error("--reverse 仅用于默认三关")
    if suite:
        args.jobs = ["2126:full","2067:full","2054:full"]
        if args.reverse:
            args.jobs.reverse()
    if args.build is None:
        launcher = (args.project/"Start-Game.cs").read_text(encoding="utf-8-sig")
        game, = re.findall(r'private const string ExplorerGameFile = "(game-[a-f0-9]{16}\.swf)";',launcher)
        args.build = args.project/"造梦西游4"/game
    if args.worker:
        def log(*items):
            with (r.SANDBOX/(args.worker+".log")).open("a",encoding="utf8") as f:
                print(*items,file=f)
        try:
            worker(args,log)
        except Exception:
            log(traceback.format_exc())
            raise
    else:
        name=desktop.PREFIX+uuid.uuid4().hex
        print(name,flush=True)
        code=desktop.run_on_private_desktop(name,[sys.executable,"-B","-X","utf8",str(Path(__file__).resolve()),
                   "--worker",name,*sys.argv[1:]],Path.cwd(),deadline=180+350*len(args.jobs))
        path = r.SANDBOX/(name+".log")
        print(path.read_text(encoding="utf8"))
        if suite and code == 0:
            import stats
            dest = r.SANDBOX/("wing-"+name)
            stats.from_log(path,dest,"reverse" if args.reverse else "forward")
            stats.table(dest)
            print(dest/"summary.csv")
        raise SystemExit(code)
