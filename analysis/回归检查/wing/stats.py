"""离线汇总。只导出固定字段，绝不打包 AIR 会话、配置或存档。"""
import csv
import gzip
import json
import math
import statistics
import sys
from pathlib import Path


def read(path):
    return json.loads(path.read_bytes())


def export(session, label, sha, out, group):
    d, mode = label.split(":")
    w = read(session/"wing.json")
    u = read(session/"usage.json")
    origin = (u["created"]-116444736000000000)/10000
    offsets = [stamp-origin-(lo+hi)/2 for lo,stamp,hi in w["clock"]]
    if max(offsets)-min(offsets)>80:
        raise ValueError("进程时钟漂移")
    off = statistics.mean(offsets)
    w.pop("clock")
    result = read(session/"result.json")
    if any(result[k] for k in ("requests","errors","denied","blocked")):
        raise ValueError("测试异常")
    if any(e[1] not in {"visible","foxAction","sealBody","jump","level","enter","gear","fox","hero","spawn","wave","comic","charge","kill","gate","return-click","town"} for e in w["events"]):
        raise ValueError("未识别的事件")
    if not any(e[1:]==["return-click",True] for e in w["events"]):
        raise ValueError("没有胜利")
    seal = (session/"events.log").read_text(encoding="utf8", errors="replace").count("ZhouYin trigger:")
    w.update(dungeon=int(d), mode=mode, sha=sha, session=session.name, group=group, seal=seal,
             frames=read(session/"frames.json"), clockDrift=round(offsets[-1]-offsets[0],2),
             usage=[[round(t-off,1),cpu,rss,private,peak] for t,cpu,rss,private,peak,*_ in u["rows"]])
    if (session/"gpu.json").exists():
        gpu = read(session/"gpu.json")
        if all(gpu[k]==u[k] for k in ("pid","created")):
            w["gpuMaxEngine"] = [[round(b-off,1),max(values.values())] for a,b,_,values in gpu["rows"] if values]
            w["gpuErrors"] = len(gpu["errors"])
    summarize(w)
    out.mkdir(exist_ok=True,parents=True)
    (out/(session.name+".json.gz")).write_bytes(gzip.compress(
        json.dumps(w,separators=(",",":"),ensure_ascii=False).encode(),mtime=0))


def summarize(w):
    frames = w["frames"]
    usage = w["usage"]
    events = w["events"]
    def when(tag, *prefix):
        return next(row[0] for row in events if row[1:2+len(prefix)]==[tag,*prefix])
    d = w["dungeon"]
    first, final = {2126:(4059,4060),2067:(3600,3600),2054:(3471,3471)}[d]
    boss = when("spawn",first)
    death = when("kill",final)
    if d==2126:
        death = max(death,when("kill",4059))
    start, ready, town = when("enter"),when("hero"),when("town")
    if not (start<ready<boss<death<when("return-click",True)<town<=frames[-1][0]-5000):
        raise ValueError("缺少关卡阶段")
    windows = [("加载",start,ready)]
    if d!=2054:
        gate = when("gate",d)
        windows.extend([("清怪",ready,gate),("换房",gate,boss)])
    else:
        windows.append(("清怪",ready,boss))
    windows.extend([("祖巫",boss,death),("结算回图",death,town),("回图后",town,town+5000),
                    ("整局",start,town),("实战含换房",ready,death)])
    ws = w["ws"]
    for i,(t,active,_) in enumerate(ws):
        if active and t<death:
            windows.append((f"无双{i}",t,min(death,ws[i+1][0] if i+1<len(ws) else death)))
    rows = []
    for phase,a,b in windows:
        times = [(t-start,dt) for t,dt in frames if a<t<=b]
        if not times or a>=b:
            raise ValueError(("无帧",phase))
        ds = sorted(v for _,v in times)
        n = len(ds)
        tail = ds[-math.ceil(n/100):]
        lo,hi = [min(range(len(usage)),key=lambda j:abs(usage[j][0]-stamp)) for stamp in (a,b)]
        samples = usage[lo:hi+1]
        cpu = usage[hi][1]-usage[lo][1]
        span = usage[hi][0]-usage[lo][0]
        gpu = [v for t,v in w.get("gpuMaxEngine",[]) if a<t<=b]
        rows.append(dict(session=w["session"],group=w["group"],sha=w["sha"][:8],dungeon=d,mode=w["mode"],
                         phase=phase,startMs=a-start,durationMs=b-a,frames=n,
                         fps=round(n*1000/sum(ds),2),medianMs=statistics.median(ds),p95Ms=ds[math.ceil(n*.95)-1],
                         p99Ms=ds[math.ceil(n*.99)-1],low1=round(1000/statistics.mean(tail),2),
                         gt50=sum(v>50 for v in ds),gt100=sum(v>100 for v in ds),gt250=sum(v>250 for v in ds),
                         worstMs=ds[-1],worstEndMs=max(times,key=lambda x:x[1])[0],
                         rssMiB=round(max(x[2] for x in samples)/1048576,1),
                         privateMiB=round(max(x[3] for x in samples)/1048576,1),
                         gpuPeak=round(max(gpu),3) if gpu else None,
                         cpuSeconds=round(cpu,3) if span else None,cores=round(cpu*1000/span,2) if span else None))
    return rows


def from_log(path, dest, group):
    sessions = path.parent/"造梦西游4/sessions"
    pending = {}
    for line in path.read_text(encoding="utf8").splitlines():
        if line.startswith("start "):
            _, label, session, digest = line.split()
            pending[session] = (label,digest)
        if line.startswith("finish "):
            _, label, rest = line.split(maxsplit=2)
            data, count, changes = rest.rsplit(" ",2)
            status = json.loads(data)
            if int(count)<1 or int(changes)!=0:
                raise ValueError("保护检查失败")
            if status["状态"]!="通过":
                print("未完成",label,status,file=sys.stderr)
                continue
            session, = status["会话"]
            current, sha = pending.pop(session)
            if current!=label:
                raise ValueError("会话不匹配")
            if label not in ("pixels","sealPixels"):
                export(sessions/session,label,sha,dest,group)


def seal_windows(w):
    """从日志调用后第一个严格晚于触发时刻的帧终点起，取两个间隔。"""
    frames = w["frames"]
    i = 0
    peaks = []
    for tick in w.get("sealTicks", []):
        while i<len(frames) and frames[i][0]<=tick:
            i += 1
        if i+1>=len(frames):
            raise ValueError("咒印触发窗口未采全")
        peaks.append(max(frames[i][1],frames[i+1][1]))
    return peaks


def table(folder):
    """只汇总同一构建各一场的全开三关，拒绝残缺、混版和重复场次。"""
    rows = []
    builds = set()
    for path in sorted(folder.glob("run-*.json.gz")):
        w = json.loads(gzip.decompress(path.read_bytes()))
        if w["mode"] != "full":
            raise ValueError("需要全开组")
        builds.add(w["sha"])
        phases = {row["phase"]:row for row in summarize(w)}
        game, clear = phases["整局"], phases["清怪"]
        peaks = seal_windows(w)
        rows.append(dict(关卡=w["dungeon"], 会话=w["session"], 构建=w["sha"],
                         进场ms=phases["加载"]["durationMs"], 整局ms=game["durationMs"],
                         FPS=game["fps"], low1=game["low1"], 中位ms=game["medianMs"],
                         P95ms=game["p95Ms"], P99ms=game["p99Ms"], 清怪ms=clear["durationMs"],
                         清怪超100ms=clear["gt100"], 每分钟超100ms=round(clear["gt100"]*60000/clear["durationMs"],2),
                         清怪FPS=clear["fps"], 清怪low1=clear["low1"], 咒印次数=w["seal"],
                         咒印两帧超100ms次数=sum(v>100 for v in peaks) if peaks else "未获取",
                         咒印两帧最慢ms=max(peaks,default="未获取"),
                         平均核数=game["cores"], 峰值工作集MiB=game["rssMiB"], 峰值私有MiB=game["privateMiB"],
                         GPU峰值百分比=game["gpuPeak"] or "未获取"))
    if len(builds)!=1 or sorted(row["关卡"] for row in rows)!=[2054,2067,2126]:
        raise ValueError("缺关、重复或混用构建")
    rows.sort(key=lambda row:row["关卡"])
    with (folder/"summary.csv").open("w",encoding="utf-8-sig",newline="") as f:
        writer = csv.DictWriter(f,fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print("关卡  整局FPS  1%low  清怪>100ms/分钟  进场ms")
    for row in rows:
        print("{关卡}  {FPS:7.2f}  {low1:5.2f}  {每分钟超100ms:15.2f}  {进场ms:6}".format(**row))


if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("folder",type=Path)
    parser.add_argument("--extract",type=Path)
    parser.add_argument("--group",default="local")
    args=parser.parse_args()
    if args.extract:
        from_log(args.extract,args.folder,args.group)
    rows = []
    for path in sorted(args.folder.glob("run-*.json.gz")):
        rows.extend(summarize(json.loads(gzip.decompress(path.read_bytes()))))
    if not rows:
        raise SystemExit("缺少数据目录")
    writer = csv.DictWriter(sys.stdout,fieldnames=list(rows[0]),lineterminator="\n")
    writer.writeheader()
    writer.writerows(rows)
