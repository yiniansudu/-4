"""Generate a small Markdown handoff from this round's recorded JSON evidence."""
import argparse
from collections import Counter
import csv
from pathlib import Path

from run import APP, CASE_FILE, HERE, Results, gift_page_evidence, load, shop_evidence

VARIANTS = {"stable": "正式版", "explore": "探索版"}


def compact(row):
    detail = row.get("结果")
    if isinstance(detail, dict):
        return "，".join(f"{key} {value}" for key, value in detail.items())
    return str(detail or "")


def cell(text):
    return str(text).replace("|", "\\|").replace("\n", " ")


def build(paths, recheck_probes, version):
    with CASE_FILE.open(encoding="utf-8-sig",newline="") as f:
        rows=list(csv.DictReader(f))
    latest={v:{} for v in VARIANTS}
    guards={}
    by_version={}
    sources=[]
    for path in paths:
        data=load(path)
        sources.append(path.name)
        if "保护检查" in data:
            guards[path.name]=data["保护检查"]
        for label, value in data["版本结果"].items():
            if "版本" in value:
                by_version[label] = (value["版本"],value["SHA256"])
            if label == version:
                latest[label].update(value["检查"])
    if recheck_probes:
        checked=latest[version]
        r=Results(version,by_version[version][0],
                  {"SEARCH-RESET","SEARCH-BLANK","SEARCH-EMPTY","MALL-PAGE","GIFT-PAGES"})
        def evidence(case):
            return APP/"sessions"/checked[case]["会话"][0]
        shop_evidence(r,evidence("SEARCH-RESET"))
        gift_page_evidence(r,evidence("GIFT-PAGES"))
        checked.update(r.rows)
    expected={r["编号"] for r in rows if r["方式"]=="自动"}
    assert all(set(latest[version]) <= expected for version in VARIANTS)
    out=["# 回归实测记录","","## 已确认","","| 入口 | 游戏构建 | 自动通过 | 失败 | 阻塞 | 未测 | 通过率 |",
         "|---|---|---:|---:|---:|---:|---:|"]
    label=VARIANTS[version]
    statuses=Counter(r["状态"] for r in latest[version].values())
    missing=len(expected)-len(latest[version])+statuses["未执行"]
    build_name,digest=by_version.get(version,("未启动","未获取"))
    out.append(f"| {label} | `{build_name}` | {statuses['通过']} | {statuses['失败']} | {statuses['阻塞']} | {missing} | {statuses['通过']}/{len(expected)}（{statuses['通过']/len(expected):.1%}） |")
    counts=Counter(r["方式"] for r in rows)
    out += ["",f"本轮只验收{label}。该构建的 SHA-256 为 `{digest}`。"]
    if version == "stable":
        out.append("按最新要求停止探索版复测。已启动的探索版记录只留作中途证据，不列入本轮统计。")
    out += [f"另有 {counts['人工']} 项人工、{counts['尚未固化']} 项尚未固化、{counts['已替换']} 项已由新规则替换。"
            "通过率以所有自动项为分母，静默模式未执行的自动项计入未测。人工、未固化、已替换三类不进入分子或分母。","",
            "### 逐项结果","",f"| 编号 | 问题 | {label} |","|---|---|---|"]
    for row in rows:
        k=row["编号"]
        fields=[k,row["问题"]]
        item=latest[version].get(k)
        if item:
            link = "".join(f" [证据 {i+1}](sandbox/造梦西游4/sessions/{s})"
                           for i,s in enumerate(item.get("会话",[])))
            fields.append(f"{item['状态']}。{compact(item)}{link}")
        else:
            fields.append("未测" if row["方式"]=="自动" else row["方式"])
        out.append("| "+" | ".join(cell(f) for f in fields)+" |")
    out+=["","## 尚未验证","",
          "人工项目按 [逐步操作清单](手动检查.md) 复核。应用帧间隔不代表实际屏幕帧时间。"
          "未遍历全部关卡、类型、角色或设备。发生失败时应查看对应会话后再归因。","",
          "## 运行证据","",
          "本表采用同一编号最近一次实测，保留早期记录。部分用例在校准测试输入后分组重跑。"]
    if recheck_probes:
        out.append("商城和礼包翻页的完整 JSON 是重跑时从运行中的游戏采集。表中对这五项改用完整 JSON 复核，早期报告仍保留原状态。")
    out += [""] + [f"- [{name}](sandbox/reports/{name})" for name in sources]
    if guards:
        out.append("")
        for name,val in guards.items():
            out.append(f"- {name} 的保护检查对比 {val['对比路径数']} 条路径，发现 {len(val['变化路径'])} 条变化。")
    return "\n".join(out)+"\n"


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--recheck-probes",action="store_true")
    p.add_argument("--version",choices=tuple(VARIANTS),default="explore")
    p.add_argument("reports",type=Path,nargs="+")
    a=p.parse_args()
    (HERE/"本轮实测.md").write_text(build(a.reports,a.recheck_probes,a.version),encoding="utf-8")
