"""Run player-facing regression checks against the SWFs selected by Start-Game.cs."""
from __future__ import annotations

import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from contextvars import ContextVar
import csv
from copy import deepcopy
from fnmatch import fnmatchcase
import hashlib
import importlib
import json
import msvcrt
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import sys
import time
import uuid

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
SANDBOX = HERE / "sandbox"
APP = SANDBOX / "造梦西游4"
LIVE = PROJECT / "造梦西游4"
FIXTURE = HERE / "fixtures" / "角色样例.json"
TOOLS = Path("D:/Codex/Tools")
SDK = TOOLS / "Apache-Flex-SDK-4.16.1/apache-flex-sdk-4.16.1"
JAVA = TOOLS / "EclipseTemurin-JRE-21.0.13/bin/java.exe"
AIR = TOOLS / "AIR-Runtime-30.0.0.107"
DESCRIPTOR = "test-data/Regression.xml"
GROUP_DESCRIPTOR = ContextVar("group_descriptor", default=DESCRIPTOR)
CASE_FILE = HERE / "检查项目录.csv"
XP, SPIRIT, BOX, REWARD = 149100007, 198200002, 199800036, 179600025
GIFT, HIGH_RECHARGE, COUPON_GIFT = 199200028, 172300001, 199300012
VIP_IDS = [int(x) for x in (HERE / "fixtures" / "VIP8奖励.txt").read_text(encoding="utf-8").split()]
MALL = "modules.mall::MallModule"
GIFT_VIEW = "modules.mall.view::MallGiftBagView"
BAG = "modules.backPack::BackPackModule"
VIP = "modules.vip2::Vip2Module"
VIP_CONTENT = "modules.vip2.view::Vip2ContentView"
WING = "modules.wing::WingModule"
BODY = "modules.bodyStrong::BodyStrongModule"
TOTAL = "modules.recharge.view::RechargeTotal6View"
RECHARGE = "modules.recharge.view::RechargeSelectView"
WARN = "org.moon::WarnBar"
BASE = [[6500, "click", "btn_start"], [7500, "click", "start_save_btn"]]


def load(path):
    return json.loads(Path(path).read_text(encoding="utf-8-sig"))


def dump(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def sha(path):
    with Path(path).open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest() if hasattr(hashlib, "file_digest") else sha_stream(f)


def sha_stream(f):
    digest = hashlib.sha256()
    for block in iter(lambda: f.read(1024 * 1024), b""):
        digest.update(block)
    return digest.hexdigest()


def sandbox_entry(path):
    """Inspect a sandbox entry without following NTFS reparse points."""
    if not path.is_relative_to(SANDBOX):
        raise RuntimeError(f"路径超出回归隔离目录 {path}")
    try:
        info = path.lstat()
    except FileNotFoundError:
        return None
    if info.st_file_attributes & stat.FILE_ATTRIBUTE_REPARSE_POINT:
        raise RuntimeError(f"隔离路径包含重解析点，停止操作 {path}")
    return info


def scratch_inventory():
    """Return the generated file allowlist. Session and report trees are excluded."""
    if SANDBOX.resolve() != HERE / "sandbox" or APP.resolve() != SANDBOX / "造梦西游4":
        raise RuntimeError("回归隔离目录解析异常")
    for folder in (SANDBOX, APP, APP/"sessions", SANDBOX/"reports"):
        info = sandbox_entry(folder)
        if info is not None and not stat.S_ISDIR(info.st_mode):
            raise RuntimeError(f"预期为隔离目录 {folder}")
    files, dirs = [], []

    def visit(path, directory=False):
        info = sandbox_entry(path)
        if info is None:
            return
        if stat.S_ISDIR(info.st_mode) and directory:
            for child in path.iterdir():
                child_info = sandbox_entry(child)
                if child_info is not None:
                    visit(child, stat.S_ISDIR(child_info.st_mode))
            dirs.append(path)
        elif stat.S_ISREG(info.st_mode) and not directory:
            files.append((path, info.st_size))
        else:
            raise RuntimeError(f"临时路径类型与预期不符 {path}")

    for folder in (APP/"assets", APP/"config", APP/"test-data", SANDBOX/"magpie",
                   SANDBOX/"explorer-display"):
        visit(folder, directory=True)
    for path in (SANDBOX/"Start-Game.cs", SANDBOX/"harness-compile.log",
                 APP/"launcher.swf", APP/"ZaomengExploreQuality.xml", APP/"存档编辑.json"):
        visit(path)
    if SANDBOX.is_dir():
        for path in SANDBOX.iterdir():
            if re.fullmatch(r"new-[a-f0-9]{12}-launcher\.log", path.name):
                visit(path)
    if APP.is_dir():
        for path in APP.iterdir():
            if re.fullmatch(r"game-[a-f0-9]{16}\.swf", path.name):
                visit(path)
    return files, dirs


def cleanup_sandbox():
    files, dirs = scratch_inventory()
    removed = size = 0
    descriptor = APP / DESCRIPTOR
    reference = descriptor.read_bytes() if any(p == descriptor for p, _ in files) else b""
    for path, length in files:
        if sandbox_entry(path) is not None:
            match = re.fullmatch(r"Regression-([a-f0-9]{32})\.xml", path.name)
            anchor = b"<id>local.codex.ZaomengRegression</id>"
            if match and path.parent == APP/"test-data" and reference.count(anchor) == 1:
                # If the private job was cancelled, its worker may not have run finally.
                app_id = "local.codex.ZaomengRegression.parallel." + match[1]
                expected = reference.replace(anchor, f"<id>{app_id}</id>".encode("ascii"))
                if length == len(expected) and path.read_bytes() == expected:
                    discard_air_marker(Path(os.environ["APPDATA"]).resolve(strict=True) / app_id)
            path.unlink()
            removed += 1
            size += length
    for path in dirs:
        if sandbox_entry(path) is not None:
            path.rmdir()
    return removed, size


def prepare():
    if not (PROJECT / "Start-Game.cs").is_file() or SANDBOX.resolve().parent != HERE:
        raise RuntimeError("隔离目录或项目根目录不正确")
    APP.mkdir(parents=True, exist_ok=True)
    if APP.resolve().parent != SANDBOX.resolve():
        raise RuntimeError("游戏测试目录指向隔离目录外")
    for folder in ("assets", "config", "sessions", "test-data"):
        target = APP / folder
        if target.resolve() != APP.resolve() / folder:
            raise RuntimeError(f"隔离子目录指向外部 {target}")
    for folder in ("assets", "config"):
        # Copies are private to the sandbox. Never use links to live assets or saves.
        proc = subprocess.run(["robocopy", str(LIVE / folder), str(APP / folder), "/E",
                               "/R:1", "/W:0", "/MT:12", "/XJ", "/NFL", "/NDL", "/NJH",
                               "/NJS", "/NP"], capture_output=True, timeout=600)
        if proc.returncode >= 8:
            raise RuntimeError(f"无法复制 {folder}，Robocopy 退出码 {proc.returncode}")
    (APP / "sessions").mkdir(exist_ok=True)
    (APP / "test-data").mkdir(exist_ok=True)
    (SANDBOX / "explorer-display").mkdir(exist_ok=True)
    if (SANDBOX / "explorer-display").resolve() != SANDBOX.resolve() / "explorer-display":
        raise RuntimeError("高清测试目录指向外部")
    for name in ("launch.py", "window_bar.py", "direct_surface.py", "magpie_session.py", "magpie-hd.default.json"):
        shutil.copy2(PROJECT / "explorer-display" / name, SANDBOX / "explorer-display" / name)
    shutil.copy2(PROJECT / "Start-Game.cs", SANDBOX / "Start-Game.cs")
    for name in ("launcher.swf", "ZaomengExploreQuality.xml"):
        shutil.copy2(LIVE / name, APP / name)
    (APP / "存档编辑.json").write_text("{}", encoding="utf-8")
    shutil.copy2(HERE / "harness" / "Regression.xml", APP / DESCRIPTOR)
    out = APP / "test-data/Regression.swf"
    cmd = [str(JAVA), f"-Dapplication.home={SDK}", "-Dfile.encoding=UTF-8",
           "-Duser.language=en", "-jar", str(SDK / "lib/mxmlc.jar"), "-load-config=",
           f"-compiler.external-library-path={TOOLS / 'FFDec/flashlib/airglobal.swc'}",
           "-compiler.source-path=harness", "-target-player=30.0", "-swf-version=17",
           f"-output={out}", "harness/DevLauncher.as"]
    result = subprocess.run(cmd, cwd=HERE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=90)
    (SANDBOX / "harness-compile.log").write_bytes(result.stdout)
    if result.returncode or not out.is_file():
        tail = result.stdout.decode("utf-8", errors="replace").strip().splitlines()[-8:]
        raise RuntimeError("测试驱动编译失败。" + " | ".join(tail))
    sys.path.insert(0, str(SANDBOX / "explorer-display"))
    return importlib.import_module("launch")


def profile(update=None):
    seed = load(FIXTURE)
    if update:
        update(seed)
    name = "new-" + uuid.uuid4().hex[:12]
    dump(APP / "test-data" / f"{name}.json", seed)
    return name


def native(game, name, steps, measure_start=False, observer=None):
    # Same shipped game bytes. Only the AIR wrapper is instrumented.
    tag = "run-" + uuid.uuid4().hex[:12]
    dest = APP / "sessions" / tag
    dest.mkdir()
    adl = AIR / "bin/adl.exe"
    args = [str(adl), "-runtime", str(AIR / "runtime"), "-nodebug",
            str(APP / GROUP_DESCRIPTOR.get()), str(APP), "--", tag, game, name,
            json.dumps(steps, ensure_ascii=False, separators=(",", ":"))]
    start = time.monotonic()
    with (dest / "air-output.log").open("wb") as out:
        proc = subprocess.Popen(args, cwd=APP, stdout=out, stderr=subprocess.STDOUT,
                                creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            if observer is not None:
                observer(proc, dest)
            if measure_start:
                from window_checks import startup_sample
                try:
                    dump(dest / "startup.json", startup_sample(proc, dest, start))
                except Exception as exc:
                    dump(dest / "startup.json", {"error": str(exc)})
            timed_exit = max((x[0] for x in steps), default=0) / 1000 + 55
            code = proc.wait(timeout=timed_exit)
        except subprocess.TimeoutExpired:
            code = None
        finally:
            if proc.poll() is None:
                proc.terminate()
                proc.wait(timeout=10)
    dump(dest / "process.json", {"exit": code})
    return dest


def nth(t, parent, target, i=0):
    return [t, "nth", parent, target, i]


def click(t, name):
    return [t, "click", name]


def state(t, name, ids):
    return [t, "state", name, ids]


def obs(t, name, draw):
    return [t, "exists", name, draw]


def get_obs(dest, label):
    return load(dest / f"obs-{label}.json")


def get_state(dest, label):
    return load(dest / f"state-{label}.json")


def count(snapshot, n):
    return tuple(next(c[1:] for c in snapshot["counts"] if c[0] == n))


def increment(before, after, n):
    return tuple(b - a for a, b in zip(count(before, n), count(after, n)))


def log(dest):
    return (dest / "events.log").read_text(encoding="utf-8")


def probes(dest):
    return {p.stem[6:]:load(p) for p in dest.glob("probe-*.json")}


def goods(probe, view=GIFT_VIEW):
    views = [v for v in probe if v["view"] == view] if view else probe
    assert len(views) == 1, [r["view"] for r in views]
    return views[0]["goods"]


def result_ok(dest):
    r = load(dest / "result.json")
    assert r.get("entry") == "Preload" and r["configs"] > 0 and not any(
        r[k] for k in ("errors", "blocked", "denied")), r
    return r


def inline_launcher_diagnostics(reason):
    """Keep diagnostics in the report when the launcher log is temporary."""
    match = re.search(r"，见 sandbox/(new-[a-f0-9]{12}-launcher\.log)$", reason)
    if not match:
        return reason
    path = SANDBOX / match[1]
    tail = ""
    try:
        info = sandbox_entry(path)
        if info is not None and stat.S_ISREG(info.st_mode):
            with path.open("rb") as log:
                log.seek(max(0, info.st_size - 4096))
                tail = log.read(4096).decode("utf-8", errors="replace").strip()
    except (OSError, RuntimeError):
        pass
    return reason[:match.start()] + ("。启动日志末尾：" + tail if tail else "。未取得启动日志。")


class Results:
    def __init__(self, variant, game, selected):
        self.variant, self.game, self.selected = variant, game, selected
        self.rows = {}

    def add(self, case, callback, *sources):
        if self.selected and case not in self.selected:
            return
        try:
            details = callback()
            status = "通过"
        except (AssertionError, KeyError, ValueError, StopIteration, FileNotFoundError, TypeError) as exc:
            status, details = "失败", str(exc) or "断言不成立"
        self.rows[case] = {"状态": status, "结果": details, "会话": [x.name for x in sources]}

    def blocked(self, cases, reason):
        reason = inline_launcher_diagnostics(reason)
        for case in cases:
            if not self.selected or case in self.selected:
                self.rows[case] = {"状态": "阻塞", "结果": reason}

    def not_run(self, cases, reason):
        for case in cases:
            if self.should(case):
                self.rows[case] = {"状态": "未执行", "结果": reason, "会话": []}

    def should(self, *cases):
        return not self.selected or any(c in self.selected for c in cases)


def require(condition, detail):
    assert condition, detail
    return detail


def shop_evidence(r,dest):
    observed=probes(dest)
    def shop(key):
        return [v["id"] for v in goods(observed[key],view=None)]
    def search_reset():
        queried = goods(observed["query"],None)
        cleared = goods(observed["clear"],None)
        assert queried and all("单身" in x["name"] for x in queried), queried
        assert len(cleared) > len(queried) and any("单身" not in x["name"] for x in cleared), cleared
        return {"查询匹配数":len(queried),"无关键词首屏商品数":len(cleared)}
    r.add("SEARCH-RESET", search_reset, dest)
    r.add("SEARCH-BLANK", lambda: require(shop("clear") == shop("space") and len(shop("space")) > 1,
                                          "无匹配后搜索纯空格恢复此前无关键词的首屏"), dest)
    r.add("SEARCH-EMPTY", lambda: require(shop("nomatch") == [], "不匹配的字面词显示 0 个商品"), dest)
    r.add("MALL-PAGE", lambda: require(shop("items") and shop("next") and shop("items") != shop("next"),
                                       "道具页下一页的商品发生变化"), dest)


def gift_page_evidence(r,dest):
    want=load(HERE/"fixtures"/"礼包53.json")
    r.add("GIFT-PAGES",lambda:require(
        [[x["id"] for x in goods(probes(dest)[t])] for t in ("first","second","back")] ==
        [want[:3],want[3:6],want[:3]],"活动打开礼包店并前后翻页"),dest)


def mall_save_tasks(r):
    ids = ("BOOT", "SAVE", "TASK", "SEARCH-RESET", "SEARCH-BLANK", "SEARCH-EMPTY",
           "MALL-PAGE", "MALL-OPEN-TIME", "MALL-TAB-TIME", "BAG-PAGES", "BAG-WIDTH")
    if not r.should(*ids):
        return
    steps = BASE + [
        [10300,"writes","save_before"], obs(10500,"save_button","btn_town_save"),
        click(10800,"btn_town_save"), [11600,"writes","save_after"],
        click(12000,"btn_rw"), [13600,"taskframes","task0"], [13900,"taskframes","task1"],
        [14300,"taskframes","task2"], nth(14800,"modules.task::TaskModule","btn_close"),
        click(16400,"btn_sc"), [18700,"probe","open"],
        [19300,"text","seekPanel","单身"], click(19700,"btn_seek"), [20500,"probe","query"],
        [21000,"text","seekPanel",""], click(21400,"btn_seek"), [22300,"probe","clear"],
        [22700,"text","seekPanel","无匹配测试词回归099"], click(23100,"btn_seek"),
        [23800,"probe","nomatch"], [24200,"text","seekPanel","   "], click(24600,"btn_seek"),
        [25500,"probe","space"], click(26200,"btn_dj"), [28000,"probe","items"],
        click(28400,"btn_next"), [29400,"probe","next"], nth(30100,MALL,"btn_close"),
        click(31000,"btn_bb"), [32700,"bagpage","first"], [32800,"bag-probe"], [32900,"shot"]]
    steps += [nth(33400+i*230,BAG,"btn_next") for i in range(19)]
    steps += [[38200,"bagpage","end"],[38300,"shot"],nth(38800,BAG,"btn_prev"),
              [39500,"bagpage","back"], [40100,"exit"]]
    dest = native(r.game, profile(), steps, measure_start=True)
    r.add("BOOT", lambda: start_check(dest), dest)
    r.add("SAVE", lambda: require(get_obs(dest,"save_button") and
        get_obs(dest,"save_after") == get_obs(dest,"save_before")+1,
        "关卡选择的保存按钮可见，点击新增一次写档"), dest)
    r.add("TASK", lambda: require([get_obs(dest,f"task{i}") for i in range(3)] == [[1,1,1]]*3,
        "三个任务筛选图标在 700 ms 内固定常态帧"), dest)
    shop_evidence(r,dest)
    r.add("MALL-OPEN-TIME", lambda: frame_check(dest, "btn_sc", 250, 16400), dest)
    r.add("MALL-TAB-TIME", lambda: frame_check(dest, "btn_dj", 220, 26200), dest)
    r.add("BAG-PAGES", lambda: require(dict(re.findall(r"\bbagpage (\w+) (\d+)",log(dest))) ==
        {"first":"1","end":"20","back":"19"}, "默认背包页 1→20→19"), dest)
    r.add("BAG-WIDTH", lambda: bag_width(dest), dest)


def bag_width(dest):
    result=[]
    for stamp in ("32900","38300"):
        text=(dest / (stamp+".txt")).read_text(encoding="utf-8")
        match=re.search(r"^\s*org\.moon\.sun::McNextPrevNumBar \S+ (\d+),(-?\d+),(\d+),\d+",text,re.M)
        assert match, "截图对象树没有翻页条"
        x, _, width=map(int,match.groups())
        assert 0 < width <= 240 and x+width <= 940, (x,width)
        result.append(width)
    return {"第1及第20页宽度像素":result}


def start_check(dest):
    result_ok(dest)
    sample=load(dest/"startup.json")
    assert "error" not in sample and sample["menu"], sample
    assert sample["hung"] == 0, sample
    return sample


def frame_check(dest, button, bound, at):
    entries=[int(x) for x in re.findall(rf"\[(\d+)\] click {button} ",log(dest))]
    assert entries, button
    values=[delta for ts,delta in load(dest/"frames.json") if entries[-1] <= ts <= entries[-1]+1500]
    assert len(values) >= 15, f"有效帧不足 {len(values)}"
    slow=max(values)
    assert slow <= bound, f"{button} 最长 {slow} ms，门槛 {bound} ms"
    return {"最长应用帧间隔毫秒":slow,"门槛毫秒":bound,"样本数":len(values)}


RECHARGE_CASES = ("ACTIVITY","GIFT-ORDER","GIFT-PAGES","GIFT-PURCHASE","GIFT-FUNDS","GIFT-COUPONS",
    "WING","BODY","RECHARGE-OPEN","RECHARGE-FULL","RECHARGE-COPY",
    "RECHARGE-CLAIM","RECHARGE-RELOAD","RECHARGE-OTHER")


def gift_recharge(r):
    ids = RECHARGE_CASES
    if not r.should(*ids):
        return
    tier_ids = (196400012,196400063,150200003)
    tracked = [GIFT,HIGH_RECHARGE,COUPON_GIFT,*tier_ids]
    name = profile()
    steps = BASE + [state(10800,"map0",tracked),click(11400,"btn_cb"),obs(12800,"wing",WING),
        nth(13400,WING,"btn_close"),state(14500,"map1",tracked),obs(14600,"wing_after",WING),
        click(15100,"btn_lt"),obs(16800,"body",BODY),nth(17400,BODY,"btn_close"),
        state(18600,"map2",tracked),obs(18700,"body_after",BODY),click(19400,"btn_hd"),
        [21200,"activities"],[21900,"card",258,250],[24000,"giftlist"],[24400,"probe","first"],
        [24900,"limit",10211],nth(25200,GIFT_VIEW,"btn_next"),[25700,"probe","second"],
        nth(26000,GIFT_VIEW,"btn_prev"),[26400,"probe","back"],state(26700,"before",tracked),
        nth(27000,GIFT_VIEW,"btn_gm"),nth(27700,WARN,"sure"),state(28600,"buy1",tracked),
        nth(28900,GIFT_VIEW,"btn_gm"),nth(29600,WARN,"sure"),state(30300,"buy2",tracked),
        nth(30500,GIFT_VIEW,"btn_gm"),state(31100,"insufficient",tracked),
        nth(31400,GIFT_VIEW,"btn_gm",1),nth(32100,WARN,"sure"),state(32800,"buy3",tracked),
        nth(33400,GIFT_VIEW,"btn_close"),click(34300,"btn_czhk"),obs(36600,"recharge",TOTAL),
        [36800,"textsof","recharge_copy",TOTAL],state(37100,"recharge",tracked),
        nth(37400,TOTAL,"btn_ljcz"),[38000,"textsof","charge_tip","::AutoWarnBar"],
        [38100,"shot"],nth(38800,TOTAL,"btn_lq",5),[39400,"textsof","claim_copy",RECHARGE],
        nth(40100,RECHARGE,"btn_lq_one",3),state(40700,"claim1",tracked),
        nth(41300,RECHARGE,"btn_lq_one",3),state(42100,"claim2",tracked)]
    if r.should("RECHARGE-OTHER"):
        steps += [nth(42700,RECHARGE,"btn_lq_one",0),state(43400,"claim_other",tracked)]
    steps += [[44000,"exit"]]
    dest=native(r.game,name,steps)
    r.add("ACTIVITY",lambda:require([v["id"] for v in load(dest/"activities.json")]==[18,478],
                                     "活动栏只有超值礼包和羊驼跑酷"),dest)
    want=load(HERE/"fixtures"/"礼包53.json")
    r.add("GIFT-ORDER",lambda:require([v["id"] for v in load(dest/"gifts.json")["kept"]]==want,
                                      f"可见 {len(want)} 条，编号和顺序逐条匹配"),dest)
    gift_page_evidence(r,dest)
    at=lambda label:get_state(dest,label)
    r.add("GIFT-PURCHASE",lambda:require(increment(at("before"),at("buy1"),GIFT)==(1,1) and
        increment(at("buy1"),at("buy2"),GIFT)==(1,1) and at("before")["spirit"]==44000 and
        at("buy1")["spirit"]==22000 and at("buy2")["spirit"]==0,
        "测试中标记下架和已达限购，仍可连续购买两份且扣灵魂"),dest)
    r.add("GIFT-FUNDS",lambda:require(increment(at("buy2"),at("insufficient"),GIFT)==(0,0) and
        at("insufficient")["spirit"]==0,"灵魂不足未发第三份"),dest)
    r.add("GIFT-COUPONS",lambda:require(increment(at("insufficient"),at("buy3"),COUPON_GIFT)==(1,1)
        and at("insufficient")["gem"]-at("buy3")["gem"]==855,"点券购买即刻入包，扣 855 点券"),dest)
    for case,label,before,after in [("WING","wing","map0","map1"),("BODY","body","map1","map2")]:
        r.add(case,lambda label=label,before=before,after=after:require(
            get_obs(dest,label) and not get_obs(dest,label+"_after") and at(before)["town"]
            and at(before)["town"]==at(after)["town"],"面板成功关闭，原关卡选择地图实例保留"),dest)
    r.add("RECHARGE-OPEN",lambda:require(get_obs(dest,"recharge") and result_ok(dest)["errors"]==0,
                                         "实际打开六档面板，无 1063"),dest)
    r.add("RECHARGE-FULL",lambda:require(at("recharge")["progress"]==100,"最高档进度条第 100 帧"),dest)
    r.add("RECHARGE-COPY",lambda:require(
        "奖励直接进入背包，可重复领取" in get_obs(dest,"recharge_copy") and
        "单机版无需充值。下方礼包可重复领取，奖励即时进入背包。" in
        (dest/"38100.txt").read_text(encoding="utf-8") and
        "每个存档只能" not in get_obs(dest,"claim_copy") and
        "奖励" in get_obs(dest,"claim_copy"), "进度页、充值提示和领取面板文案与实际规则一致"),dest)
    r.add("RECHARGE-CLAIM",lambda:require(increment(at("recharge"),at("claim1"),HIGH_RECHARGE)==(300,300)
        and increment(at("claim1"),at("claim2"),HIGH_RECHARGE)==(300,300),
        "最高档一项礼物即时入包，同项连续两次分别增加 300"),dest)
    r.add("RECHARGE-OTHER",lambda:require(
        all(increment(at("recharge"),at("claim2"),n)==(0,0) for n in tier_ids) and
        increment(at("claim2"),at("claim_other"),tier_ids[0])==(1,1) and
        all(increment(at("claim2"),at("claim_other"),n)==(0,0) for n in (*tier_ids[1:],HIGH_RECHARGE)),
        "同档连续领两种不同礼包，两次只发选中的礼包"),dest)
    if r.should("RECHARGE-RELOAD"):
        last = at("claim_other") if r.should("RECHARGE-OTHER") else at("claim2")
        again=native(r.game,name,BASE+[state(11400,"reload",tracked),[12300,"exit"]])
        r.add("RECHARGE-RELOAD",lambda:require(
            all(count(last,n)==count(get_state(again,"reload"),n) for n in tracked) and
            last["gem"]==get_state(again,"reload")["gem"] and
            last["spirit"]==get_state(again,"reload")["spirit"],
            "重启后礼包奖励及购买余额保持一致"),dest,again)


VIP_CASES = ("VIP-TOPUP","VIP-CLAIM","VIP-NO-DAILY","VIP-RELOAD","VIP-SLOTS")


def vip(r):
    ids = VIP_CASES
    if not r.should(*ids):
        return
    def slots(seed):
        if r.should("VIP-SLOTS"):
            seed[1]=deepcopy(seed[0])
            seed[1]["data"]["_id"]="regression-slot-2"
    name=profile(slots)
    steps=BASE+[click(11200,"btn_vip"),state(13300,"before",VIP_IDS),nth(13700,VIP,"btn_cz"),
        state(14300,"top1",VIP_IDS),nth(15000,VIP,"btn_cz"),state(15600,"top2",VIP_IDS),
        [16000,"textsof","vip",VIP], [16300,"shot"],nth(16900,VIP_CONTENT,"btn_get"),
        state(17700,"gift1",VIP_IDS),nth(18300,VIP_CONTENT,"btn_get"),
        state(19100,"gift2",VIP_IDS),[20000,"exit"]]
    dest=native(r.game,name,steps)
    v=lambda t:get_state(dest,t)
    r.add("VIP-TOPUP",lambda:require(v("top1")["gem"]-v("before")["gem"]==100000 and
        v("top2")["gem"]-v("top1")["gem"]==100000 and result_ok(dest)["errors"]==0,
        "VIP 实际充值按钮连点两次，各增加 100,000 点券，无运行错误"),dest)
    r.add("VIP-CLAIM",lambda:require(all(increment(v("top2"),v("gift1"),n)==(1,1) and
        increment(v("gift1"),v("gift2"),n)==(1,1) for n in VIP_IDS),
        "VIP8 五件奖励可重复领，每样各增加 2"),dest)
    r.add("VIP-NO-DAILY",lambda:require(
        "每日礼包" not in get_obs(dest,"vip") and
        not re.search(r"btn_(?:day|daily)\b",(dest/"16300.txt").read_text(encoding="utf-8")),
        "VIP 主面板没有每日礼包入口"),dest)
    if r.should("VIP-RELOAD"):
        again=native(r.game,name,BASE+[state(11400,"reload",VIP_IDS),[12200,"exit"]])
        r.add("VIP-RELOAD",lambda:require(result_ok(again) and
            all(count(v("gift2"),n)==count(get_state(again,"reload"),n) for n in VIP_IDS)
            and v("gift2")["gem"]==get_state(again,"reload")["gem"],"重启后点券和 VIP8 奖励一致"),dest,again)
    if r.should("VIP-SLOTS"):
        other=native(r.game,name,[BASE[0],[7500,"inside","start_save_btn","save_2"]]+steps[len(BASE):])
        compare=native(r.game,name,BASE+[state(11400,"reload",VIP_IDS),[12200,"exit"]])
        def test_slots():
            assert all(result_ok(x) for x in (dest,other,compare))
            first_before, second_before = v("before"), get_state(other,"before")
            second_after=get_state(other,"gift2")
            assert all(count(first_before,n)==count(second_before,n) and
                       increment(second_before,second_after,n)==(2,2) and
                       count(v("gift2"),n)==count(get_state(compare,"reload"),n)
                       for n in VIP_IDS)
            return "同账号第二槽连领两次各加 2，第一槽自己的奖励数量保持"
        r.add("VIP-SLOTS",test_slots,dest,other,compare)


ITEM_CASES = ("ITEM-SINGLE","ITEM-BATCH-XP","ITEM-BATCH-SPIRIT","ITEM-BATCH-GIFT","ITEM-RELOAD")


def items(r):
    ids = ITEM_CASES
    if not r.should(*ids):
        return
    tracked=[XP,SPIRIT,BOX,REWARD]
    def seed(f):
        for item in f[0]["data"]["itemsBag"]["items"]:
            if item["id"] in tracked[:3]:
                item["count"]=4
        # Put the three test stacks on the same initial bag page.
        f[0]["data"]["itemsBag"]["items"]=[i for i in f[0]["data"]["itemsBag"]["items"] if i["id"] in tracked]
    name=profile(seed)
    batch="modules.batch::BatchModule"
    steps=BASE+[click(11400,"btn_bb"),[12700,"bag-tab","btn_dj"],state(13600,"before",tracked),
                [14000,"consume",XP], [14500,"consume",SPIRIT], [15000,"consume",BOX],
                state(15500,"single",tracked)]
    for i,(label,n) in enumerate(zip(("xp","spirit","gift"),tracked)):
        t=16400+i*4300
        steps += [[t,"bag-menu",n,True],nth(t+1050,batch,"btnMax"),nth(t+1450,batch,"btnStart"),
                  state(t+2750,label,tracked),[t+3000,"batch-text",label],
                  nth(t+3300,"::ShowView","btn_close")]
    steps += [[29900,"exit"]]
    dest=native(r.game,name,steps)
    at=lambda label:get_state(dest,label)
    r.add("ITEM-SINGLE",lambda:require(all(increment(at("before"),at("single"),n)==(-1,-1)
        for n in tracked[:3]) and increment(at("before"),at("single"),REWARD)==(10,10) and
        at("single")["diskSpirit"]>at("before")["diskSpirit"] and
        (at("single")["level"],at("single")["diskExp"])>(at("before")["level"],at("before")["diskExp"]),
        "经验、灵魂和礼包各单用一次，均扣一份并发放效果"),dest)
    def batch_ok(before, label, n):
        s,t=at(before),at(label)
        assert load(dest/f"menu-{n}.json")["available"],"没有批量入口"
        assert count(t,n)==(0,0) and increment(s,t,n)==(-3,-3),count(t,n)
        result=(dest/f"batch-{label}.txt").read_text(encoding="utf-8")
        assert result.count("使用成功")==3 and "剩余次数：0" in result,result
        if n==XP:
            assert (t["level"],t["diskExp"])>(s["level"],s["diskExp"]),"经验没有增长"
        if n==SPIRIT:
            assert t["diskSpirit"]>s["diskSpirit"],"灵魂没有增长"
        if n==BOX:
            assert increment(s,t,REWARD)==(30,30),"礼包奖品数量有误"
        return "点击实际道具菜单，最大数量三份均扣除、效果到账"
    for case,before,label,n in zip(ids[1:4],("single","xp","spirit"),("xp","spirit","gift"),tracked):
        r.add(case,lambda before=before,label=label,n=n:batch_ok(before,label,n),dest)
    if r.should("ITEM-RELOAD"):
        again=native(r.game,name,BASE+[state(11400,"reload",tracked),[12200,"exit"]])
        r.add("ITEM-RELOAD",lambda:require(result_ok(dest) and result_ok(again) and all(
            get_state(again,"reload")[k]==at("gift")[k] for k in ("counts","diskSpirit","diskExp","level")),
            "重启后道具数、奖励、灵魂和经验一致"),dest,again)


def fallbacks(r):
    ids=("GIFT-58","GIFT-DUPLICATES","GIFT-UNKNOWN")
    if not r.should(*ids):
        return
    ordinary=APP/"config/OfflineGiftBagFilter.json"
    prioritized=APP/"config/OfflineGiftBagExplorer.json"
    ordinary_raw=ordinary.read_bytes()
    pr_raw=prioritized.read_bytes()
    # Modify only sandbox configuration and restore it even if ADL fails.
    prioritized.unlink()
    try:
        enter=BASE+[click(11400,"btn_hd"), [14000,"card",258,250]]
        fallback=native(r.game,profile(),enter+[[16500,"giftlist"],[17400,"exit"]])
        expected=[]
        with (PROJECT/"analysis/超值礼包商店商品保留清单.csv").open(encoding="utf-8-sig",newline="") as f:
            expected=[int(row["商品编号"]) for row in csv.DictReader(f)]
        r.add("GIFT-58",lambda:require(
            [x["id"] for x in load(fallback/"gifts.json")["kept"]]==expected and len(expected)==58,
            "去掉优先清单的隔离配置可回退到原 58 条"),fallback)
        cfg=json.loads(ordinary_raw.decode("utf-8-sig"))
        cfg.pop("visibleGoodsIds",None)
        cfg["hideUnknownRewards"]=False
        dump(ordinary,cfg)
        off=native(r.game,profile(),BASE+[[10900,"fixture"]]+enter[len(BASE):]+[[16500,"giftlist"],[17400,"exit"]])
        cfg["hideUnknownRewards"]=True
        dump(ordinary,cfg)
        on=native(r.game,profile(),BASE+[[10900,"fixture"]]+enter[len(BASE):]+[[16500,"giftlist"],[17400,"exit"]])
        def dedup():
            d=load(off/"gifts.json")
            expected=(2811,1824) if r.game!=LEGACY_GAME else (2495,1604)
            assert (len(d["raw"]),len(d["kept"]))==expected,(len(d["raw"]),len(d["kept"]))
            return {"原条数":len(d["raw"]),"去商城重复后":len(d["kept"])}
        def unknown():
            first,last=[load(v/"gifts.json") for v in (off,on)]
            expected=[row for row in first["kept"] if row["itemId"]!=199000012]
            assert first["raw"]==last["raw"] and len(first["kept"])-len(expected)==12
            assert last["kept"]==expected,(len(first["kept"]),len(last["kept"]),len(expected))
            return "只隐藏测试中人为新增未知奖励分支的 12 条"
        r.add("GIFT-DUPLICATES", dedup, off)
        r.add("GIFT-UNKNOWN", unknown, off,on)
    finally:
        ordinary.write_bytes(ordinary_raw)
        prioritized.write_bytes(pr_raw)


def copy_build(launcher, variant):
    game=launcher.selected_build(SANDBOX,variant)
    source=LIVE/game
    digest=sha(source)
    if not digest.startswith(game[5:-4]):
        raise RuntimeError(f"构建名称与 SHA-256 不符 {source.name}")
    shutil.copy2(source,APP/game)
    return game,digest


def protected_paths():
    paths = [PROJECT/"Start-Game.exe", PROJECT/"Start-Game.cs", PROJECT/"Start-Game.ps1",
             LIVE/"test-data/play.json", PROJECT/"test-data/play.json",
             LIVE/"存档编辑.json", LIVE/"gameData/造梦西游4.json",
             Path("E:/GameDownload/(我是游戏下载我)造梦西游4单机版v57.3/gameData/造梦西游4.json")]
    paths.extend(LIVE.glob("game-*.swf"))
    paths.extend(p for p in (LIVE/"config").rglob("*") if p.is_file())
    return {str(p):sha(p) if p.is_file() else None for p in paths}


@contextmanager
def run_lock():
    sandbox_entry(SANDBOX)
    if SANDBOX.resolve() != HERE / "sandbox":
        raise RuntimeError("隔离目录指向外部")
    SANDBOX.mkdir(exist_ok=True)
    path = SANDBOX/"regression.lock"
    info = sandbox_entry(path)
    if info is not None and not stat.S_ISREG(info.st_mode):
        raise RuntimeError("隔离锁路径不是常规文件")
    with path.open("a+b") as lock:
        lock.seek(0)
        try:
            msvcrt.locking(lock.fileno(),msvcrt.LK_NBLCK,1)
        except OSError as exc:
            raise RuntimeError("此隔离目录已有回归运行") from exc
        yield


def run_isolated_group(variant, game, cases, check):
    """One result buffer per worker. Keep every same-profile restart in this call."""
    part = Results(variant, game, cases)
    try:
        check(part)
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as exc:
        # The caller handles these as infrastructure errors. Preserve unrelated rows.
        pending = cases.difference(part.rows)
        if not pending:
            raise
        part.blocked(sorted(pending), f"{check.__name__} [{', '.join(sorted(cases))}] {exc}")
    if set(part.rows) != cases:
        raise AssertionError(f"{check.__name__} 分组结果与选择不一致 {cases ^ set(part.rows)}")
    return part.rows


def discard_air_marker(root):
    """Remove only the empty AIR 30 marker created by this unique test app ID."""
    version_dir = root / "#airversion"
    version = version_dir / "30.0.0.107"
    for path, is_directory in ((root, True), (version_dir, True), (version, False)):
        try:
            info = path.lstat()
        except FileNotFoundError:
            break
        if (info.st_file_attributes & stat.FILE_ATTRIBUTE_REPARSE_POINT or
                (not stat.S_ISDIR(info.st_mode) if is_directory else
                 not stat.S_ISREG(info.st_mode) or info.st_size != 0 or info.st_nlink != 1)):
            raise RuntimeError(f"AIR 元数据路径异常，留待检查 {path}")
    else:
        version.unlink()
    # rmdir refuses to remove unexpected runtime data or overwrite any other app.
    for path in (version_dir, root):
        try:
            path.rmdir()
        except FileNotFoundError:
            pass


def run_parallel_group(variant, game, cases, check):
    """AIR forwards a repeated application ID to its primary instance."""
    suffix = uuid.uuid4().hex
    app_id = "local.codex.ZaomengRegression.parallel." + suffix
    appdata = Path(os.environ["APPDATA"]).resolve(strict=True)
    marker = appdata / app_id
    if os.path.lexists(marker):
        raise RuntimeError(f"临时 AIR 应用 ID 路径已存在 {marker}")
    descriptor = f"test-data/Regression-{suffix}.xml"
    reference = (APP / DESCRIPTOR).read_bytes()
    anchor = b"<id>local.codex.ZaomengRegression</id>"
    if reference.count(anchor) != 1:
        raise RuntimeError("无法生成并发 AIR 应用描述")
    with (APP / descriptor).open("xb") as f:
        f.write(reference.replace(anchor, f"<id>{app_id}</id>".encode("ascii")))
    token = GROUP_DESCRIPTOR.set(descriptor)
    try:
        return run_isolated_group(variant, game, cases, check)
    finally:
        GROUP_DESCRIPTOR.reset(token)
        discard_air_marker(marker)


def run_independent(result, jobs, play_behaviors, extra_behaviors):
    # Longest chains first. Only synthetic inputs, unmodified config, unique profiles.
    groups = (
        (VIP_CASES, vip),
        (RECHARGE_CASES, gift_recharge),
        (ITEM_CASES, items),
        (("KEY-C", "KEY-V", "KEY-B", "KEY-N"), play_behaviors),
        (("BAG-VIP",), extra_behaviors),
        (("ITEM-BATCH-SPECIAL",), extra_behaviors),
        (("ALPACA",), extra_behaviors),
        (("REFINE-PAGE",), extra_behaviors),
        (("REFINE-ICONS",), extra_behaviors),
        (("WORLD-XUMI", "NEW-NEZHA", "GIFT-NINE", "R3-WEAR", "R3-SOUND", "R3-PET", "R3-EGGS", "R3-SHOP", "R3-TOWN"), extra_behaviors),
    )
    with ThreadPoolExecutor(max_workers=jobs, thread_name_prefix="air-check") as pool:
        futures = []
        for ids, check in groups:
            cases = {c for c in ids if result.should(c)}
            if cases:
                futures.append(pool.submit(run_parallel_group, result.variant, result.game, cases, check))
        # Join in submission order. Never write a shared Results from multiple workers.
        for future in futures:
            rows = future.result()
            if result.rows.keys() & rows.keys():
                raise AssertionError("检查编号分组重复")
            result.rows.update(rows)


def execute(launcher, variant, selected, jobs=1):
    game,digest=copy_build(launcher,variant)
    result=Results(variant,game,selected)
    from play_checks import play_behaviors
    from extra_checks import extra_behaviors
    # Startup/frames, bag drags, and fallbacks temporarily writes the sandbox config.
    mall_save_tasks(result)
    if jobs == 1 or len(selected) == 1:
        for func in (gift_recharge, vip, items, play_behaviors, fallbacks, extra_behaviors):
            func(result)
    else:
        run_independent(result, jobs, play_behaviors, extra_behaviors)
        drag = {c for c in ("BAG-DRAG", "BAG-CROSS") if result.should(c)}
        if drag:
            result.rows.update(run_isolated_group(variant, game, drag, play_behaviors))
        fallbacks(result)
    if variant == "explore":
        from round_four import round_four
        round_four(result)
        from round_six import round_six
        round_six(result, launcher)
        from round_seven import exercise as round_seven_exercise
        from round_eight import exercise as round_eight_exercise
        from round_nine import exercise as round_nine_exercise

        def pet_mount_check():
            evidence = {}
            round_seven_exercise(evidence, "final", launcher=launcher, version="explore")
            return {"模式": "final", "构建": evidence["game"],
                    "会话": evidence["sessions"], "升级/技能/进化/装备": "完整脚本断言通过"}

        def round_eight_check():
            evidence = round_eight_exercise(launcher)
            return {"会话": evidence["sessions"],
                    "容量边界": evidence["capacity_and_failure"]["capacity"],
                    "四将军掉落运行时": list(evidence["water_drop_runtime"]),
                    "失败资源恢复": evidence["capacity_and_failure"]["decode_failure"]}

        def round_nine_check():
            evidence = round_nine_exercise(launcher)
            return {"会话": [Path(evidence["resource_cycles"]["session"]).name,
                             Path(evidence["malformed_swf"]["session"]).name,
                             Path(evidence["water_buff"]["session"]).name],
                    "含明王咒印的额外阶段": evidence["water_buff"]["stages"],
                    "易伤动画实例数": evidence["water_buff"]["effects"],
                    "首次水下资源完成毫秒": evidence["water_buff"]["water_completions_ms"][0],
                    "资源轮次": evidence["resource_cycles"]["rounds"],
                    "阶段数": evidence["resource_cycles"]["stages"],
                    "将军分布": evidence["resource_cycles"]["first_and_second_boss_counts"]}

        result.add("R7-PET-MOUNT", pet_mount_check)
        result.add("R8-CAPACITY-DROPS", round_eight_check)
        result.add("R9-REMATCH-RESOURCES", round_nine_check)
    return {"版本":game,"SHA256":digest,"检查":result.rows,"合计":dict(Counter(
        row["状态"] for row in result.rows.values()))}


LEGACY_GAME = "game-a8094f3a99e03941.swf"


def automatic_cases(rows, version):
    if version == "stable":
        rows=[x for x in rows if x["方式"] != "探索自动"]
    automated={x["编号"] for x in rows if x["方式"] in ("自动","探索自动")}
    return rows, automated


# Rules use repository-relative paths. A file may select several groups.
SMOKE = "BOOT SAVE TASK MALL-PAGE WORLD-XUMI ITEM-RELOAD R4-KEY".split()
SOURCE = "analysis/AS3Project/src/"
CONFIG = "造梦西游4/config/"
RULES = (
    (("Start-Game.*", "explorer-display/*.py", "explorer-display/*.json"), "BOOT R6-WINDOWS"),
    (("analysis/AS3Project/Build-Swf.ps1", SOURCE+"Preload.as", SOURCE+"Main.as",
      "造梦西游4/assets/游戏配置*.json"), "BOOT NEW-NEZHA SAVE WORLD-XUMI"),
    ((SOURCE+"LocalServerCopyHandler.as",), "TASK SAVE WORLD-XUMI R4-KEY"),
    ((SOURCE+"controllers/HandleTaskCmd.as", SOURCE+"models/vo/task/*.as",
      SOURCE+"modules/task/*.as", CONFIG+"*Task*.xml"), "TASK SAVE"),
    ((SOURCE+"viewers/component/MovieClipButton.as", SOURCE+"viewers/container/Town*.as",
      SOURCE+"models/*/Level*.as", CONFIG+"Dungeon.xml", "造梦西游4/assets/ui/town*.swf",
      "造梦西游4/assets/关卡配置.json"), "WORLD-XUMI R3-TOWN"),
    ((SOURCE+"*/StillFrames.as", SOURCE+"*/BattleMap*.as", SOURCE+"*/Bundle*.as"),
     "WORLD-XUMI R8-CAPACITY-DROPS R9-REMATCH-RESOURCES"),
    ((SOURCE+"modules/mall/*.as", CONFIG+"Mall.xml"),
     "SEARCH-RESET SEARCH-BLANK SEARCH-EMPTY MALL-PAGE MALL-OPEN-TIME MALL-TAB-TIME"),
    ((SOURCE+"modules/shop/*.as", SOURCE+"controllers/OfflineShop.as", CONFIG+"Shop*.xml"),
     "R3-SHOP R4-SHOP R4-BOX"),
    ((SOURCE+"modules/giftBag/*.as", CONFIG+"PropGift.xml"),
     "GIFT-PAGES GIFT-ORDER GIFT-PURCHASE GIFT-FUNDS GIFT-COUPONS GIFT-NINE"),
    ((SOURCE+"modules/vip*.as", CONFIG+"VIP*.xml"), "VIP-TOPUP VIP-CLAIM VIP-SLOTS VIP-RELOAD"),
    ((SOURCE+"modules/recharge*.as", SOURCE+"controllers/OfflineRechargeRewards.as"),
     "RECHARGE-OPEN RECHARGE-CLAIM RECHARGE-RELOAD RECHARGE-OTHER"),
    ((SOURCE+"modules/activity*.as", CONFIG+"Activity*.xml"), "ACTIVITY ALPACA R3-TOWN"),
    ((SOURCE+"modules/warehouse/*.as", SOURCE+"controllers/OfflineWarehouse.as"),
     "BAG-PAGES R6-STORE R6-FULL"),
    ((SOURCE+"*Bag*.as", CONFIG+"Prop.xml", CONFIG+"Equipment.xml"),
     "BAG-PAGES BAG-DRAG BAG-CROSS ITEM-SINGLE ITEM-RELOAD R8-CAPACITY-DROPS"),
    ((SOURCE+"modules/refine/*.as",), "REFINE-PAGE REFINE-ICONS"),
    ((SOURCE+"modules/wing/*.as", SOURCE+"controllers/OfflineFeathers.as", CONFIG+"Wing*.xml"),
     "WING R4-RESOLVE R4-WASH R6-WING R6-GRANT"),
    ((SOURCE+"modules/pet*.as", SOURCE+"modules/horse*.as", SOURCE+"LocalServerAnimalHandler.as",
      SOURCE+"controllers/OfflinePetTraining.as", CONFIG+"Pet*.xml", CONFIG+"Horse*.xml"),
     "KEY-B KEY-N R3-PET R4-FEED R4-SKILL R7-PET-MOUNT"),
    ((SOURCE+"modules/skill/*.as", CONFIG+"Skill*.xml"), "KEY-V R4-KEY"),
)


def changed_paths(revision):
    def git(*args):
        return subprocess.check_output(["git", *args], cwd=PROJECT).decode("utf-8")
    if revision:
        commit = git("rev-parse", "--verify", "--end-of-options", revision+"^{commit}").strip()
        parents = git("rev-list", "--parents", "-n", "1", commit).split()
        files = git("diff-tree", "--root", "--no-commit-id", "-r", "--name-only", "-z",
                    "--no-renames", *([parents[1]] if len(parents) > 1 else []), commit, "--")
    else:
        files = git("diff", "--name-only", "-z", "--no-renames", "HEAD", "--")
        files += git("ls-files", "--others", "--exclude-standard", "-z")
    return sorted(set(files.split("\0")) - {""})


def mapped_cases(paths, automated):
    selected = set()
    for path in paths:
        ids = {case for patterns, cases in RULES
               if any(fnmatchcase(path, pattern) for pattern in patterns)
               for case in cases.split()}
        if not ids:
            print(f"{path} 无法归类，需执行方判断或跑冒烟/全量")
        elif not ids & automated:
            print(f"{path} 当前版本没有对应的自动项")
        selected.update(ids & automated)
    return selected


def summary(version, variant, out, changed):
    counts = variant["合计"]
    cases = ",".join(sorted(variant["检查"]))
    print(f"{version} case={cases} 通过={counts.get('通过',0)} 失败={counts.get('失败',0)} "
          f"跳过={counts.get('未执行',0)} 阻塞={counts.get('阻塞',0)} "
          f"保护变化={len(changed)} 报告={out}", flush=True)


def run():
    parser=argparse.ArgumentParser(description="在隔离档回归所选版本，默认探索版")
    parser.add_argument("--version",choices=("stable","explore"),default="explore")
    parser.add_argument("--jobs", type=int, choices=range(1, 5),
                        default=min(4, max(1, (os.cpu_count() or 1) // 3)),
                        help="独立功能组的并发上限，每 3 个逻辑处理器一组，最多 4 组。1 为原串行顺序")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--smoke", action="store_true", help="只运行当前版本的核心冒烟集")
    mode.add_argument("--changed", nargs="?", const="", metavar="REV",
                      help="按工作区相对 HEAD 的改动，或指定单次提交，选取自动项")
    mode.add_argument("--case",action="append",default=[],help="只运行指定编号，可以多次使用")
    parser.add_argument("--manual",choices=("native",),help="仅打开有声音的隔离档，供人工操作")
    parser.add_argument("--list",action="store_true",help="只列映射和可运行编号")
    args=parser.parse_args()
    with CASE_FILE.open(encoding="utf-8-sig",newline="") as f:
        rows=list(csv.DictReader(f))
    rows, automated = automatic_cases(rows, args.version)
    if args.smoke or args.changed is not None:
        if args.manual:
            parser.error("--manual 不接受子集筛选")
        try:
            selected = (set(SMOKE) & automated if args.smoke else
                        mapped_cases(changed_paths(args.changed), automated))
        except (OSError, subprocess.CalledProcessError, UnicodeError) as exc:
            parser.error(f"读取 Git 改动失败 {exc}")
        if not selected:
            print("没有匹配的自动项，未启动回归。可指定 --case 或 --smoke。")
            return 2
        args.case = [x["编号"] for x in rows if x["编号"] in selected]
        print("所选 case=" + ",".join(args.case), flush=True)
    if set(args.case)-automated:
        parser.error("指定了未知编号或非自动项目")
    if args.list:
        for x in rows:
            if not args.case or x["编号"] in args.case:
                print(x["编号"],x["方式"],x["问题"])
        return 0
    if args.manual and args.case:
        parser.error("--manual 不接受 --case")
    with run_lock():
        scratch_inventory()
        if sys.stdout is None or sys.stderr is None:
            # pythonw has no console. Retain any controller/cleanup traceback.
            console = new_report_path().with_suffix(".controller.log")
            console.parent.mkdir(exist_ok=True)
            sys.stdout = sys.stderr = console.open("x", encoding="utf-8", buffering=1)
        try:
            if args.manual:
                from background_desktop import foreground_desktop_ready
                if not foreground_desktop_ready():
                    print("人工检查需要已解锁的前台桌面", file=sys.stderr)
                    return 2
                return perform(args, rows, automated, (args.version,))
            return background_run(args, rows, automated)
        finally:
            removed, size = cleanup_sandbox()
            print(f"已清理 {removed} 个临时文件（{size:,} 字节），会话与报告已保留", flush=True)


def new_report_path():
    return SANDBOX/"reports"/(time.strftime("%Y%m%d-%H%M%S")+"-"+uuid.uuid4().hex[:12]+".json")


def report_header(args, rows):
    return {"启动规则": args.version, "检查筛选": args.case, "版本结果": {},
            "非自动": dict(Counter(x["方式"] for x in rows if x["方式"] not in ("自动","探索自动")))}


def check_protection(report, protected):
    after = protected_paths()
    keys = protected.keys() | after.keys()
    changed = sorted(key for key in keys if protected.get(key) != after.get(key))
    report["保护检查"] = {"对比路径数": len(keys), "变化路径": changed}
    return changed


def record_unexecuted(args, rows, automated, reason, *, out=None, protected=None, blocked=False):
    out = out or new_report_path()
    report = report_header(args, rows)
    expected = set(args.case) or automated
    result = Results(args.version, None, expected)
    if blocked:
        result.blocked(sorted(expected), reason)
    else:
        result.not_run(sorted(expected), reason)
    report["版本结果"][args.version] = {
        "检查": result.rows, "合计": dict(Counter(v["状态"] for v in result.rows.values()))}
    changed = check_protection(report, protected if protected is not None else protected_paths())
    dump(out, report)
    summary(args.version, report["版本结果"][args.version], out, changed)
    return 1 if changed or blocked else 2


def background_run(args, rows, automated):
    from background_desktop import PREFIX, run_on_private_desktop

    protected = protected_paths()
    out = new_report_path()
    out.parent.mkdir(exist_ok=True)
    name = PREFIX + uuid.uuid4().hex
    cmd = [sys.executable, "-B", "-X", "utf8", str(HERE/"background_worker.py"),
           name, str(out), json.dumps(vars(args), ensure_ascii=False)]
    print("静默回归开始。会话及结果将写入", out, flush=True)
    try:
        code = run_on_private_desktop(name, cmd, HERE, deadline=2700)
    except (OSError, RuntimeError, TimeoutError) as exc:
        # No fallback to the user's desktop.
        code = 1
        error = str(exc)
        out.with_suffix(".controller.log").write_text(error + "\n", encoding="utf-8")
        print(error, file=sys.stderr)
    else:
        error = f"私有桌面工作进程退出 {code}，未生成可读报告"
    try:
        done = load(out)
        variant = done["版本结果"][args.version]
        if set(variant["检查"]) != (set(args.case) or automated):
            raise ValueError("工作进程没有写完检查结果")
    except (OSError, ValueError, KeyError, TypeError):
        return record_unexecuted(args, rows, automated, error + "。详情见同名 worker.log（如已创建）",
                                 out=out, protected=protected, blocked=True)
    changed = check_protection(done, protected)
    dump(out, done)
    summary(args.version, variant, out, changed)
    if changed or code not in (0, 2) or variant["合计"].get("失败") or variant["合计"].get("阻塞"):
        if code not in (0, 1, 2):
            print(error, file=sys.stderr)
        return 1
    return 2 if variant["合计"].get("未执行") else 0


def perform(args, rows, automated, versions, *, report_path=None):
    protected = protected_paths()
    if args.manual:
        launcher = prepare()
        copy_build(launcher,args.version)
        name=profile()
        print("回归隔离档",name,flush=True)
        launcher.run(args.manual,SANDBOX,DESCRIPTOR,name,[[0,"audible"]],args.version)
        return 0
    out = report_path or new_report_path()
    report = report_header(args, rows)
    expected = set(args.case) or automated
    try:
        for v in versions:
            print("开始回归",v,flush=True)
            try:
                launcher = prepare()
                done=execute(launcher,v,set(args.case),args.jobs)
            except (OSError,ValueError,RuntimeError,subprocess.SubprocessError) as exc:
                done={"检查":{c:{"状态":"阻塞","结果":str(exc)} for c in sorted(expected)},
                      "合计":{"阻塞":len(expected)}}
            report["版本结果"][v]=done
            assert set(done["检查"])==expected, "检查脚本与目录中的自动项不匹配"
            dump(out,report)
            print(v,done.get("版本","未能启动"),done["合计"],flush=True)
    finally:
        changed = check_protection(report, protected)
        dump(out,report)
    print(out,flush=True)
    counts = [v["合计"] for v in report["版本结果"].values()]
    if changed or any(c.get("失败") or c.get("阻塞") for c in counts):
        return 1
    return 2 if any(c.get("未执行") for c in counts) else 0


if __name__=="__main__":
    # The group modules import run. Share its descriptor context with the CLI.
    sys.modules["run"] = sys.modules[__name__]
    # Assertions are the checks. Running Python with -O would disable them.
    if not __debug__:
        raise SystemExit("请在未启用 Python -O 的情况下执行回归")
    raise SystemExit(run())
