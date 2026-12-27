"""Behaviour checks for the exploration build. Every save is a sandbox copy."""
from run import BASE, BAG, HERE, click, get_obs, get_state, state, count, profile, native, nth, obs, load
from extra_checks import healthy
import xml.etree.ElementTree as ET


def probe(ms, label, *args):
    return [ms, "r3-probe", label, *args]


def round_four(r):
    for key, check in (("KEY", test_key), ("SHOP", test_shop), ("BOX", test_box),
                       ("SKILL", test_skill), ("FEED", test_feed), ("RESOLVE", test_resolve),
                       ("WASH", test_wash)):
        if r.should("R4-" + key):
            check(r)


def test_key(r):
    town = "viewers.container::TownMap"
    panel = "modules.systemset::SystemSetModule"
    dest = native(r.game, profile(), BASE + [click(11300, "s2"), obs(18200, "battle", town),
        probe(18800, "entry"), [19000,"key","keyUp",27], obs(20800,"open",panel),
        [21100,"shot"], [21400,"key","keyUp",27], obs(22700,"close",panel),
        [23000,"key","keyUp",67], [24700,"key","keyUp",13], [25200,"key","keyUp",27],
        obs(26000,"blocked",BAG), obs(26300,"still",town), obs(26500,"other",panel),
        [26800,"key","keyUp",67], [28500,"key","keyUp",13],
        obs(34300,"return",town), [34700,"shot"], [35200,"exit"]])

    def check():
        healthy(dest)
        values = [bool(get_obs(dest,x)) for x in ("battle","open","close","blocked","still","other","return")]
        assert values == [False,True,False,True,False,False,True], values
        return "Esc 开关设置，背包拦截两键，关闭后回车返回地图"
    r.add("R4-KEY", check, dest)


def pet_seed(seed):
    d = seed[0]["data"]
    d.update(load(HERE/"fixtures/宠物坐骑样例.json"))
    p = d["petList"]["pets"][0]
    p.update(capacity=5,bone=5,wakan=5,capacityMax=5,boneMax=5,wakanMax=5,
             fosters=[0,0,0],fosterList=[0,0,0], fightSkills=[dict(skillId=8100110,level=1,type="atk")])


def test_skill(r):
    def fox(f):
        pet_seed(f)
        p=f[0]["data"]["petList"]["pets"][0]
        p.update(id=2002011,devPetId=2002011,name="嘤嘤狐",capacity=3,
                 fightSkills=[dict(skillId=8103520,level=1,type="atk")])
    steps = BASE + [[11400,"notify","CMD_CREATE_PET"],probe(14000,"slots"),[14900,"shot"],[15500,"exit"]]
    dest, second = [native(r.game,profile(seed),steps) for seed in (pet_seed,fox)]

    def check():
        healthy(dest)
        pet_table=ET.parse(HERE.parents[1]/"造梦西游4"/"config"/"Pet.xml").getroot()
        skill_table=ET.parse(HERE.parents[1]/"造梦西游4"/"config"/"PetSkill.xml").getroot()
        skill_rows={int(row.findtext("id")):int(row.findtext("type")) for row in skill_table.findall("RECORD")}
        shared={skill_id for skill_id,skill_type in skill_rows.items() if skill_type==1}

        def eligible_count(pet_id):
            config=next(row for row in pet_table.findall("RECORD") if int(row.findtext("id"))==pet_id)
            native={int(value) for value in config.findtext("skillId").split(",") if value}
            aoyi=int(config.findtext("aoyiSkill") or 0)
            return len(native|shared|({aoyi} if aoyi>0 else set()))

        slots=get_obs(dest,"slots")["skills"]
        observed=get_obs(dest,"slots")
        assert observed["skillTableRecordCount"]==211 and observed["skillCapacity"]==eligible_count(2000100)==14,observed
        assert observed["skillPageCount"]==1 and len(slots)==14 and sum(x[1] for x in slots)==0,slots
        assert sum(x[2] and not x[0] for x in slots)==13 and any(x[0]==8100110 and x[5]>0 for x in slots),slots
        assert sum(x[6] for x in slots)==14,slots
        assert all(x[3]<=797 and x[4]<=507 for x in slots), slots
        healthy(second)
        other=get_obs(second,"slots")["skills"]
        other_obs=get_obs(second,"slots")
        assert other_obs["skillCapacity"]==eligible_count(2002011)==15 and other_obs["skillPageCount"]==1,other_obs
        assert len(other)==15 and sum(x[1] for x in other)==0,other
        assert sum(x[2] and not x[0] for x in other)==14 and any(x[0]==8103520 and x[5]>0 for x in other),other
        assert sum(x[6] for x in other)==15,other
        all_counts={eligible_count(int(row.findtext("id"))) for row in pet_table.findall("RECORD")}
        assert all_counts=={14,15,16,17},all_counts
        rules=(HERE.parents[1]/"analysis"/"AS3Project"/"src"/"modules"/"pet"/"model"/"PetSkillRules.as").read_text(encoding="utf-8")
        assert "return row.type == 1 ? type == 0 : nativeIds.indexOf(String(row.id)) >= 0;" in rules
        return f"两种宠物运行时栏位分别为 14/15，与各自技能池一致；全配置范围 14–17 格，全球技能表 211 条没有被误作单宠容量"
    r.add("R4-SKILL", check, dest, second)


def test_shop(r):
    ticket, bag = ids = [105300032,196400062]

    def seed(f):
        d=f[0]["data"]
        d["shopBuyNum"]={"6094":1}
        d["itemsBag"]["items"]=[dict(id=ticket,count=2)]

    name=profile(seed)
    dest=native(r.game,name,BASE+[[11400,"notify","CMD_CREATE_SHOP",6],probe(13300,"catalog","catalog"),
        [13800,"r3-shop","one",bag,True],[15200,"r3-shop","two",bag,True],
        [16600,"r3-shop","three",bag,True],state(17800,"end",ids),[18100,"shot"],[18700,"exit"]])
    again=native(r.game,name,BASE+[state(11800,"reload",ids),[12500,"exit"]])

    def check():
        for session,label in ((dest,"end"),(again,"reload")):
            healthy(session)
            v=get_state(session,label)
            assert [count(v,i) for i in ids]==[(0,0),(2,2)],v
        limits=get_obs(dest,"catalog")["limits"]
        assert list(map(int,limits))==[-1]*7,limits
        return "已到原限额仍可连续兑换两次，券耗尽不再发货，重启一致"
    r.add("R4-SHOP",check,dest,again)


def test_box(r):
    pets = [162300021,162300020,162300017,162300009,162300011]
    mounts = [139300023,139300022,139300021,139300020,139300012]

    def seed(f):
        f[0]["data"]["itemsBag"]["items"]=[dict(id=i,count=1) for i in (196400062,196400064)]

    panel="modules.backPack.view::SelectPropBoxView"
    dest=native(r.game,profile(seed),BASE+[click(11400,"btn_bb"),[13000,"bag-tab","btn_dj"],
        [13800,"special-open","pet",196400062],probe(15100,"pets"),[15500,"shot"],
        nth(16000,panel,"btnNext"),probe(17300,"pets2"),[17600,"shot"],nth(18100,panel,"btn_cancel"),
        [19200,"special-open","mount",196400064],probe(20600,"mounts"),[21000,"shot"],
        nth(21400,panel,"btnNext"),probe(22700,"mounts2"),[23000,"shot"],
        nth(23400,panel,"btnNext"),probe(24700,"mounts3"),[25100,"shot"],[25800,"exit"]])

    def check():
        healthy(dest)
        for label, expected in (("pets",pets),("pets2",[162300014,162300012,162300015]),
                ("mounts",mounts),("mounts2",[139300016,139300014,139300017,139300018,139300013]),
                ("mounts3",[139300011,199300004,196300055])):
            icons=get_obs(dest,label)["icons"]
            assert icons==[[i,True,1] for i in expected],(label,icons)
        return "宠物和坐骑共五页 21 项，图标、物品 ID 和数量一致"
    r.add("R4-BOX",check,dest)


def test_feed(r):
    ids=[167300001,167300002,167300003,166200001]

    def seed(f):
        pet_seed(f)
        f[0]["data"]["itemsBag"]["items"]=[dict(id=i,count=20) for i in ids]

    def more(ms,i):
        return nth(ms,"modules.pet.view::PetFosterView","btnMore",i)

    name=profile(seed)
    dest=native(r.game,name,BASE+[[11400,"notify","CMD_CREATE_PET","foster"],[13300,"shot"],
        more(13700,1),probe(15400,"running"),[15800,"shot"],state(27400,"empty",ids),
        probe(27800,"empty"),more(28400,2),probe(30400,"cancel","cancel"),
        state(30900,"cancel",ids),state(32600,"wait",ids),more(33100,3),
        nth(35100,"modules.pet::PetModule","btn_close"),state(35600,"close",ids),obs(36600,"panel","modules.pet::PetModule"),
        state(37500,"end",ids),probe(37800,"end"),[38200,"shot"],[38600,"exit"]])
    again=native(r.game,name,BASE+[state(11600,"reload",ids),probe(12000,"reload"),[12600,"exit"]])

    def check():
        healthy(dest)
        healthy(again)
        assert get_obs(dest,"running")["cancel"] and not get_obs(dest,"empty")["cancel"]
        def counts(label):
            snap=get_state(again if label=="reload" else dest,label)
            values=[count(snap,i) for i in ids]
            assert all(a==b for a,b in values),values
            return [a for a,b in values]
        assert counts("empty")==[0,20,20,20],counts("empty")
        stopped=counts("cancel")
        assert stopped==counts("wait") and 0<stopped[1]<20 and stopped[2:]==[20,20],stopped
        end=counts("end")
        assert end==counts("close")==counts("reload") and end[:2]==stopped[:2] and 0<end[2]<20 and end[3]==20,end
        assert not get_obs(dest,"panel") and not get_obs(dest,"end")["cancel"]
        for session,label in ((dest,"end"),(again,"reload")):
            p=get_obs(session,label)["pets"][0]
            assert p["fosters"][0]==2 and p["fosterList"][0]==50,p
        return f"潜力20件耗尽，取消及关窗后停止，重启库存 {end}"
    r.add("R4-FEED",check,dest,again)


def wing_seed(f):
    d=f[0]["data"]
    feather=d["featherBag"]["items"][0]
    def make(q):
        return dict(feather, id=690000001+q*1000000,quality=q,entityId=f"r4-{q}")
    d["featherBag"]["items"]=[make(q) for q in (1,2,3,4,6,7)]
    d["itemsBag"]["items"]=[dict(id=172300001,count=500)]


def test_resolve(r):
    name=profile(wing_seed)
    dest=native(r.game,name,BASE+[[11400,"notify","CMD_CREATE_WING"],probe(13700,"single","single","r4-1"),
        probe(14800,"first"),nth(15500,"modules.wing::WingModule","btn_yjcj"),[16400,"shot"],
        probe(17000,"batch","batch",[1,2,3,4]),probe(18500,"after"),[19000,"shot"],
        probe(19600,"empty","request","oneKeyDisassembledFeather",{"qualitys":[1,2,3,4]}),
        probe(20500,"invalid","request","disassembledFeather",{"eId":"r4-7"}),
        probe(21500,"end"),[22000,"exit"]])
    again=native(r.game,name,BASE+[probe(11800,"reload"),[12500,"exit"]])

    def check():
        healthy(dest)
        healthy(again)
        assert get_obs(dest,"single")["wingBag"]
        assert get_obs(dest,"batch")["selected"]==[1,2,3,4]
        for label in ("first","after","end","reload"):
            snap=get_obs(again if label=="reload" else dest,label)
            expected=sorted("r4-"+str(q) for q in ((2,3,4,6,7) if label=="first" else (6,7)))
            assert sorted(snap["live"])==sorted(x["entityId"] for x in snap["feathers"])==expected,(label,snap["live"])
            assert snap["material"]==(501 if label=="first" else 515),(label,snap["material"])
        for label in ("empty","invalid"):
            assert get_obs(dest,label+"-reply")["code"]==500
        return "普通 +1、一键 +14，空选择范围和不可分解项不扣，重启库存一致"
    r.add("R4-RESOLVE",check,dest,again)


def test_wash(r):
    def seed(f):
        wing_seed(f)
        d=f[0]["data"]
        bag=d["featherBag"]["items"]
        red=bag.pop()
        red.update(pos=1,atk=315,dodge=.06,critical=.06,backLash=16,lucky=0,guardian=0,
                   attributeDetails="atk;dodge;critical;backLash",attributeNum=3)
        blue=bag.pop(1)
        blue.update(pos=2)
        d["wingList"]["p1"][0]["featherInfo"]=[red,blue]

    name=profile(seed)

    def attempt(ms,label,q,locks):
        return probe(ms,label,"request","tryResetFeather",dict(pNum=1,wingId=600003,
            eId=f"r4-{q}",pos=1 if q==7 else 2,lockAttrArray=locks,isProp=1))

    def confirm(ms,label,replace):
        return probe(ms,label,"request","confirmResetFeather",dict(isReplace=replace))

    dest=native(r.game,name,BASE+[attempt(11400,"special",7,["backLash"]),confirm(12300,"keep",0),
        attempt(13200,"mixed",7,["atk","backLash"]),confirm(14100,"replace",1),
        attempt(15000,"ordinary",2,[]),confirm(15900,"blue",1),
        probe(17000,"end"),[17500,"exit"]])
    again=native(r.game,name,BASE+[probe(11800,"reload"),[12500,"exit"]])

    def check():
        healthy(dest)
        healthy(again)
        healthy(ui)
        healthy(reopened)
        for label in ("keepUI","swapUI"):
            lines=get_obs(ui,label)["text"]
            columns=[column.splitlines() for column in lines.strip().split("\n")]
            assert len(columns)==2 and all(len(col)==4 and "反伤: 16" in col for col in columns),lines
            assert all(len({attr.split(": ")[0] for attr in col})==4 for col in columns),lines
        before=get_obs(ui,"startUI")["wings"][0]["featherInfo"]
        assert get_obs(ui,"keptUI")["wings"][0]["featherInfo"]==before
        swapped=get_obs(ui,"swappedUI")["wings"][0]["featherInfo"]
        assert len(swapped[0]["attributeDetails"].split(";"))==4 and swapped[0]["backLash"]==16
        assert swapped==get_obs(reopened,"restartUI")["wings"][0]["featherInfo"]
        def reply(label):
            v=get_obs(dest,label+"-reply")
            assert v["code"]==200,(label,v)
            return v
        selected=[]
        for label,total in (("special",4),("mixed",4),("ordinary",2)):
            data=reply(label)
            new=data["newFeather"]
            keys=new["attributeDetails"].split(";")
            assert len(set(keys))==len(keys)==total and all(new[k]>0 for k in keys),new
            assert data["subNum"]==0
            if total==4:
                assert new["backLash"]==16 and "backLash" in keys and "suckBlood" not in keys
            if label=="mixed":
                assert new["atk"]==315 and "atk" in keys
            selected.append(new)
        assert reply("keep")["feather"]==reply("special")["oldFeather"]
        assert reply("replace")["feather"]==selected[1] and reply("blue")["feather"]==selected[2]
        for session,label in ((dest,"end"),(again,"reload")):
            v=get_obs(session,label)
            assert v["wings"][0]["featherInfo"]==selected[1:] and v["material"]==500
        return "赤乌特殊锁及混合锁均为 3+1，蓝凫 2 条，保留、替换、重启一致"
    panel="modules.horse.view.refine::EquipWashSureView"
    ui_name=profile(seed)
    request=attempt(0,"",7,["backLash"])[-1]
    ui=native(r.game,ui_name,BASE+[[11400,"notify","CMD_CREATE_WING"],
        probe(13000,"wing","selectWing",600003),nth(13700,"modules.wing::WingModule","btn_xl"),[14600,"shot"],probe(15000,"startUI","wash",request),
        probe(16000,"keepUI","compare"),[16300,"shot"],nth(16800,panel,"btn_old"),
        probe(17800,"keptUI","wash",request),probe(18800,"swapUI","compare"),[19200,"shot"],
        nth(19700,panel,"btn_new"),probe(21000,"swappedUI"),[21400,"shot"],[22000,"exit"]])
    reopened=native(r.game,ui_name,BASE+[probe(11800,"restartUI"),[12500,"exit"]])
    r.add("R4-WASH",check,dest,again,ui,reopened)
