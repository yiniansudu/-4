"""Measure level and world map highlights on an isolated desktop."""
from __future__ import annotations

import json
import sys
import traceback
import uuid
from pathlib import Path

import background_desktop as desk
import run


def check(result):
    game, digest = run.copy_build(run.prepare(), "stable" if "--stable" in sys.argv else "explore")
    def seed(fixture):
        d = fixture[0]["data"]
        d["p1"]["level"] = 75
        d["areaId"] = 3
        d["copyHistory"].extend(dict(id=i, num=1, level=1) for i in range(3,30))
    steps = run.BASE + [[11500+i*160,"map-light","level"+str(i)] for i in range(14)]
    steps += [[14000,"click","btn_sj"]]
    steps += [[15100+i*160,"map-light","world"+str(i)] for i in range(14)]
    steps += [[17500,"map-light","over","st30","mouseOver"],
              [17900,"map-light","hover"],[18100,"map-light","out","st30","mouseOut"],
              [18500,"map-light","resume"],[18800,"click","st30"],[19900,"map-light","return"],
              [20400,"exit"]]
    path = run.native(game, run.profile(seed), steps)
    result.update(build=game, sha256=digest, session=path.name)
    if run.load(path / "process.json").get("exit") != 0 or not run.result_ok(path):
        raise AssertionError(str(path))

    def sample(label, target, frame=2):
        data = run.load(path / ("obs-" + label + ".json"))
        row = next(x for x in data["rows"] if x["name"] == target)
        assert row["frame"] == frame and row["enabled"], row
        assert not any(x["filters"] for x in data["rows"] if x["frame"] == 1)
        if frame == 3 or "--stable" in sys.argv:
            assert data["lit"] == row["filters"] == 0
        else:
            assert row["filters"] == 1 and data["lit"] > 0, label
        return data

    for prefix, target in (("level","s30"), ("world","st30")):
        rows = [sample(prefix + str(i), target) for i in range(14)]
        lit = [x["lit"] for x in rows]
        result[prefix] = dict(min=min(lit), max=max(lit), outside=max(x["outside"] for x in rows),
                              duration=rows[-1]["time"]-rows[0]["time"])
        if "--stable" not in sys.argv:
            assert max(lit) > min(lit) and result[prefix]["outside"] > 0
    sample("hover", "st30", 3)
    sample("resume", "st30")
    sample("return", "s30")


def main():
    if not __debug__:
        raise RuntimeError("assertions disabled")
    name = desk.PREFIX + uuid.uuid4().hex
    report = run.SANDBOX / "reports" / (name + "-map-light.json")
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
    run.dump(run.SANDBOX / "reports" / (name + "-map-light.json"), result)
    raise SystemExit(return_code)


if __name__ == "__main__":
    raise SystemExit(main())
