from pathlib import Path
import json, sys
sys.path.insert(0, str(Path(__file__).resolve().parent))
import run

SHOP_TYPES = list(range(28)) + [101]


def seed(data):
    data[0]["data"]["p1"]["level"] = 80
    data[0]["data"].update(arenaCoin=100000, pointTicket=100000, spirit=100000,
                            petArenaCoin=100000, yuanxiaoCoin=100000, xinYuanBi=100000,
                            beiKe=100000, baoQuan=100000)


def main():
    launcher = run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    profile = run.profile(seed)
    steps = list(run.BASE)
    start = 12000
    steps.append([11000, "shop-layout", -1])
    for index, shop_type in enumerate(SHOP_TYPES):
        t = start + index * 3600
        steps.extend([
            [t, "notify", "CMD_CREATE_SHOP", shop_type],
            [t + 2100, "shop-layout", shop_type],
            [t + 2450, "shot"],
            [t + 3050, "notify", "CLOSE_SHOPMAIN"],
        ])
    steps.append([start + len(SHOP_TYPES) * 3600 + 1000, "exit"])
    session = run.native(game, profile, steps)
    events = (session / "events.log").read_text("utf-8", errors="replace")
    rows = []
    for shop_type in [-1, *SHOP_TYPES]:
        probe = session / f"shop-layout-{shop_type}.json"
        if probe.is_file():
            row = json.loads(probe.read_text("utf-8"))
            row["requestedType"] = shop_type
            rows.append(row)
    result = run.load(session / "result.json")
    evidence = {"game": game, "sha256": digest, "session": str(session),
                "processExit": run.load(session / "process.json").get("exit"),
                "runtimeResult": result, "requestedTypes": SHOP_TYPES, "opened": rows,
                "missingProbes": sorted(set(SHOP_TYPES) - {x["requestedType"] for x in rows}),
                "baselineDenied": next((x["denied"] for x in rows if x["requestedType"] == -1), None),
                "baselineBlocked": next((x["blocked"] for x in rows if x["requestedType"] == -1), None)}
    target = run.SANDBOX / "reports" / "shop-layout-audit.json"
    run.dump(target, evidence)
    if evidence["processExit"] != 0 or evidence["missingProbes"] or result.get("errors") or result.get("blocked"):
        raise AssertionError({"session": str(session), "result": result,
                              "missingProbes": evidence["missingProbes"]})
    print(json.dumps({"report": str(target), "session": str(session),
                      "exit": evidence["processExit"], "result": result,
                      "typesProbed": len(rows),
                      "summary": [{"type": x["requestedType"], "texts": len(x["text"]),
                                   "controls": len(x["controls"]), "bitmaps": len(x["bitmaps"]), "fileDenied": x["denied"],
                                   "blocked": x["blocked"]}
                                  for x in rows]}, ensure_ascii=False))


if __name__ == "__main__":
    main()
