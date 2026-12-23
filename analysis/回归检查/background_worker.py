"""Internal entry point. Refuse to start the game on the caller's desktop."""
import argparse
import csv
import json
from pathlib import Path
import sys
import traceback

from background_desktop import PREFIX, thread_desktop
import run


def main():
    name, path, payload = sys.argv[1:]
    path = Path(path)
    if not name.startswith(PREFIX) or thread_desktop() != name:
        raise RuntimeError("未绑定到本轮私有桌面，禁止启动回归工作进程")
    if path.parent != run.SANDBOX / "reports" or path.suffix != ".json":
        raise RuntimeError("工作进程报告路径无效")
    with path.with_suffix(".worker.log").open("x", encoding="utf-8", buffering=1) as log:
        sys.stdout = sys.stderr = log
        print("工作进程桌面", name, flush=True)
        try:
            args = argparse.Namespace(**json.loads(payload))
            with run.CASE_FILE.open(encoding="utf-8-sig", newline="") as f:
                rows = list(csv.DictReader(f))
            automated = {r["编号"] for r in rows if r["方式"] == "自动"}
            if (args.interactive or args.manual or args.version not in ("stable", "explore")
                    or not 1 <= args.jobs <= 4 or set(args.case) - automated):
                raise RuntimeError("私有桌面只接受自动回归")
            assert __debug__
            return run.perform(args, rows, automated, (args.version,), report_path=path)
        except BaseException:
            traceback.print_exc()
            return 1


if __name__ == "__main__":
    raise SystemExit(main())
