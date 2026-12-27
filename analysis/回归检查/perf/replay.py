"""Compare the original exploration build with the checkout, using the private desktop runner."""

import argparse
import hashlib
import re
import subprocess
import sys
from itertools import groupby
from pathlib import Path
from uuid import uuid4

if __package__:
    from .compare import MODES, RELOAD, describe, load, pair, read, require
else:
    from compare import MODES, RELOAD, describe, load, pair, read, require


HERE = Path(__file__).resolve().parents[1]
PROJECT = HERE.parents[1]
BASE = "8ab0db11f9b3f015f9ba8b05a00ff80a258cbcdf"
DIGEST = "3b87952a07e850e2ee2fa96d70ac0c03791281dea71271253711ee2c257b3c90"
GAME = "game-" + DIGEST[:16] + ".swf"


def original():
    """Retrieve only the recorded SWF. No checkout, launcher change or shared file."""
    blob = subprocess.check_output(["git", "cat-file", "blob", f"{BASE}:造梦西游4/{GAME}"], cwd=PROJECT)
    require(hashlib.sha256(blob).hexdigest() == DIGEST, "原探索版哈希不匹配")
    builds = PROJECT / "analysis/AS3Project/builds"
    require(builds.resolve() == builds, "构建目录解析异常")
    folder = builds / ("reference-" + uuid4().hex)
    folder.mkdir(parents=True)
    source = folder / GAME
    with source.open("xb") as out:
        out.write(blob)
    return source


def batches(count):
    order = "".join("AB" if i % 2 == 0 else "BA" for i in range(count))
    return [(version, len(list(group))) for version, group in groupby(order)]


def benchmark(mode, repeats, baseline):
    command = [
        sys.executable,
        "-B",
        "-X",
        "utf8",
        str(HERE / "performance.py"),
        mode,
        "--repeat",
        str(repeats),
    ]
    if baseline is not None:
        command.extend(["--build", str(baseline)])
    result = subprocess.run(command, cwd=PROJECT, stdout=subprocess.PIPE, encoding="utf-8")
    print(result.stdout, end="", flush=True)
    result.check_returncode()
    (key,) = re.findall(r"ZaomengRegression-([a-f0-9]{32})\.json", result.stdout)
    data = read(HERE / "sandbox/reports" / ("ZaomengRegression-" + key + ".json"))
    require(
        data["mode"] == mode and len(data["runs"]) == repeats * (2 if mode in RELOAD else 1),
        "模式或轮数不符",
    )
    require((data["sha256"] == DIGEST) == (baseline is not None), "加载版本异常或两版相同")
    return key


def main():
    parser = argparse.ArgumentParser(description="按 AB、BA 交替顺序串行复跑原探索版与当前探索版")
    parser.add_argument("mode", choices=MODES)
    parser.add_argument("--pairs", type=int, choices=range(2, 6), default=3)
    args = parser.parse_args()
    source = original()
    keys = []
    for version, repeats in batches(args.pairs):
        print(f"{version} × {repeats}   {args.mode}", flush=True)
        keys.append(benchmark(args.mode, repeats, source if version == "A" else None))
        runs = load(keys)
        require(len({digest for digest, *_ in runs}) <= 2, "对照途中构建发生改变")
    print("报告前缀", *[k[:12] for k in keys])
    describe(pair(runs, DIGEST))


if __name__ == "__main__":
    main()
