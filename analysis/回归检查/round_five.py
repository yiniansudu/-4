"""Fifth round only. Never attach to an interactive desktop."""
import shutil, sys, uuid, traceback
from pathlib import Path

import run
from background_desktop import PREFIX, thread_desktop, run_on_private_desktop

LEVELS = [2003, 2052, 2061, 90001]
SHOPS = [0,1,2,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]


def seed(f):
    d=f[0]["data"]
    d["p1"]["level"]=80
    d["copyHistory"].extend(dict(id=i,num=n,level=1) for i,n in
                            [(2003,1),(2052,2),(2061,2),(90001,10),(2002,1),(2014,1),(2022,1)])
    d["itemsBag"]["items"]=[dict(id=i,count=n) for i,n in
                             [(143200009,1659),(143200012,90),(143200001,320),(143300007,36)]]
    d.update(arenaCoin=10000,yuanxiaoCoin=5400,xinYuanBi=700,beiKe=323)
    d.setdefault("composeSeed",{})["points"]=80
    d.setdefault("integralActivity",{})["integral"]=500
    d["baoQuan"]=900
    d["shopBuyNum"]={"13007":1,"20001":1}


def probe(t,label,shops=None,expired=0,buy=0):
    return [t,"r3-xumi",label,LEVELS,shops or [],expired,buy]


def exercise(report, mode):
    launcher=run.prepare()
    if ":" in mode:
        mode,build=mode.split(":")
        assert build.replace("-","").isdigit()
        source,=(run.PROJECT/"analysis/AS3Project/builds"/build).glob("game-*.swf")
        game,digest=source.name,run.sha(source)
        assert digest.startswith(game[5:-4])
        shutil.copy2(source,run.APP/game)
    elif mode=="base":
        game="game-3b87952a07e850e2.swf"
        import subprocess
        archived=run.PROJECT/"analysis/AS3Project/builds/20261227-before-round5"/game
        if archived.is_file():
            shutil.copy2(archived,run.APP/game)
        else:
            (run.APP/game).write_bytes(subprocess.check_output(
                ["git","show",f"8ab0db11:造梦西游4/{game}"],cwd=run.PROJECT))
        digest=run.sha(run.APP/game)
        assert digest=="3b87952a07e850e2ee2fa96d70ac0c03791281dea71271253711ee2c257b3c90"
    else:
        game,digest=run.copy_build(launcher,"stable" if mode in ("stable-window","hd-hold-stable") else "explore")
    report.update(game=game,sha256=digest,sessions=[])
    name=run.profile(seed)

    def play(steps):
        d=run.native(game,name,run.BASE+steps)
        report["sessions"].append(d.name)
        assert run.load(d/"process.json")["exit"]==0 and run.result_ok(d),d
        return d

    start=[probe(12000,"start",SHOPS,120)]
    if mode=="base":
        d=play(start+[[12800,"notify","cmdCreateBattle",2003],probe(17300,"blocked"),[17700,"shot"],[18100,"exit"]])
        initial=run.get_obs(d,"start")
        report["catalog"]={k:len(v) for k,v in initial["catalog"].items()}
        assert not initial["expired"] and all(not row[3] for row in initial["gates"])
        return
    if mode=="dungeons":
        for repeat in range(2):
            steps=start+[run.click(13200,"btn_sj"),run.click(15900,"st2"),[22500,"shot"]]
            t=23600
            expected=[]
            for i in ([2003,2003,2052,2052,2061,2061] if not repeat else [2003,2052,2061]):
                key="battle"+str(t)
                expected.append((key,i))
                steps.extend([[t,"notify","cmdCreateBattle",i],probe(t+6000,key),[t+6200,"shot"],
                              [t+6650,"key","keyUp",13],probe(t+11900,key+"-out")])
                t+=12500
            d=play(steps+[[t,"exit"]])
            initial=run.get_obs(d,"start")
            assert initial["expired"] and all(v[3] and v[4] for v in initial["gates"]),initial["gates"]
            for key,i in expected:
                entry=run.get_obs(d,key)
                assert not entry["town"] and entry["level"]==i,(key,entry)
                out=run.get_obs(d,key+"-out")
                assert out["town"] and out["level"]==1004,(key,out["level"])
        return
    if mode=="shops":
        steps=start+[run.click(13200,"btn_sj"),run.click(15900,"st2")]
        t=23000
        for kind,item,view,n in [(4,163300003,"ShopMidView",1),(13,193400001,"ShopShareView",2),
                                 (18,139300019,"ShopShareView",1)]:
            steps+=[[t,"notify","CMD_CREATE_SHOP",kind],[t+1900,"shot"]]
            for j in range(n):
                steps.append([t+2200+j*900,"r3-shop",f"ui{kind}-{j}",item,True,view])
            if kind==13:
                for j in range(2):
                    steps.append([t+4000+j*900,"r3-shop",f"weekly{j}",198100002,True,view])
                t+=2200
            steps+=[probe(t+3900,"after"+str(kind)),[t+4150,"shot"],[t+4500,"notify","CLOSE_SHOPMAIN"]]
            t+=5300
        orders=[(13,13007,500),(18,18001,500),(11,11001,200),(12,12011,200),
                (22,22001,200),(23,23001,200),(19,19001,200),(0,24,200),(2,2015,200),
                (2,2015,500),(20,20001,200),(20,20001,200),(20,20001,500),
                (13,13002,500),(9,9001,200),(9,9001,500)]
        for j,(kind,goods,code) in enumerate(orders):
            steps.append(probe(t,"buy"+str(j),[kind],0,goods))
            t+=700
        d=play(steps+[probe(t,"end"),[t+600,"exit"]])
        cat=run.get_obs(d,"start")["catalog"]
        report["catalog"]={k:len(v) for k,v in cat.items()}
        assert [len(cat[str(k)]) for k in SHOPS]==[33,27,25,29,7,26,5,17,37,52,17,7,11,11,26,16,
                                                    18,10,19,21,6,8,9,13,16,6,7]
        import xml.etree.ElementTree as ET
        import re
        config={int(x.findtext("id")):x for x in ET.parse(run.PROJECT/"造梦西游4/config/Shop.xml").getroot()}
        fields="changeID purchaseNum consumeSpirit consumeYB jjcMoney petjjcMoney yuanxiaoMoney baoQuan needDevote unionLevel integral bonusPoints plantPoints xinYuanBi beiKe usefulLife dungeonId".split()
        for k,rows in cat.items():
            seen=set()
            for row in rows:
                raw=config[row[0]]
                product=row[7] if k=="20" and "百变宝盒" in row[7] else row[1]
                key=(product,row[2],*(raw.findtext(f) for f in fields))
                assert key not in seen and row[2]>0 and row[7].strip(),(k,row)
                seen.add(key)
                if re.search("礼包|礼袋|礼盒|百变.*(袋|宝盒)",row[7]):
                    assert row[5:7]==[-1,-1] and row[8:]==["-1","-1"],row
        assert next(v for v in cat["13"] if v[0]==13007)[5:]==[-1,-1,"陨·少阳盘礼包","-1","-1"]
        for j,(kind,goods,code) in enumerate(orders):
            v=run.get_obs(d,"buy"+str(j)+"-response")
            assert v["code"]==code,(goods,v)
        for k in ("4-0","13-0","13-1","18-0"):
            assert run.get_obs(d,"ui"+k)["button"]=="btn_dh"
        for k in ("weekly0","weekly1"):
            assert run.get_obs(d,k)["item"]==13002 and run.get_obs(d,k)["button"]=="btn_dh"
        live=run.get_obs(d,"after18")["liveBag"]
        assert live=={"143200001":160,"163300003":1,"143200009":13,"193400001":2,
                      "143200012":45,"139300019":1},live
        again=play([probe(12700,"reload"),[13500,"exit"]])
        before=run.get_obs(d,"end")
        after=run.get_obs(again,"reload")
        for key in ("bag","stock","week","activityCoins","liveBag"):
            assert before[key]==after[key],(key,before[key],after[key])
        assert after["integral5"]==0 and any(x["itemId"]==198100002 and x["num"]==2 for x in after["week"])
        assert after["coins"]==[100,100,43000,43000],after["coins"]
        assert after["activityCoins"]==[0,0,0,0],after["activityCoins"]
        assert len(cat["20"])==21 and after["vouchers"]==0
        assert next(x for x in after["bag"] if x["id"]==196300001)["count"]==2
        assert after["stock"]["18001"]==1 and after["stock"]["13007"]==1
        assert after["stock"]["12011"]==after["stock"]["22001"]==after["stock"]["23001"]==1
        assert any(x["id"]==255000010 for x in after["equipment"]["items"])
        counts={x["id"]:x["count"] for x in after["bag"]}
        for i,n in {143200009:13,198100002:2,145300001:1,143300007:18,139300009:1,162300006:1,162300018:1,199000260:1,
                    148100010:1,105000006:1}.items():
            assert counts.get(i)==n,(i,counts)
        return
    if mode in ("geometry","stable-window","hd-hold","hd-hold-stable"):
        hold=mode.startswith("hd-hold")
        import ctypes as c, time
        from ctypes import wintypes as w
        from background_desktop import get_desktop, object_name
        if mode!="stable-window" and hasattr(launcher,"explore_descriptor"):
            # Use the same resizable AIR frame as the round-six HD entry.
            descriptor=launcher.explore_descriptor(run.APP/run.DESCRIPTOR,run.APP/"test-data")
            descriptor.replace(run.APP/run.DESCRIPTOR)
        def observe(proc,dest):
            api=launcher.api
            find=api("FindWindowW",w.HWND,w.LPCWSTR,w.LPCWSTR)
            end=time.monotonic()+40
            while not (dest/"obs-native.json").exists():
                if proc.poll()!=None or time.monotonic()>end: raise RuntimeError("AIR did not start")
                time.sleep(.05)
            source=find(None,"造梦西游4 · 探索版")
            pid=w.DWORD()
            thread=launcher.get_pid(source,c.byref(pid))
            assert source and pid.value==proc.pid and object_name(get_desktop(thread))==thread_desktop()
            from types import SimpleNamespace
            from window_bar import WindowBar
            create=api("CreateWindowExW",w.HWND,w.DWORD,w.LPCWSTR,w.LPCWSTR,w.DWORD,
                       w.INT,w.INT,w.INT,w.INT,w.HWND,w.HMENU,w.HINSTANCE,c.c_void_p)
            prop=api("SetPropW",w.BOOL,w.HWND,w.LPCWSTR,w.HANDLE)
            remove=api("RemovePropW",w.HANDLE,w.HWND,w.LPCWSTR)
            # Only dummy HWNDs stand in for Magpie and the foreign process.
            # No switches of the real foreground and no synthesized input.
            output=create(0x08000000,"STATIC","output",0x90000000,10,129,1192,749,None,None,None,None)
            other=create(0x08000000,"STATIC","other",0x90000000,105,152,420,534,None,None,None,None)
            assert output and other
            active=source
            capture=output
            mock=SimpleNamespace(pid=os.getpid(),poll=lambda:None)
            bar=WindowBar(api,source,proc,mock,lambda:capture,lambda:capture,explore=mode!="stable-window")
            try:
                bar.foreground=lambda:active
                actual_pid=bar.get_pid
                def get_pid(hwnd,out):
                    if hwnd==other:
                        c.cast(out,c.POINTER(w.DWORD))[0]=0xfffffffe
                        return 1
                    return actual_pid(hwnd,out)
                bar.get_pid=get_pid
                bar.key=lambda k:0
                bar.send_hotkey=lambda cmd:cmd==1
                report["activation"]=bar.activation
                surface=bar.surface
                if mode=="stable-window":
                    assert surface is None and prop(output,"Magpie.Windowed",1)
                    report["original"]=launcher.describe(source)
                    bar.follow()
                    assert bar.shown and not bar.restore_pending and launcher.describe(source)==report["original"]
                    return
                assert surface.resize((136,209,940,590))
                report["source"]=surface.client()
                target=(10,130,1192,748)
                assert prop(output,"Magpie.SrcHWND",source) and prop(output,"Magpie.Windowed",1)
                for prefix,values in (("Src",(136,209,1076,799)),("Dest",(10,130,1202,878))):
                    for edge,value in zip(("Left","Top","Right","Bottom"),values):
                        assert prop(output,"Magpie."+prefix+edge,value)
                def hd(label):
                    bar.follow()
                    rect=bar.bounds(output)
                    report[label]=(rect.left,bar.bounds(bar.caption).bottom,rect.right-rect.left,rect.bottom-130)
                    assert report[label]==target and bar.shown and not bar.restore_pending,report
                hd("foreground")
                active=other
                bar.move(other,None,1250,10,100,300,0x14)
                hd("outside")
                bar.move(other,None,1,1,1300,900,0x14)
                hd("covered")
                bar.move(other,None,105,152,420,534,0x14)
                bar.key=lambda k:0x8000 if k==1 else 0
                hd("held")
                assert bar.foreign_since is None and not bar.suspended
                bar.key=lambda k:0
                cursor=(80,350)  # maps to AIR (191,382) behind the foreground HWND
                def pointer(ptr):
                    pt=c.cast(ptr,c.POINTER(w.POINT))[0]
                    pt.x,pt.y=cursor
                    return True
                bar.pointer=pointer
                if hold:
                    sent=[]
                    bar.send_hotkey=lambda command: sent.append(command) or True
                    ticks=0
                    for cycle in range(4):
                        active=other
                        for cursor in ((260,350),(900,350),(1300,350)):
                            for _ in range(4):
                                hd("partialSafe")
                                assert surface.client()==report["source"] and not bar.suspended
                                ticks+=1
                                time.sleep(.05)
                        active=source
                        hd("returnSafe")
                    assert not sent and not bar.activation.get("direct") and not surface.preview
                    report["hold"]=dict(cycles=cycle+1,ticks=ticks,commands=len(sent),source=surface.client())
                    # A lost output while in the background must wait for AIR foreground.
                    active=other
                    capture=None
                    bar.show(output,0)
                    bar.follow()
                    time.sleep(.72)
                    bar.follow()
                    assert not sent and bar.restore_pending
                    active=source
                    bar.follow()
                    time.sleep(.7)
                    bar.follow()
                    assert sent==[1] and bar.restore_pending
                    capture=output
                    bar.show(output,4)
                    hd("reconnected")
                    for _ in range(24):
                        time.sleep(.05)
                        bar.follow()
                    assert bar.restore_attempts==0 and sent==[1] and surface.client()==report["source"]
                    report["afterLoss"]=sent
                    return
                hd("partial")
                time.sleep(.21)
                bar.follow()
                msg=w.MSG()
                peek=api("PeekMessageW",w.BOOL,c.POINTER(w.MSG),w.HWND,w.UINT,w.UINT,w.UINT)
                assert bar.suspended==output and peek(c.byref(msg),output,0x10,0x10,1)
                bar.show(output,0)
                capture=None
                bar.follow()
                report["direct"]=surface.client()
                assert report["direct"]==target and not bar.shown
                while not (dest/"obs-fit.json").exists():
                    if proc.poll()!=None or time.monotonic()>end: raise RuntimeError("no fitted sample")
                    time.sleep(.04)
                if hasattr(launcher,"explore_descriptor"):
                    custom=(10,130,1050,720)
                    assert surface.resize(custom) and not surface.resume(time.monotonic())
                    report["userSized"]=surface.client()
                    assert report["userSized"]==custom and surface.resize(target)
                active=source
                bar.follow()
                time.sleep(.69)
                assert surface.client()==target
                bar.follow()
                assert bar.activation.get("restoreSent") and surface.client()==report["source"]
                bar.move(output,None,40,140,1100,690,0x54)
                capture=output
                hd("restored")
                assert surface.preview is None
                # Exercise the actual caption command. Model only the compositor response.
                commands=[]
                def switch(command):
                    commands.append(command)
                    if command:
                        assert prop(output,"Magpie.Windowed",1)
                    else:
                        assert remove(output,"Magpie.Windowed")
                    return True
                bar.send_hotkey=switch
                bar.focus=lambda hwnd: hwnd==source
                send=api("SendMessageW",c.c_ssize_t,w.HWND,w.UINT,w.WPARAM,w.LPARAM)
                send(bar.caption,0x112,0xF030,0)
                assert commands==[0]
                bar.follow()
                assert bar.full and bar.shown
                bar.on_message(bar.caption,0x00A5,0,0)
                assert not bar.shown
                bar.key=lambda k:0x8000 if k==0x79 else 0
                bar.follow()
                report["toolbar"]=bar.shown
                assert bar.shown
                send(bar.caption,0x112,0xF030,0)
                bar.follow()
                assert commands==[0,1] and not bar.full and bar.shown
                report["captionCommands"]=commands
            finally:
                bar.dispose()
                bar.destroy(output)
                bar.destroy(other)
        import os
        os.environ["__COMPAT_LAYER"]="HIGHDPIAWARE"
        last=20500 if hold else 17800
        d=run.native(game,name,run.BASE+[probe(13000,"native"),probe(15400,"fit"),probe(last,"restored"),
                                         [last+400,"exit"]],observer=observe)
        samples=[run.get_obs(d,k) for k in ("native","fit","restored")]
        report.update(session=d.name,result=run.result_ok(d),stage=[v["stageSize"] for v in samples],
                      world=[v["world"] for v in samples])
        assert report["result"] and run.load(d/"process.json")["exit"]==0
        if mode=="stable-window" or hold:
            assert all(v[1:3]==[940,590] for v in report["stage"]) and all(v and v==report["world"][0] for v in report["world"])
            return
        assert [v[1:3] for v in report["stage"]]==[[940,590],[1192,748],[940,590]]
        a,b,z=report["world"]
        assert len(a)==3 and a==z and all(abs(x*748/590-y)<.2 for x,y in zip(a,b))
        return
    raise ValueError(mode)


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
            run.dump(run.SANDBOX/"reports"/(name+"-r5.json"),report)
        return 0
    name=PREFIX+uuid.uuid4().hex
    with run.run_lock():
        run.scratch_inventory()
        protected=run.protected_paths()
        path=run.SANDBOX/"reports"/(name+"-r5.json")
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
