"""Check passive skill text and display precision in the isolated AIR client."""
from __future__ import annotations

import json
import sys
import traceback
import uuid
from pathlib import Path

import background_desktop as desk
import run


def check(result):
    def seed(fixture):
        role = fixture[0]["data"]["p1"]
        role["level"] = 75
        role["fightSkills"].append(dict(type="passive", skillId=10003, level=6))

    game, digest = run.copy_build(run.prepare(), "explore")
    path = run.native(game, run.profile(seed), run.BASE + [
        [12700, "notify", "CMD_CREATE_SKILL"], [14900, "click", "btn_bdjn"],
        [15600, "shot"], [16000, "percent-text", "skills"],
        [17000, "notify", "CMD_CREATE_BACKPACK"], [19200, "textsof", "role", "txt_critical"],
        [19500, "shot"], [20000, "exit"]])
    result.update(build=game, sha256=digest, session=path.name)
    assert run.load(path / "process.json")["exit"] == 0 and run.result_ok(path), path
    data = run.get_obs(path, "skills")
    result.update(data)
    result["role"] = run.get_obs(path, "role")
    assert result["role"].strip() == "7%"
    assert data["whole"] == dict(critical="7%", dodge="29%", hit="30%", magRes="7%",
                                 reduceMagDef="8%", toughness="9%")
    assert data["before"] == [0.07, 0.07]
    assert data["sameSave"] and data["before"] == data["after"]
    assert data["nativeText"] == data["restored"]
    assert "未学习" in data["unlearned"] and "----" in data["maxLevel"]
    assert float(data["raw"].rstrip("%")) == 7.0000000003
    assert data["flat"] == "7.25"
    if "--baseline" in sys.argv:
        assert "7.000000000000001%" in data["nativeText"]
        assert "7.0000000003%" in data["injected"]
        return
    assert "暴击率增加7%\n暴击率增加8%" in data["nativeText"]
    assert "暴击率增加7%\n暴击率增加7.25%" in data["injected"]
    assert data["percent"] == ["7%", "7.25%", "29%", "0.01%", "-7.01%", "0%", "100%", "125%", "30%"]
    assert data["points"] == ["7%", "7.01%", "0%"]
    assert data["range"] == "7%~7.25%"


def main():
    if not __debug__:
        raise RuntimeError("assertions disabled")
    name = desk.PREFIX + uuid.uuid4().hex
    report = run.SANDBOX / "reports" / (name + "-percent.json")
    with run.run_lock():
        before = run.protected_paths()
        result = {"desktop": name}
        try:
            code = desk.run_on_private_desktop(
                name, [sys.executable, "-B", "-X", "utf8", str(Path(__file__).resolve()), name, *sys.argv[1:]],
                run.HERE, deadline=240)
            child = run.load(report) if report.exists() else {"error": "child report missing"}
            result.update(child)
            result["exit"] = code
            changed = run.check_protection(result, before)
            result["protected_changes"] = changed
            result["exit"] = int(bool(code or changed or child.get("error")))
        except Exception:
            result["error"] = traceback.format_exc()
            result["exit"] = 1
        finally:
            run.dump(report, result)
            run.cleanup_sandbox()
    print(json.dumps(result, ensure_ascii=False))
    return result["exit"]


if len(sys.argv) >= 2 and sys.argv[1].startswith(desk.PREFIX):
    name = sys.argv[1]
    result = {"desktop": name}
    try:
        check(result)
    except Exception:
        result["error"] = traceback.format_exc()
        return_code = 1
    else:
        return_code = 0
    run.dump(run.SANDBOX / "reports" / (name + "-percent.json"), result)
    raise SystemExit(return_code)


if __name__ == "__main__":
    raise SystemExit(main())
