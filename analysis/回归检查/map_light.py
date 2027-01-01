"""Measure level and world map highlights on an isolated desktop."""
from __future__ import annotations

import json
import sys
import traceback
import uuid
from pathlib import Path

import background_desktop as desk
import run


def world_progress(game, result):
    """Check the seven-icon town0 screen after the entrance stage is cleared."""
    def setup(fixture, through=31, missing=()):
        data = fixture[0]["data"]
        data["p1"]["level"] = 75
        data["areaId"] = 1
        cleared = [i for i in range(3, through + 1) if i not in missing]
        cleared += [1001, 1009, 1012]
        if through == 64:
            cleared += [1020, 1025, 1047, 1048]
        data["copyHistory"].extend(dict(id=i, num=1, level=1) for i in cleared)

    def visit(seed, steps):
        path = run.native(game, run.profile(seed), run.BASE + [[11500, "click", "btn_sj"]] + steps)
        result.setdefault("worldSessions", []).append(path.name)
        assert run.load(path / "process.json")["exit"] == 0
        run.result_ok(path)
        return path

    def sample(path, label, expected, disabled=()):
        data = run.get_obs(path, label)
        rows = {row["name"]: row for row in data["rows"]}
        assert set(rows) == {"st1","st2","st17","st30","st40","st47","st63"}
        assert {k for k, row in rows.items() if row["filters"]} == expected, rows
        assert {k for k, row in rows.items() if not row["enabled"]} == set(disabled), rows
        for name in expected:
            assert rows[name]["frame"] == 2 and rows[name]["filters"] == 1
        return data, rows

    steps = [[12700+i*200, "map-light", "progress"+str(i)] for i in range(23)]
    steps += [[17500,"map-light","over","st30","mouseOver"],[17800,"map-light","hover"],
              [18000,"map-light","out","st30","mouseOut"],[18500,"map-light","resume"],
              [18900,"click","st30"],[19800,"map-light","next",None,None,"s32"],
              [20400,"click","btn_sj"],[21400,"map-light","back"],[22000,"exit"]]
    path = visit(setup, steps)
    locked = {"st40","st47","st63"}
    values = []
    for i in range(23):
        data, rows = sample(path, "progress"+str(i), {"st30"}, locked)
        values.append([data["time"], data["lit"], data["outside"], rows["st30"]["glow"]])
    peaks = [i for i in range(1,len(values)-1)
             if values[i-1][3] < values[i][3] >= values[i+1][3]]
    period = values[peaks[1]][0] - values[peaks[0]][0]
    result["pulse"] = dict(samples=values, periodMs=period, peak=max(x[1] for x in values))
    assert 1720 <= period <= 2280 and max(x[2] for x in values) > 0
    assert 0 < min(x[1] for x in values) < result["pulse"]["peak"]
    hover, rows = sample(path, "hover", set(), locked)
    assert rows["st30"]["frame"] == 3 and hover["lit"] == 0
    for key in ("resume","back"):
        assert sample(path, key, {"st30"}, locked)[0]["lit"] > 0
    town = run.get_obs(path, "next")
    assert "s32" in [row["name"] for row in town["rows"] if row["filters"]] and town["lit"] > 0

    # Synthetic independent holes ensure every continent is tested after
    # its first stage. Leave the central Xumi hub out of stage progression.
    worlds = {"st1":3, "st17":18, "st30":32, "st40":42, "st47":48, "st63":64}
    path = visit(lambda f: setup(f,64,worlds.values()),
                 [[12900+i*260, "map-light", name, None, None, name]
                  for i, name in enumerate(worlds)] + [[14800,"exit"]])
    result["worldLit"] = {}
    for name in worlds:
        data, rows = sample(path, name, set(worlds))
        assert data["lit"] > 0 and rows["st2"]["frame"] == 1
        result["worldLit"][name] = data["lit"]
    path = visit(lambda f: setup(f,64), [[13000,"map-light","cleared"],[13700,"exit"]])
    empty, rows = sample(path, "cleared", set())
    assert empty["lit"] == 0 and all(row["frame"] == 1 for row in rows.values())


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
    if "--worlds" in sys.argv:
        world_progress(game, result)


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
