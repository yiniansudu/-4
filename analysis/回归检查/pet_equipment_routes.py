"""Exercise offline pet-training entry debit and reward grant in an anonymous AIR session."""
from __future__ import annotations

import json
from pathlib import Path

import run


def exercise(launcher=None):
    launcher = launcher or run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    session = run.native(game, run.profile(), run.BASE + [
        [12000, "pet-equipment-routes"], [15000, "exit"]
    ])
    events = (session / "events.log").read_text("utf-8", errors="replace")
    line = next((value.split("PET_ROUTE_RESULT ", 1)[1] for value in events.splitlines()
                 if "PET_ROUTE_RESULT " in value), "")
    if not line or run.load(session / "process.json").get("exit") != 0 or not run.result_ok(session):
        raise AssertionError({"session": str(session), "line": line, "tail": events[-3000:]})
    fields = dict(token.split("=", 1) for token in line.split())
    if (int(fields["ticketAfter"]) != int(fields["ticketBefore"])
            or int(fields["responseItem"]) != 180300004 or int(fields["responseCount"]) != 1
            or int(fields["rewardAfter"]) != int(fields["rewardBefore"]) + 1
            or int(fields["savedTicket"]) != int(fields["ticketAfter"])
            or int(fields["savedReward"]) != int(fields["rewardAfter"]) or int(fields["code"]) != 200):
        raise AssertionError({"session": str(session), "result": fields, "tail": events[-3000:]})
    evidence = {"session": str(session), "build": game, "sha256": digest, "result": fields}
    report = run.SANDBOX / "reports" / "pet-equipment-routes.json"
    report.parent.mkdir(exist_ok=True)
    report.write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return evidence


if __name__ == "__main__":
    print(json.dumps(exercise(), ensure_ascii=False))
