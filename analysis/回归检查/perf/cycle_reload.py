"""Reopen copies of successful long runs only. Never accept a path to a save."""

import json
import re
import stat
import uuid

import run as r
from perf import compare, scenes
from perf.compare import require


def anonymous_slot(log):
    (name,) = re.findall(r"^\[\d+\] start (new-[0-9a-f]{12})\r?$", log, re.M)
    return name


def same_environment(source, current):
    require(source["mode"] in ("soak", "endurance") and len(source["runs"]) == 1, "仅复核单次长测")
    require(
        all(source[k] == current[k] for k in ("fixture", "sha256", "probeSource")),
        "构建、夹具或采样器不一致",
    )


def progress(data):
    role = data["p1"]
    require(role["charID"] == 2001, "匿名角色不符")
    return [role["level"], role["experience"], data["spirit"]]


def check_save(now, previous, sizes, rewards):
    require([len(previous), len(now)] == sizes, "末两次写入长度与记录不符")
    head = json.loads(now)[0]["data"]
    backup = json.loads(previous)[0]["data"]

    def stable(data):
        return {k: v for k, v in data.items() if k != "logoutTime"}

    require(stable(head) == stable(backup), "末档与备份不符")
    require(
        rewards and rewards[0][2:4] == [6, 407] and progress(head)[:2] == rewards[-1][2:4],
        "经验与实战不符",
    )
    return head


def verify_loaded(before, after, state):
    level, xp, spirit = progress(before)
    require(
        progress(after) == [level, xp, spirit]
        and [state["level"], state["diskExp"], state["diskSpirit"], state["spirit"]]
        == [level, xp, spirit, spirit],
        "重载的等级、经验或灵魂不符",
    )
    for k in ("copyHistory", "equipsBag", "itemsBag"):
        require(before[k] == after[k], "重载不符 " + k)
    for k in ("fightSkills", "equipments", "fashions", "atk", "phyDef", "magRes", "hpMax", "mpMax"):
        require(before["p1"][k] == after["p1"][k], "重载不符 " + k)


def source_file(path):
    info = r.sandbox_entry(path)
    require(
        info and stat.S_ISREG(info.st_mode) and info.st_nlink == 1 and path.resolve() == path,
        "长测材料必须是沙盒中的普通文件",
    )
    return path


def reload_copy(game, report, session):
    prefix = report["fromCycle"]
    require(re.fullmatch("[a-f0-9]{8,32}", prefix), "请输入长测报告前缀")
    (path,) = (r.SANDBOX / "reports").glob("ZaomengRegression-" + prefix + "*.json")
    source = r.load(source_file(path))
    same_environment(source, report)
    (run,) = source["runs"]
    require(re.fullmatch("run-[a-f0-9]{12}", run["session"]), "会话名不符")
    folder = r.APP / "sessions" / run["session"]
    require(folder.resolve() == folder, "会话路径不符")
    compare.load([prefix])
    log = source_file(folder / "events.log").read_text(encoding="utf-8-sig")
    target = r.APP / "test-data"
    require(target.resolve() == target, "测试目录不符")
    original = source_file(target / (anonymous_slot(log) + ".json"))
    content = original.read_bytes()
    records = r.load(source_file(folder / "saves.json"))["rows"]
    before = check_save(
        content,
        source_file(folder / "previous.json").read_bytes(),
        [x[6] for x in records[-2:]],
        r.load(source_file(folder / "combat.json"))["rewards"],
    )
    name = "new-" + uuid.uuid4().hex[:12]
    private = target / (name + ".json")
    with private.open("xb") as f:
        f.write(content)
    try:
        check = session(
            game,
            name,
            r.BASE + [r.obs(11400, "back", scenes.TOWN), r.state(12100, "reload", []), [13500, "exit"]],
            "cycleReload",
            report,
        )
        require(check["observations"]["back"], "未返回城镇")
        state = r.get_state(r.APP / "sessions" / check["session"], "reload")
        after = r.load(source_file(private))[0]["data"]
        verify_loaded(before, after, state)
        report["verified"] = dict(
            progress=progress(after), writes=len(records), sourceSession=run["session"]
        )
    finally:
        require(source_file(original).read_bytes() == content, "原始匿名档变化")
