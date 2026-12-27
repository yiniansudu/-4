"""Inspect the two 2001 effects in a disposable diagnostic build and verify all five paths."""

import argparse
import json
import re

if __package__:
    from . import diagnose
    from .compare import require
    from .raster_trace import observe
    from .stats import validate
    from .summary import ROOT, read, trace_events
else:
    import diagnose
    from compare import require
    from raster_trace import observe
    from stats import validate
    from summary import ROOT, read, trace_events


def role_trace(src, wrap, change):
    observe(src, wrap, change)
    path = "models/managers/ManResourceManager"
    anchor = '               _loc13_ = _resourceRole[_loc10_]["ac"][_loc25_];'
    change(
        path,
        anchor,
        anchor
        + """
               if(param2 == 2001 && _loc25_ == "effect5")
               {
                  var ownerItem:AssetItem = AssetManager.getIns().getAsset("assets/man/2001/1V500_1.swf");
                  var sameClass:int = 0;
                  try
                  {
                     if(ownerItem && ownerItem.loaderInfo && ownerItem.loaderInfo.applicationDomain.hasDefinition(_loc25_))
                     {
                        sameClass = Object(_loc26_).constructor === ownerItem.loaderInfo.applicationDomain.getDefinition(_loc25_) ? 1 : -1;
                     }
                  }
                  catch(diagnosticError:Error)
                  {
                     sameClass = -2;
                  }
                  devlocal.BenchTrace.save("roleClip",getTimer(),[_loc14_,_loc16_,int(Boolean(_loc13_)),int(_loc21_),int(_loc23_),
                     ownerItem ? ownerItem.url : null,ownerItem ? int(ownerItem.isRemove) : -1,getQualifiedClassName(_loc26_),
                     _loc26_.currentFrame,_loc26_.totalFrames,_loc26_.draw_man ? _loc26_.draw_man.concat() : []],sameClass);
               }""",
    )


def watch_keys(src, wrap, change):
    role_trace(src, wrap, change)
    path = "com/game/engine/utils/StillFrames"
    wrap(
        path,
        "forNewEffect",
        "action",
        "man",
        tag="effectKey",
        condition='man==2001 && action=="effect5_1"',
    )
    wrap(path, "forDefaultEffect", "getQualifiedClassName(clip)", "clip.numChildren", tag="roleKey")
    change(
        path,
        "                  return MD5.hashBinary(kept) == key;",
        """                  var beginKey:int = flash.utils.getTimer();
                  var result:Boolean=MD5.hashBinary(kept)==key;
                  devlocal.BenchTrace.save("metadata",beginKey,item.url,kept.length);
                  return result;""",
    )


def missing_source(src, wrap, change):
    """Exercise a positive control, four incomplete proofs, and a consumed proof in one run."""
    watch_keys(src, wrap, change)
    path = "models/managers/ManResourceManager"
    call = "                     roleRepeats = StillFrames.forDefaultEffect(_loc26_,_resourceClass[param2],effectSource);"
    change(
        path,
        call,
        """                     var group:Dictionary = _resourceClass[param2];
                     var targetItem:AssetItem = AssetManager.getIns().getAsset("assets/man/2001/1V500_1.swf");
                     var refs:Array = [targetItem,targetItem.loaderInfo,group,group["effect5"]];
                     var hit:String = StillFrames.forDefaultEffect(_loc26_,group,effectSource);
                     devlocal.BenchTrace.save("complete",getTimer(),int(_effectSource == null),hit ? hit.length : 0);
                     for(var missing:int = 0; missing < refs.length; missing++)
                     {
                        var key:Object = refs[missing];
                        var present:Boolean = effectSource[key] === true;
                        delete effectSource[key];
                        hit = StillFrames.forDefaultEffect(_loc26_,group,effectSource);
                        devlocal.BenchTrace.save("lostKey",getTimer(),[missing,int(present)],int(hit == null));
                        effectSource[key] = true;
                     }
                     hit = StillFrames.forDefaultEffect(_loc26_,group,_effectSource);
                     devlocal.BenchTrace.save("consumed",getTimer(),null,int(hit == null));
                     delete effectSource[group];
"""
        + call,
    )


def verify_missing(events, mode):
    # Only the working copy of the proof is altered. The production draw must really fall back.
    require(mode in ("battle", "dense"), "请选择单关")
    faults = [
        (tag, detail, extra)
        for tag, _, _, detail, extra in events
        if tag in ("lostKey", "consumed", "complete")
    ]
    require(
        faults
        == [("complete", 1, 120)]
        + [("lostKey", [j, 1], 1) for j in range(4)]
        + [("consumed", None, 1)],
        "弱键缺失或重入回退错误",
    )
    return watch_results(events, mode, True, missing=True)


def watch_results(events, mode, after, *, missing=False):
    """Cross-check full, partial and non-default conversions independently."""
    standalone = mode == "equipped"
    url = "assets/man/2001/1V500_1.swf"
    expected = [(2, 2)] if standalone else [(1, 1)]
    if mode == "field":
        expected.extend([(1, 2), (2, 2), (2, 3), (3, 3), (3, 1), (1, 1), (1, 2), (2, 2)])
    clips = [(detail, ok) for tag, _, _, detail, ok in events if tag == "roleClip"]
    require(len(clips) == len(expected), "角色转换次数不符")
    for i, ((detail, ok), frames) in enumerate(zip(clips, expected)):
        require(
            ok == 1
            and detail == [*frames, 1, 1, int(i > 0), url, 0, "effect5", 1, 120, [7, -1, 9, -1]],
            "服装、武器、局部绘制、时间轴或资源定义不符",
        )

    def work(name, size):
        rows = []
        for i, (tag, begin, end, key, count) in enumerate(events):
            if tag == "raster" and key == name + "_manid=2001":
                prior = events[i - 1]
                require(
                    i
                    and prior[0] == "work"
                    and count == size
                    and prior[1] == begin
                    and begin <= prior[2] <= end,
                    "缺少相邻绘制工作量",
                )
                rows.append((prior[3], prior[4], end - begin))
        return rows

    a = work("effect5_1", 31)
    b = work("effect5", 120)
    require(len(a) == 1 and a[0][:2] == ((11, 112104) if after else (31, 228483)), "516 绘制量不符")
    require(len(b) == len(expected), "517 绘制次数不符")
    if after and not standalone and not missing:
        require(b[0][:2] == (5, 48070), "默认外观没有准确命中")
    else:
        require(b[0][:2] == (120, 154524 if standalone else 170284), "完整绘制被改变")
    if mode == "field":
        require(
            [row[:2] for row in b[1:]]
            == [(2, n) for n in (25192, 23316, 23925, 25300, 24656, 25192, 25192, 23316)],
            "换装重绘次数或面积不符",
        )
    keys = [
        (tag, end - begin, detail, n)
        for tag, begin, end, detail, n in events
        if tag in ("effectKey", "roleKey") or (tag == "metadata" and detail == url)
    ]
    wanted = ["metadata", "effectKey"] + ([] if standalone else ["roleKey"] * (7 if missing else 1))
    require(
        [row[0] for row in keys] == (wanted if after else [])
        and all(r[3] == 50493 for r in keys if r[0] == "metadata"),
        "不应在换装或非默认外观检查 517",
    )
    return dict(fresh=a, role=b, checks=keys)


def verify_roles(prefixes, after, root=ROOT, *, kit=None, missing=False):
    modes = {
        "battle": ["battle"],
        "dense": ["dense"],
        "field": ["field", "gearReload"],
        "gear": ["gear", "gearReload"],
        "equipped": ["equipped", "gearReload", "battle"],
    }
    if missing:
        require(after and not kit, "缺键试验需使用候选诊断的两关报告")
        modes = {name: modes[name] for name in ("battle", "dense")}
    if kit:
        modes["kitFire"] = ["kitFire", "fireShots"]
        prefixes = [*prefixes, kit]
    digest = None
    sessions = set()
    for prefix in prefixes:
        require(re.fullmatch("[0-9a-f]{4,32}", prefix), "报告编号不符")
        (path,) = (root / "reports").glob("ZaomengRegression-" + prefix + "*.json")
        p = read(path)
        mode = p["mode"]
        require(
            p["ok"]
            and p["exit"] == p["workerExit"] == 0
            and p["保护检查"]["对比路径数"] > 0
            and not p["保护检查"]["变化路径"],
            "报告失败或保护变化",
        )
        require(
            mode in modes and [a["kind"] for a in p["runs"]] == modes.pop(mode),
            "模式重复、缺失或顺序不符",
        )
        if digest is None:
            digest = p["sha256"]
        require(
            re.fullmatch("[0-9a-f]{64}", digest)
            and p["sha256"] == digest
            and p["game"] == "game-" + digest[:16] + ".swf",
            "跨构建混入",
        )
        for a in p["runs"]:
            sid = a["session"]
            require(re.fullmatch("run-[0-9a-f]{12}", sid) and sid not in sessions, "会话重复或格式不符")
            sessions.add(sid)
            folder = root / "造梦西游4/sessions" / sid
            require(
                read(folder / "process.json")["exit"] == a["exit"] == 0
                and (folder / "trace.json").is_file(),
                "进程退出异常或缺少诊断",
            )
            events = trace_events(folder)
            validate(read(folder / "frames.json"), read(folder / "marks.json"), a["steps"])
            if a["kind"] in ("gear", "equipped", "gearReload"):
                require(
                    not any(e[0] in ("roleClip", "roleKey", "effectKey", "raster") for e in events),
                    "城镇发生角色转换",
                )
                continue
            if mode == "equipped":
                (worn,) = read(folder / "gear.json")
                require(
                    worn["live"] == worn["stored"] == p["inBattleGear"] == p["gear"][-1]["live"],
                    "进关装备不符",
                )
            branch = mode
            if mode == "kitFire":
                branch = "field" if a["kind"] == "kitFire" else "equipped"
                rows = read(folder / "gear.json")
                worn = rows[-1]
                require(
                    len(rows) == (11 if branch == "field" else 1)
                    and worn["label"] == "worn"
                    and worn["bag"]
                    and worn["live"] == worn["stored"] == a["worn"]["pair"]
                    and worn["stats"] == a["worn"]["stats"]
                    and a["worn"]["pair"] == p["runs"][0]["worn"]["pair"],
                    "行动后装备不符",
                )
            if a["kind"] in ("battle", "dense", "kitFire", "fireShots"):
                fight = a["combat"]
                require(
                    fight["spent"] and (fight["terminal"] or fight["hits"]) and fight["combo"],
                    "没有实际战斗",
                )
            result = verify_missing(events, branch) if missing else watch_results(events, branch, after)
            print(prefix, sid, mode, json.dumps(result, ensure_ascii=False))
    require(not modes, "缺少同一构建的场景 " + str(sorted(modes)))
    print(digest, len(sessions), "个会话通过检查")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--before", action="store_true", help="在未含两个角色优化的源码副本使用，或回读该副本的报告"
    )
    parser.add_argument(
        "--check",
        nargs="+",
        metavar="PREFIX",
        help="同一诊断构建的五种模式各一个报告。--missing 时只输入 battle 与 dense",
    )
    parser.add_argument(
        "--missing", action="store_true", help="单独测试逐一缺少弱键、重入及完整绘制回退"
    )
    parser.add_argument("--kit", metavar="PREFIX", help="另核对同一诊断构建的 kitFire")
    args = parser.parse_args()
    if args.missing and (args.before or args.kit):
        parser.error("--missing 不可与 --before 或 --kit 同用")
    if args.check:
        verify_roles(args.check, not args.before, kit=args.kit, missing=args.missing)
    elif args.kit:
        parser.error("--kit 需要 --check")
    else:

        def instrument(src):
            path = src / "com/game/engine/utils/StillFrames.as"
            code = path.read_text(encoding="utf8")
            require(
                all((name in code) != args.before for name in ("forNewEffect", "forDefaultEffect")),
                "源码与指定验证阶段不符",
            )
            probe = missing_source if args.missing else (role_trace if args.before else watch_keys)
            diagnose.instrument(src, probe, only_extra=True)

        diagnose.build(instrument)
