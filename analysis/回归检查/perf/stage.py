"""Compile the performance-only launcher from a private copy of the harness."""

import shutil
import uuid


def inject(path, edits):
    body = path.read_text(encoding="utf-8")
    for anchor, replacement in edits:
        if body.count(anchor) != 1:
            raise RuntimeError(f"性能驱动插入点已变化 {path.name} {anchor}")
        body = body.replace(anchor, replacement)
    path.write_bytes(body.encode())


def stage(here, *, poses=False):
    source = "sandbox/perf-" + uuid.uuid4().hex
    folder = shutil.copytree(here / "harness", here / source)
    probe = (here / "perf/probe.as").read_text(encoding="utf-8")
    inject(
        folder / "DevLauncher.as",
        [
            ("private var lastFrame:int;", probe + "\nprivate var lastFrame:int;"),
            ("lastFrame=now;", "lastFrame=now; sampleFrame(now);"),
            ("a = this.script.shift();", "a = this.script.shift(); markStep(a);"),
            (
                'this.dump("frames.json",JSON.stringify(frames));',
                'this.dump("frames.json",JSON.stringify(frames)); flushPerf();',
            ),
            ("frames.length < 3600", "frames.length < 54000"),
        ],
    )
    if poses:
        inject(
            folder / "DevLauncher.as",
            [
                (
                    "      var lv:int=player.userVo.level;",
                    "      samplePose(player,now);\n      var lv:int=player.userVo.level;",
                ),
                (
                    "private function flushPerf():void {",
                    (here / "perf/poses.as").read_text(encoding="utf-8")
                    + "\nprivate function flushPerf():void {\n   dumpPoses();",
                ),
            ],
        )
    # Leave validation, copies, readback and replacement unchanged, in the original order.
    stamps = [
        ("validate(text);", "var s0:int=getTimer();"),
        ('next = run.resolvePath("next.json");', "var s1:int=getTimer();"),
        ("if(load(next) != text)", "var s2:int=getTimer();"),
        (
            "if(slot.exists)\n         {\n            validate(load(slot));",
            "var s3:int=getTimer(); var size:Number=next.size;",
        ),
        ("next.moveTo(slot,true);", "var s4:int=getTimer();"),
        (
            'note("save #" + ++writes);',
            "if(saves.length<5000) saves.push([s0,s1,s2,s3,s4,getTimer(),size]); else truncated=true;",
        ),
    ]
    inject(
        folder / "com/dusk/AUtils/fileHandler.as",
        [
            (
                "public static var writes:int = 0;",
                """public static var writes:int = 0;
      public static var saves:Array = [];
      public static var truncated:Boolean;""",
            ),
            *((line, before + "\n         " + line) for line, before in stamps),
        ],
    )
    return source
