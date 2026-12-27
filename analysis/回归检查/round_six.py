"""Round six only, anonymous saves and private desktop."""
import shutil, sys, uuid, traceback, time
from pathlib import Path
import run
from background_desktop import PREFIX, thread_desktop, run_on_private_desktop


def seed(f):
    d=f[0]["data"]
    d["p1"]["level"]=80
    d["copyHistory"].append(dict(id=22,num=1,level=1))
    orig=d["featherBag"]["items"][0]
    d["featherBag"]["items"]=[dict(orig,id=690000001+i*1000000,quality=i,entityId="feather-123")
                              for i in [1,2,3,4]*15+[6,7,1]]
    d["itemsBag"]["items"]=[dict(id=172300001,count=500)]
    d.pop("WareHouse",None)


def windows(report,launcher,name,version):
    from background_desktop import get_desktop, object_name
    import ctypes as c
    from ctypes import wintypes as w
    api=launcher.api
    launcher.existing_magpie=lambda:True
    save=launcher.write_json
    style=api("GetWindowLongW",w.LONG,w.HWND,c.c_int)
    show=api("ShowWindowAsync",w.BOOL,w.HWND,c.c_int)
    iconic=api("IsIconic",w.BOOL,w.HWND)
    zoomed=api("IsZoomed",w.BOOL,w.HWND)
    for mode in ("native","hd"):
        data=report[mode]={}
        def observe(path,state):
            save(path,state)
            if data or "source" not in state or (mode=="hd" and "hd_warning" not in state):
                return
            h=launcher.find_window(launcher.SOURCE_CLASS,launcher.SOURCE_TITLE)
            pid=w.DWORD()
            th=launcher.get_pid(h,c.byref(pid))
            assert h and pid.value==state["source"]["pid"] and object_name(get_desktop(th))==thread_desktop()
            data.update(session=path.parent.name,resize=bool(style(h,-16)&0x40000),
                        maximize=bool(style(h,-16)&0x10000))
            def rect(key):
                v=launcher.describe(h)
                data[key]=[v[k] for k in ("left","top","width","height")]
            rect("start")
            if report["game"]==run.LEGACY_GAME:
                assert not data["resize"] and not data["maximize"]
                return
            assert data["resize"] and data["maximize"]
            assert data["start"][2:]==([940,590] if mode=="native" else [1192,749])
            end=time.monotonic()+35
            while not (path.parent/"obs-start.json").exists():
                assert time.monotonic()<end
                time.sleep(.05)
            r=w.RECT()
            assert launcher.outer_rect(h,c.byref(r))
            a,b,x,y=data["start"]
            assert launcher.set_window_pos(h,None,r.left,r.top,r.right-r.left+1070-x,r.bottom-r.top+730-y,0x14)
            time.sleep(1.5)
            rect("sized")
            assert data["sized"]==[a,b,1070,730]
            for action,label in [(3,"max"),(9,"restore"),(6,"min"),(9,"normal")]:
                show(h,action)
                time.sleep(1.25)
                rect(label)
                assert bool(iconic(h))==(action==6) and bool(zoomed(h))==(action==3)
                if action==9: assert data[label]==data["sized"]
        launcher.write_json=observe
        d=launcher.run(mode,run.SANDBOX,run.DESCRIPTOR,name,run.BASE+[[t,"r3-xumi",label,[],[]] for t,label in
            [(11900,"start"),(12900,"size"),(14200,"max"),(18100,"normal")]]+[[19800,"exit"]],version)
        data["world"]=[run.get_obs(d,k)["world"] for k in ("start","size","max","normal")]
        if report["game"]!=run.LEGACY_GAME:
            for key,world in zip(("start","sized","max","normal"),data["world"]):
                width,height=data[key][2:]
                stage=run.get_obs(d,{"sized":"size"}.get(key,key))["stageSize"][:3]
                assert stage==["noScale",width,height],(key,stage,width,height)
                ratio=min(width/940,height/590)
                expected=[858.3*ratio+int((width-940*ratio)/2),20*ratio+int((height-590*ratio)/2),81*ratio]
                assert len(world)==3 and all(abs(x-y)<1.1 for x,y in zip(expected,world)),(key,world,expected)
        report["sessions"].append(d.name)
        assert data and run.result_ok(d) and run.load(d/"explorer-display.json")["game_exit"]==0


def exercise(report, mode, launcher=None, version="explore"):
    if mode=="stable": version="stable"
    launcher=launcher or run.prepare()
    if ":" in mode:
        mode,build=mode.split(":")
        assert build.replace("-","").isdigit()
        source,=(run.PROJECT/"analysis/AS3Project/builds"/build).glob("game-*.swf")
        game,digest=source.name,run.sha(source)
        assert digest.startswith(game[5:-4])
        shutil.copy2(source,run.APP/game)
        cs=run.SANDBOX/"Start-Game.cs"
        old=launcher.selected_build(run.SANDBOX,"explore")
        cs.write_bytes(cs.read_bytes().replace(old.encode(),game.encode()))
    else:
        game,digest=run.copy_build(launcher,version)
    report.update(game=game,sha256=digest,sessions=[])
    name=run.profile(seed)

    def play(steps):
        d=run.native(game,name,run.BASE+steps)
        report["sessions"].append(d.name)
        assert run.load(d/"process.json")["exit"]==0 and run.result_ok(d),d
        return d

    def snap(t,label,action="",value=0):
        return [t,"r3-six",label,action,value]
    if mode in ("windows","stable"):
        windows(report,launcher,name,version)
    elif mode=="cave":
        d=play([[12000,"notify","cmdCreateBattle",23],[18200,"shot"],[22000,"shot"],[22900,"exit"]])
        # Compare the five glyphs against manually verified stage captures.
        out=read_glyphs(d)
        report["glyphs"]=out.decode("ascii").split()
        assert report["glyphs"]==["D33C2DD20EF564C4CB615E5E26E04A080B76CF5F9440C895A033A9AF24CDD9D2"]*2
    elif mode in ("store","full"):
        if mode=="full":
            import xml.etree.ElementTree as ET
            props=ET.parse(run.APP/"config/Prop.xml").getroot()
            # Only offline items with a shipped icon. The catalog includes unreleased items.
            resources={x.findtext("resourcesId"):x.findtext("normal") for x in
                       ET.parse(run.APP/"config/Resource.xml").getroot()}
            icons={x.name for x in (run.APP/"assets/icon/prop").glob("*.png")}
            ids=[int(x.findtext("id")) for x in props if x.findtext("id").startswith("1")
                 and x.findtext("id")!="172300001" and resources.get(x.findtext("resourceId")) in icons]
            assert len(set(ids[:2500]))==2500
            hits={int(x.findtext("id")) for x in props if "羽枝" in x.findtext("name")
                  and int(x.findtext("id")) in ids[:2499]}
            def crowded(f):
                seed(f)
                d=f[0]["data"]
                d["WareHouse"]=dict(itemCount=300,items=[dict(id=i,count=3) for i in ids[:2499]])
                d["itemsBag"]["items"].append(dict(id=ids[2499],count=7))
            name=run.profile(crowded)
        start=[[11600,"notify","CMD_CREATE_WAREHOUSE"]]
        put=172300001
        steps=start+[snap(14300,"initial"),snap(14700,"last","jump",100),[15400,"shot"],
                     snap(15800,"deposit","put",put),snap(16800,"stored"),
                     snap(17100,"named","search","羽枝"),[17900,"shot"],snap(18100,"found"),
                     snap(18500,"take","take",put),snap(19300,"taken"),snap(19600,"again","put",put),
                     snap(20500,"number","search",str(put)),snap(21100,"id"),
                     snap(21400,"none","search","不存在的道具"),snap(21800,"cleared","clear"),
                     [22500,"shot"]]
        if mode=="full":
            steps+=[snap(23000,"overflow","put",ids[2499]),snap(23900,"rejected"),
                    snap(24300,"many","search","1"),snap(24900,"second","page",2)]
        d=play(steps+[[25500,"exit"]])
        again=play(start+[snap(14600,"reload","jump",100),snap(15200,"specific","search",str(put)),
                          snap(16100,"final"),[16500,"exit"]])
        obs=lambda k:run.get_obs(again if k in ("reload","final") else d,k)
        n=2499 if mode=="full" else 0
        for k,amount in (("initial",0),("stored",500),("found",500),("taken",0),("id",500),("reload",500),("final",500)):
            v=obs(k)
            assert v["capacity"]==2500 and v["used"]==v["count"]==n+bool(amount),(k,v)
            assert v["inventory"]==v["saved"]==[amount,500-amount],(k,v)
        assert all(obs(k)["delivered"] for k in ("deposit","take","again"))
        assert all(obs(k)["page"]==100 for k in ("last","cleared","reload"))
        hits=hits if mode=="full" else set()
        assert not obs("none")["cells"] and {x[0] for x in obs("taken")["cells"]}==hits
        assert {x[0] for x in obs("found")["cells"]}==hits|{put}
        assert all([x[0] for x in obs(k)["cells"]]==[put] for k in ("id","final"))
        if mode=="full":
            assert len(obs("last")["cells"])==24 and len(obs("reload")["cells"])==25
            assert obs("overflow")["delivered"] and obs("rejected")["count"]==2500
            saved=run.load(run.APP/"test-data"/(name+".json"))[0]["data"]
            assert {x["id"]:x["count"] for x in saved["itemsBag"]["items"]}=={ids[2499]:7}
            assert {x["id"]:x["count"] for x in saved["WareHouse"]["items"]}=={put:500,**{i:3 for i in ids[:2499]}}
            assert obs("second")["page"]==2 and len(obs("second")["cells"])==25
        report.update(capacity=2500,used=n+1,last=len(obs("reload")["cells"]),saved=obs("final")["saved"])
    elif mode=="grant":
        def small(f):
            seed(f)
            d=f[0]["data"]
            d["featherBag"]["items"]=d["featherBag"]["items"][:15]
            d["itemsBag"]["items"].append(dict(id=199000142,count=1))
        name=run.profile(small)
        start=[[11500,"notify","CMD_CREATE_WING"]]
        d=play(start+[snap(14100,"receive","grant"),snap(15600,"next","page",2),
               [16400,"shot"],[16800,"r3-probe","issued"],[17600,"exit"]])
        again=play(start+[snap(14100,"next","page",2),[14900,"r3-probe","issued"],[15600,"exit"]])
        v=run.get_obs(d,"receive")
        assert len(v["cells"])==15 and not v["full"] and v["capacity"]>=16
        ids={x["entityId"] for x in run.get_obs(d,"granted")}
        assert len(ids)==2
        expected=set(run.get_obs(d,"issued")["live"])
        for folder in (d,again):
            obs=run.get_obs(folder,"next")
            items=run.get_obs(folder,"issued")
            assert obs["page"]==2 and len(obs["cells"])==2
            assert len(expected)==17 and ids<=expected and expected==set(items["live"])=={x["entityId"] for x in items["feathers"]}
        report.update(received=len(ids),total=len(expected))
    elif mode=="wing":
        start=[ [11400,"notify","CMD_CREATE_WING"] ]
        d=play(start+[[13900,"r3-probe","original"],snap(14200,"first"),snap(14500,"last","page",5),
               [15200,"shot"],snap(15500,"one","single"),[16500,"r3-probe","middle"],
               run.nth(17100,"modules.wing::WingModule","btn_yjcj"),
               [18500,"r3-probe","batch","batch",[1,2,3,4]],snap(20000,"final"),[20200,"shot"],
               [20600,"r3-probe","after"],[21200,"r3-probe","empty","request","oneKeyDisassembledFeather",{"qualitys":[1,2,3,4]}],
               [21800,"exit"]])
        obs=lambda k:run.get_obs(d,k)
        ids=obs("original")["live"]
        assert len(set(ids))==len(ids)==63 and ids.count("feather-123")==1
        assert len(obs("first")["cells"])==15 and obs("last")["page"]==5 and len(obs("last")["cells"])==3
        assert all(x[2] for x in obs("one")["cells"])
        assert set(obs("middle")["live"])==set(ids)-{obs("one")["single"]} and obs("middle")["material"]==501
        assert obs("batch")["selected"]==[1,2,3,4] and obs("empty-reply")["code"]==500
        assert obs("final")["page"]==1 and len(obs("final")["cells"])==2
        keep=obs("after")["live"]
        assert len(keep)==2
        again=play(start+[[14000,"r3-probe","protected","request","disassembledFeather",{"eId":keep[0]}],
                         [15000,"r3-probe","reload"],snap(15500,"end"),[16200,"exit"]])
        assert run.get_obs(again,"protected-reply")["code"]==500
        for v in (obs("after"),run.get_obs(again,"reload")):
            assert v["live"]==keep and {f["quality"] for f in v["feathers"]}=={6,7}
            assert set(keep)=={f["entityId"] for f in v["feathers"]} and v["material"]==726
        assert run.get_obs(again,"end")["cells"]==obs("final")["cells"]
        report.update(entities=len(ids),kept=keep,material=[500,501,726])
    else:
        raise ValueError(mode)


def read_glyphs(d):
    import subprocess
    script=(run.HERE/"check_cave.ps1").read_text("utf8")
    command="& {"+script+"} (Resolve-Path 18200.png).Path (Resolve-Path 22000.png).Path"
    return subprocess.check_output(["powershell.exe","-NoProfile","-NonInteractive","-Command",command],
                                   cwd=d,creationflags=subprocess.CREATE_NO_WINDOW,timeout=30)


def round_six(result, launcher):
    if not thread_desktop().startswith(PREFIX):
        raise RuntimeError("必须使用私有桌面")
    for mode in ("wing","grant","cave","store","full","windows"):
        case="R6-"+mode.upper()
        if not result.should(case):
            continue
        data={"sessions":[]}
        original=launcher.write_json,launcher.existing_magpie
        def check():
            try:
                exercise(data,mode,launcher,result.variant)
                assert data["game"]==result.game
                return {k:v for k,v in data.items() if k!="sessions"}
            finally:
                launcher.write_json,launcher.existing_magpie=original
        try:
            result.add(case,check)
        except (OSError,RuntimeError,run.subprocess.SubprocessError) as exc:
            result.blocked([case],str(exc))
        result.rows[case]["会话"]=data["sessions"]


def main():
    mode=sys.argv[1]
    if len(sys.argv)==3:
        name=sys.argv[2]
        if not name.startswith(PREFIX) or thread_desktop()!=name:
            raise RuntimeError("非本次私有桌面")
        report=dict(desktop=name,mode=mode)
        try:
            exercise(report,mode)
        except Exception:
            report["error"]=traceback.format_exc()
            return 1
        finally:
            run.dump(run.SANDBOX/"reports"/(name+"-r6.json"),report)
        return 0
    name=PREFIX+uuid.uuid4().hex
    with run.run_lock():
        run.scratch_inventory()
        protected=run.protected_paths()
        path=run.SANDBOX/"reports"/(name+"-r6.json")
        path.parent.mkdir(parents=True,exist_ok=True)
        try:
            code=run_on_private_desktop(name,[sys.executable,"-B","-X","utf8",str(Path(__file__).resolve()),mode,name],
                                        run.HERE,deadline=540)
            report=run.load(path)
            changed=run.check_protection(report,protected)
            run.dump(path,report)
            print(path,report)
            return code or int(bool(changed))
        finally:
            run.cleanup_sandbox()


if __name__=="__main__":
    sys.exit(main())
