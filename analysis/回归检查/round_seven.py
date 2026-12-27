"""Round seven only, anonymous saves and private desktop."""
import shutil, sys, uuid, traceback
from pathlib import Path
import run
from background_desktop import PREFIX, thread_desktop, run_on_private_desktop


import xml.etree.ElementTree as ET
import copy
from round_four import pet_seed


def seed(f):
    pet_seed(f)
    d=f[0]["data"]
    d["p1"]["level"]=100
    for animal,config,i in [(d["petList"]["pets"][0],"Pet",2000100),(d["horseList"]["horses"][0],"Horse",1000400)]:
        row=ET.parse(run.APP/("config/"+config+".xml")).find(f".//RECORD[id='{i}']")
        for key in row:
            v=key.text or ""
            animal[key.tag]=int(v) if v.lstrip("-").isdigit() else v
        for key in ("hpQualification","defQualification","atkQualification"):
            animal[key]=int(animal[key].split(";")[0])
        animal.update(level=1,exp=0,fightSkills=[],status=0,equipments={})
    d["petList"]["pets"][0].update(entityId="pet-r7",capacity=2,wakan=2,bone=2,fosterList=[40,0,0])
    d["horseList"]["horses"][0].update(entityId="horse-r7")
    d["itemsBag"]["items"]=[dict(id=i,count=8) for i in (135200001,159200001,137100001,158100001,161200001,167300001,163300001,137300004,137100002,169100001,163300002,163300004)]


def mature(f):
    seed(f)
    d=f[0]["data"]
    p=d["petList"]["pets"][0]
    h=d["horseList"]["horses"][0]
    p.update(level=80,capacity=4,fosters=[2,2,2],lock=1,newName="测试鼠",
             fightSkills=[dict(skillId=8100110,type="atk",level=1)])
    h.update(level=80,lock=1,newName="测试熊")
    for i in range(2):
        d["equipsBag"]["items"].extend([
            dict(id=211121001,part="armet",entityId="hat"+str(i),itemType="equipment",reHP=52+10*i),
            dict(id=213111001,part="saddle",entityId="pad"+str(i),itemType="equipment",reHP=21+10*i)])
    for i in range(2):
        monkey=copy.deepcopy(p)
        monkey.update(id=2000510,entityId=f"monkey{i}",fightSkills=[dict(skillId=8101320,type="atk",level=2)])
        d["petList"]["pets"].append(monkey)



def snap(t,label,action=""):
    return [t,"r3-animal",label,action]


def req(t,label,route,**params):
    return snap(t,label,"request")+[route,params]


def exercise(report, mode, launcher=None, version="explore"):
    if mode=="baseline":
        version="stable"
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
    if mode=="baseline" and game!="game-fa0875e046a5a5d3.swf":
        raise RuntimeError("基线必须使用第六轮正式构建 fa0875e046a5a5d3")
    report.update(game=game,sha256=digest,sessions=[])
    name=run.profile(seed)

    def play(steps):
        d=run.native(game,name,run.BASE+steps)
        report["sessions"].append(d.name)
        assert run.load(d/"process.json")["exit"]==0 and run.result_ok(d),d
        return d

    pet="pet-r7"
    horse="horse-r7"
    if mode in ("battle","final"):
        def combat(f):
            mature(f)
            d=f[0]["data"]
            d["petList"]["pets"][0].update(status=1)
            d["horseList"]["horses"][0].update(status=1,fightSkills=[dict(skillId=3100800,type="atk",level=2)])
        name=run.profile(combat)
        d=play([run.click(11300,"s2"),snap(18200,"ready","battle"),
                [19000,"key","keyDown",90],[19200,"key","keyUp",90],[21400,"shot"],
                snap(21800,"mounted","battle"),[22400,"exit"]])
        report["combat"]=[run.get_obs(d,key)["camp"] for key in ("ready","mounted")]
        ready,mounted=report["combat"]
        assert any(x.get("kind")=="models.vo::UserVO" for x in ready)
        for actors in (ready,mounted):
            assert any(x.get("id")==2000100 and x["skills"].get("8100110")==1 for x in actors)
        assert any(x.get("id")==1000400 and x["skills"].get("3100800")==2 for x in mounted)
        if mode=="battle": return
    if mode=="evolve" or mode=="final":
        name=run.profile(mature)
        actions=[
            ("fight","fightPet",dict(entityId=pet,pNum=1)),
            ("ride","rideHorse",dict(entityId=horse,pNum=1)),
            ("bad","equipPet",dict(pEntityId="missing",eEntityId="hat0")),
            ("hat","equipPet",dict(pEntityId=pet,eEntityId="hat0")),
            ("pad","equipHorse",dict(hEntityId=horse,eEntityId="pad0")),
            ("hat2","equipPet",dict(pEntityId=pet,eEntityId="hat1")),
            ("pad2","equipHorse",dict(hEntityId=horse,eEntityId="pad1")),
            ("unlock","learnHorseSkill",dict(entityId=horse,num=1)),
            ("dup","learnHorseSkill",dict(entityId=horse,num=1)),
            ("pup","upgradeHorseSkill",dict(entityId=pet,skillId=8100110)),
            ("hup","upgradeHorseSkill",dict(entityId=horse,skillId=3100800)),
            ("young","petEvolution",dict(entityId=pet)),
            ("wrong","usePetProp",dict(entityId=pet,itemId=163300002)),
            ("stone","usePetProp",dict(entityId=pet,itemId=163300001)),
            ("super","petSpecialEvolution",dict(entityId=pet)),
            ("ultimate","learnPetSpecialSkill",dict(entityId=pet)),
            ("advance","horseSpecialEvolution",dict(entityId=horse,ticket=0)),
            ("hSpecial","learnHorseSpecialSkill",dict(entityId=horse)),
            ("fire","usePetProp",dict(entityId="monkey0",itemId=163300004)),
            ("light","usePetProp",dict(entityId="monkey1",itemId=163300002))]
        d=play([snap(11000,"init")]+[req(11400+450*i,k,route,**args) for i,(k,route,args) in enumerate(actions)]
               +[snap(20500,"end"),[20800,"notify","CMD_CREATE_PET"],[23000,"shot"],[23400,"exit"]])
        obs=lambda k:run.get_obs(d,k)
        report["codes"]={k:obs(k+"-reply")["code"] for k,_,_ in actions}
        report["stats"]=[obs(k)["stats"] for k in ("init","pad","hat2","pad2","unlock","end")]
        assert report["codes"]=={k:500 if k in ("bad","dup","wrong") else 200 for k,_,_ in actions}
        end=obs("end")
        assert [x["id"] for x in end["pets"]]==[2000130,2000520,2000530]
        assert [x["fightSkills"][0]["skillId"] for x in end["pets"]]==[8100140,8101330,8101630]
        p=end["pets"][0]
        h=end["horses"][0]
        assert h["id"]==1003000 and 670<=h["hpQualification"]<=870
        assert p["fightSkills"][1]["skillId"]==8500130
        assert h["fightSkills"][1]["skillId"]==3108200
        for x in [p,h]:
            assert x["lock"]==x["status"]==1 and x["fightSkills"][0]["level"]==2
        assert p["equipments"]["armet"]["entityId"]=="hat1" and h["equipments"]["saddle"]["entityId"]=="pad1"
        a,b,c1,e,g,z=report["stats"]
        assert [b[0]-a[0],c1[1]-a[1],e[0]-a[0],g[1]-a[1]]==[52,21,62,31]
        assert z[3:]==[2000130,1003000]
        counts={x["id"]:x["count"] for x in end["items"]}
        for i in [137100001,137100002,169100001,163300002,163300004,163300001,137300004]:
            assert counts[i]==(4 if i==137300004 else 6 if i==163300001 else 7),counts
        again=play([snap(11100,"reload"),req(11400,"off","unEquipPet",pEntityId=pet,part="armet"),
                    req(12000,"off2","unEquipHorse",hEntityId=horse,part="saddle"),
                    req(12600,"rest","restPet",entityId=pet,pNum=1),req(13200,"down","downHorse",entityId=horse,pNum=1),
                    snap(13900,"out"),[14400,"exit"]])
        reload=run.get_obs(again,"reload")
        out=run.get_obs(again,"out")
        report["reload"]=[reload["stats"],out["stats"]]
        assert reload["stats"]==z
        for key in ["pets","horses","items"]:
            assert reload[key]==end[key],key
        assert z[0]-out["stats"][0]==62 and z[1]-out["stats"][1]==31
        assert out["pets"][0]["status"]==out["horses"][0]["status"]==0
        assert all(sum(y["entityId"]==x for y in out["equips"])==1 for x in ("pad0","pad1","hat0","hat1"))
        if mode=="evolve": return
        name=run.profile(seed)
    d=play([snap(11100,"start"),snap(11500,"boundary","boundary"),snap(11900,"roll","roll"),
            req(12400,"learn","learnHorseSkill",entityId=horse,num=1) if mode=="baseline" else
            req(12400,"tooYoung","petEvolution",entityId=pet),
            req(13000,"fruit","usePetProp",entityId=pet,itemId=161200001),
            snap(13900,"after"),[14200,"exit"]])
    b=run.get_obs(d,"boundary")
    a=run.get_obs(d,"after")
    rolls=run.get_obs(d,"roll")
    report["boundary"]=[b["pets"][0]["level"],b["horses"][0]["level"]]
    report["rolls"]=[sum(bool(x[1]) for x in rolls[k]) for k in ("petRolls","horseRolls")]
    label="learn" if mode=="baseline" else "tooYoung"
    report["manual" if mode=="baseline" else label]=run.get_obs(d,label+"-reply")["code"]
    report["herb"]=next(x["count"] for x in a["items"] if x["id"]==137100001)
    report["capacity"]=a["pets"][0]["capacity"]
    if mode=="baseline":
        assert report["boundary"]==[1,1] and report["rolls"]==[0,0]
        assert report["manual"]==200 and report["herb"]==8
        return
    assert report["boundary"]==[2,2] and min(report["rolls"])>0
    assert report["tooYoung"]==500 and 1<=report["capacity"]<=4
    for k,valid in [("petRolls",{8100110}),("horseRolls",{3100800,3100900})]:
        for level,skills in rolls[k]:
            ids=[v["skillId"] for v in skills]
            assert 2<level<=100 and len(ids)==len(set(ids)) and set(ids)<=valid
    def hungry(f):
        seed(f)
        d=f[0]["data"]
        p=d["petList"]["pets"][0]
        pet_row=ET.parse(run.APP/"config/Pet.xml").find(".//RECORD[id='2000100']")
        native=(pet_row.findtext("skillId") or "").split(",")
        skill_rows=ET.parse(run.APP/"config/PetSkill.xml").getroot().findall("RECORD")
        learnable=[]
        for row in skill_rows:
            skill_id=int(row.findtext("id") or 0)
            if skill_id>0 and (row.findtext("type")=="1" or str(skill_id) in native):
                if skill_id not in [x["skillId"] for x in learnable]:
                    learnable.append({"skillId":skill_id,"type":"passive" if row.findtext("type")=="1" else "atk","level":1})
        aoyi=int(pet_row.findtext("aoyiSkill") or 0)
        if aoyi>0 and aoyi not in [x["skillId"] for x in learnable]:
            learnable.append({"skillId":aoyi,"type":"atk","level":1})
        if len(learnable)<2:
            raise AssertionError("宠物可学技能池配置不足以建立上限样例")
        d["r7LearnablePool"]=[x["skillId"] for x in learnable]
        p.update(capacity=4,fightSkills=learnable[:-1])
    name=run.profile(hungry)
    d=play([snap(11100,"before"),req(11500,"full","usePetProp",entityId=pet,itemId=158100001),
            req(12000,"train","usePetProp",entityId=pet,itemId=167300001),
            req(12500,"fruit","usePetProp",entityId=pet,itemId=158100001),
            req(13000,"again","usePetProp",entityId=pet,itemId=158100001),
            req(13500,"xp","usePetProp",entityId=pet,itemId=159200001),
            req(14000,"hx","useHorseProp",entityId=horse,itemId=135200001),
            [14500,"shot"],snap(15000,"after"),[15400,"notify","CMD_CREATE_PET"],
            [17900,"r3-probe","slots",""],[18200,"shot"],[18500,"exit"]])
    report["feed"]=[run.get_obs(d,k+"-reply")["code"] for k in ("full","train","fruit","again","xp","hx")]
    # The post-R6 rule lets this pet learn its complete configured pool. Seed
    # all but one allowed skill, verify the last succeeds, and then verify the
    # next enlightenment is rejected without granting a foreign skill.
    pet_row=ET.parse(run.APP/"config/Pet.xml").find(".//RECORD[id='2000100']")
    native=(pet_row.findtext("skillId") or "").split(",")
    pool={int(x.findtext("id")) for x in ET.parse(run.APP/"config/PetSkill.xml").getroot().findall("RECORD")
          if x.findtext("type")=="1" or x.findtext("id") in native}
    aoyi=int(pet_row.findtext("aoyiSkill") or 0)
    if aoyi>0: pool.add(aoyi)
    max_skill_count=len(pool)
    assert report["feed"]==[200,200,500,500,200,200]
    after=run.get_obs(d,"after")
    assert after["stats"][2]==5 and len(after["pets"][0]["fightSkills"])==max_skill_count
    assert run.get_obs(d,"before")["stats"][2]==4
    assert {int(x["skillId"]) for x in after["pets"][0]["fightSkills"]}==pool
    assert next(x["count"] for x in after["items"] if x["id"]==158100001)==7
    assert all(next(x["count"] for x in after["items"] if x["id"]==i)==7 for i in (167300001,159200001,135200001))
    slots=run.get_obs(d,"slots")["skills"]
    assert len(slots)==max_skill_count and sum(s[1] for s in slots)==0 and sum(bool(s[0]) for s in slots)==max_skill_count
    report["levels"]=[after[k][0]["level"] for k in ("pets","horses")]
    assert min(report["levels"])>2
    again=play([snap(11200,"restart"),[11700,"notify","CMD_CREATE_HORSE"],[13900,"shot"],[14300,"exit"]])
    restarted=run.get_obs(again,"restart")
    for key in ["pets","horses","items"]:
        assert restarted[key]==after[key],key
    report["horseSkills"]=restarted["horses"][0]["fightSkills"]
    assert len(report["horseSkills"])==2
    assert {i["skillId"] for _,xs in rolls["horseRolls"] for i in xs}=={3100800,3100900}
    assert all(i["skillId"] in (3100800,3100900) for i in report["horseSkills"])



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
            run.dump(run.SANDBOX/"reports"/(name+"-r7.json"),report)
        return 0
    name=PREFIX+uuid.uuid4().hex
    with run.run_lock():
        run.scratch_inventory()
        protected=run.protected_paths()
        path=run.SANDBOX/"reports"/(name+"-r7.json")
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
