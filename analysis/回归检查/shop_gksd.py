"""Targeted private-desktop check for Shenshou Forest shop text proportions."""
import json
import sys
from pathlib import Path

import run


def main():
    launcher = run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    profile = run.profile()
    steps = run.BASE + [
        [12000, "notify", "CMD_CREATE_SHOP", 8],
        [17000, "shop-layout", 8],
        [17500, "r8-shop-metrics", "gksd-page1"],
        [18500, "shot"],
        [22000, "exit"],
    ]
    session = run.native(game, profile, steps)
    events = (session / "events.log").read_text("utf-8", errors="replace")
    line = next((x for x in events.splitlines() if "R8_SHOP_METRICS gksd-page1 " in x), None)
    if run.load(session / "process.json").get("exit") != 0 or not run.result_ok(session) or not line:
        raise AssertionError({"session": str(session), "events": events[-3000:]})
    metrics = json.loads(line.split("R8_SHOP_METRICS gksd-page1 ", 1)[1])
    name = next((x for x in metrics if x.get("text") == "避水珠"), None)
    price = next((x for x in metrics if x.get("text") == "200竞技币"), None)
    if not name or not price or name.get("scaleY") != 1.12 or price.get("scaleY") != 1.12:
        raise AssertionError({"metrics": metrics})
    layout = run.load(session / "shop-layout-8.json")
    labels = [row for row in layout["text"] if row["text"] in
              {"避水珠","避火珠","木灵葫芦","火灵葫芦","紫金葫芦","定水珠"}]
    prices = [row for row in layout["text"] if row["text"].endswith(("竞技币","点券","灵魂"))]
    if len(labels) != 9 or len(prices) != 9:
        raise AssertionError((labels, prices))
    for entries, size in ((labels, 20), (prices, 16)):
        for entry in entries:
            if (entry["size"] != size or entry["scaleY"] != 1.12 or
                    abs(entry["scaleX"] - entry["scaleY"]) > 0.001 or entry["width"] > 110.05):
                raise AssertionError(entry)
    screenshot = session / "18500.png"
    if not screenshot.is_file():
        raise AssertionError({"missingScreenshot": str(screenshot)})
    print(json.dumps({"game": game, "sha256": digest, "session": str(session),
                      "exit": 0, "configs": run.result_ok(session)["configs"],
                      "name": name, "price": price, "screenshot": str(screenshot)},
                     ensure_ascii=False))


if __name__ == "__main__":
    main()
