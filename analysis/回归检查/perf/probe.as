// Inserted only into the disposable performance harness. Buffers are flushed on exit.
private var marks:Array = [];
private var clocks:Array = [];
private var manager:Object;
private var roleType:Class;
private var recording:Boolean;
private var firstLevel:int;
private var firstKey:uint=68;
private var castAfterTurn:Boolean;
private var lockProbe:Boolean;
private var priorLife:int;
private var releaseSkillAt:int;
private var releaseDirectionAt:int;
private var count:int;
private var actorIDs:Dictionary = new Dictionary(true);
private var actorCount:int;
private var previousUnits:Object = {};
private var previousHp:Object = {};
private var terminal:Array = [];
private var statusRows:Array = [];
private var controlRows:Array = [];
private var previousControl:int = -1;
private var rewards:Array = [];
private var wardrobe:Array = [];
private var lastLevel:int = -1;
private var lastExp:int = -1;
private var lastXp:int = -1;
private var lastWs:int = -1;
private var samples:Vector.<int> = new Vector.<int>(1200000,true);
private var overflow:Boolean;

private function markStep(a:Array):void {
   marks.push([getTimer(), frames.length, a, fileHandler.writes]);
   if(a[1]!="pursue") clocks.push([getTimer(),new Date().time,getTimer()]);
   if(a[1]=="checkpoint" && domain.hasDefinition("devlocal.BenchTrace")) {
      var diagnostic:Object=domain.getDefinition("devlocal.BenchTrace");
      if("snapshot" in diagnostic) diagnostic.snapshot();
   }
   if(a[1]=="watch-hurt") lockProbe=true;
   if(a[1]=="shelf") readShelf(a[2]);
   if(a[1]=="gear-state") readGear(a[2]);
   if(a[1]=="gear-off") {
      var panel:DisplayObject=find(stage,"modules.backPack::BackPackModule");
      var worn:Object=findBagSlot(panel,a[2]);
      if(!worn) throw new Error("Missing equipped slot "+a[2]);
      worn.newDispatchEvent("click");
   }
   if(a[1]=="pursue") pursue(Boolean(a[2]),a.length<4 || Boolean(a[3]));
   if(a[1]=="perf") {
      recording = Boolean(a[2]);
      if(a.length>3) firstLevel=int(a[3]);
      if(a.length>4) firstKey=uint(a[4]);
      if(recording && !manager) {
         manager = domain.getDefinition("models.managers.BattleModelManager")["getIns"]();
         roleType = domain.getDefinition("viewers.entitys.man.RoleEntity") as Class;
      }
   }
}

private var shelves:Array = [];

private function readShelf(label:String):void {
   var t:int=getTimer();
   var shop:DisplayObjectContainer=find(stage,"modules.mall::MallModule") as DisplayObjectContainer;
   if(!shop) throw new Error("Missing mall");
   var goods:Array=[];
   for(var i:int=0; i<shop.numChildren; ++i) {
      var view:Object=shop.getChildAt(i);
      if(!view.visible || !("getBuyItems" in view)) continue;
      for each(var slot:Object in view.getBuyItems()) {
         if(!slot.visible || !slot.mallVo) continue;
         var prop:Object=find(DisplayObject(slot),"modules.utils.prop::Prop");
         var image:Bitmap=prop && prop.numChildren ? prop.getChildAt(0) as Bitmap : null;
         var loaded:Boolean=prop && prop.hasIcon && image && image.visible && image.alpha>0 &&
            image.bitmapData && !image.bitmapData.getColorBoundsRect(0xff000000,0,false).isEmpty();
         goods.push([slot.mallVo.id,slot.mallVo.itemId,prop ? prop.ID : -1,int(loaded)]);
      }
   }
   shelves.push([label,t,goods,getTimer()-t]);
}

private function readGear(label:String):void {
   var save:Object=domain.getDefinition("LocalServerMethod")["curSave"];
   var user:Object=domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo();
   var role:Object=user.currentUserVo;
   var power:Object=find(stage,"fightPower");
   var data:Object={
      label:label, time:getTimer(), bag:Boolean(find(stage,"modules.backPack::BackPackModule")),
      stats:[role.hpMax,role.mpMax,role.atk,role.phyDef,role.magRes,power ? power.number : -1],
      powerIndex:role.atkpointIndex,
      live:[], stored:[], items:[], savedItems:[], buffs:[], equipmentBuffs:role.currEquipBuffs.concat(),
      writes:fileHandler.writes, spirit:save.spirit
   };
   for each(var part:String in ["weapon","armor"]) {
      var live:Object=role.equipments[part];
      var stored:Object=save.p1.equipments[part];
      data.live.push(live && live!=-1 ? [live.id,live.entityId] : null);
      data.stored.push(stored && stored!=-1 ? [stored.id,stored.entityId] : null);
   }
   for each(var gear:Object in user.equipsBag.itemVos)
      if(gear) data.items.push([gear.id,gear.entityId]);
   for each(gear in save.equipsBag.items)
      if(gear) data.savedItems.push([gear.id,gear.entityId]);
   for each(var buff:Object in save.buffs)
      if(buff) data.buffs.push(buff.buffId);
   wardrobe.push(data);
}

private function sampleFrame(now:int):void {
   if(!recording || overflow) return;
   var allies:Object = manager.getCamp1();
   var enemies:Object = manager.getCamp2();
   var player:Object;
   var actor:Object;
   for each(actor in allies) {
      if(actor is roleType) { player=actor; break; }
   }
   var control:int = player ? int(player.canManipulate) : -1;
   if(control!=previousControl) {
      controlRows.push([now,frames.length,control]);
      previousControl=control;
   }
   if(player) {
      var lv:int=player.userVo.level;
      var exp:int=player.userVo.experience;
      if(lastLevel!=lv || lastExp!=exp) {
         rewards.push([now,frames.length,lv,exp,fileHandler.writes]);
         lastLevel=lv;
         lastExp=exp;
      }
      var xp:int = player.userVo.xp;
      var ws:int = int(player.userVo.isWuShuan);
      if(xp != lastXp || ws != lastWs) {
         statusRows.push([now,frames.length,xp,ws,player.userVo.wuShuanTime]);
         lastXp=xp;
         lastWs=ws;
      }
   }
   for(var id:String in previousUnits) {
      var prior:Object = previousUnits[id];
      if(prior.hp<=0 && previousHp[id]>0 && prior.isDie)
         terminal.push([now,frames.length,int(id),prior.charID,previousHp[id],manager.hitCombo]);
      delete previousUnits[id];
      delete previousHp[id];
   }
   var level:Object = manager.levelInfo;
   var amount:int = enemies ? enemies.length : 0;
   if(count+12+amount*5 > samples.length) { overflow=true; return; }
   samples[count++]=now;
   samples[count++]=frames.length;
   samples[count++]=level ? level.id : -1;
   samples[count++]=player ? player.currentActionState : -1;
   samples[count++]=player ? player.position.x : -1;
   samples[count++]=player ? player.position.y : -1;
   samples[count++]=player ? player.userVo.hp : -1;
   samples[count++]=player ? player.userVo.mp : -1;
   samples[count++]=manager.hitCombo;
   samples[count++]=fileHandler.writes;
   samples[count++]=System.totalMemory/1024;
   samples[count++]=amount;
   for each(actor in enemies) {
      if(!actorIDs[actor]) actorIDs[actor]=++actorCount;
      var unit:Object = "userVo" in actor ? actor.userVo : null;
      if(unit && unit.hp>0) {
         previousUnits[actorIDs[actor]]=unit;
         previousHp[actorIDs[actor]]=unit.hp;
      }
      samples[count++]=actorIDs[actor];
      samples[count++]=unit ? unit.charID : -1;
      samples[count++]=unit ? unit.hp : -1;
      samples[count++]=unit ? unit.x : -1;
      samples[count++]=unit ? unit.y : -1;
   }
   if(lockProbe && player && level && level.id==3) {
      var currentLife:int=player.userVo.hp;
      if(priorLife>currentLife && currentLife>0 && player.currentActionState==5 && control==0) {
         lockProbe=false;
         releaseSkillAt=now+180;
         sendInput(85,true);
      }
      priorLife=currentLife;
   } else if(releaseSkillAt && now>=releaseSkillAt) {
      releaseSkillAt=0;
      sendInput(85,false);
   }
   // The left-facing scenario arms U only after releasing A. No input is retried.
   if(firstLevel && level && level.id==firstLevel && control==1) {
      firstLevel=0;
      releaseDirectionAt=getTimer()+600;
      sendInput(firstKey,true);
   } else if(releaseDirectionAt && now>=releaseDirectionAt) {
      releaseDirectionAt=0;
      sendInput(firstKey,false);
      if(firstKey==65) castAfterTurn=true;
   } else if(castAfterTurn && control==1 && player && player.currentActionState==1) {
      castAfterTurn=false;
      releaseSkillAt=now+180;
      sendInput(85,true);
   }
}

private function flushPerf():void {
   if(domain.hasDefinition("devlocal.BenchTrace")) {
      var traceClass:Object = domain.getDefinition("devlocal.BenchTrace");
      dump("trace.json",JSON.stringify({overflow:traceClass.overflow,rows:traceClass.data.slice(0,traceClass.cursor)}));
   }
   dump("saves.json",JSON.stringify({overflow:fileHandler.truncated,rows:fileHandler.saves}));
   if(inputs.length) dump("inputs.json",JSON.stringify(inputs));
   if(shelves.length) dump("shelves.json",JSON.stringify(shelves));
   if(wardrobe.length) dump("gear.json",JSON.stringify(wardrobe));
   dump("combat.json",JSON.stringify({terminal:terminal,status:statusRows,rewards:rewards,control:controlRows}));
   dump("marks.json",JSON.stringify({steps:marks,clocks:clocks,overflow:overflow,end:getTimer()}));
   if(count) dump("actors.csv",samples.slice(0,count).join(","));
}

private var heldDirection:int;
private var heldAction:int;
private var inputs:Array = [];
private var decision:int;

// Synthetic input stays inside this isolated Stage. Never set a game field.
private function sendInput(code:int, down:Boolean):void {
   if(!code) return;
   inputs.push([getTimer(),frames.length,code,int(down)]);
   (stage.focus || this.game).dispatchEvent(
      new KeyboardEvent(down ? "keyDown" : "keyUp",true,true,0,code));
}

private function pursue(stop:Boolean, exitGate:Boolean):void {
   var actor:Object;
   var hero:Object;
   var target:Object;
   var dx:Number;
   var dy:Number;
   var nearest:Number=Number.MAX_VALUE;
   var action:int=0;
   var direction:int=0;
   if(!stop) {
      for each(actor in manager.getCamp1()) {
         if(actor is roleType) {hero=actor; break;}
      }
   }
   if(hero && hero.userVo.hp>0) {
      for each(actor in manager.getCamp2()) {
         if(!("userVo" in actor) || !actor.userVo || actor.userVo.hp<=0) continue;
         var distance:Number=actor.userVo.x-hero.position.x;
         if(Math.abs(distance)<nearest) {
            nearest=Math.abs(distance);
            dx=distance;
            dy=actor.userVo.y-hero.position.y;
            target=actor;
         }
      }
      decision++;
      if(!exitGate && hero.userVo.xp>=10000 && !hero.userVo.isWuShuan) action=32;
      else if(hero.getInGateWay()) action=exitGate ? 87 : 0;
      else if(!target) {
         direction=68;
         if(decision%3==0 && hero.position.x>3300) action=83;
      }
      else {
         if(nearest>48) direction=dx>0 ? 68 : 65;
         if(hero.userVo.xp>=10000 && !hero.userVo.isWuShuan) action=32;
         else if(nearest<135 && dy < -80 && decision%5==0) action=75;
         else if(nearest<150 && decision%4==0 && hero.userVo.mp>50) action=73;
         else if(nearest<155 && decision%2==1) action=74;
         else if(nearest>180 && nearest<480 && Math.abs(dy)<85 && decision%6==0 && hero.userVo.mp>=19) action=85;
      }
   }
   sendInput(heldAction,false);
   if(direction!=heldDirection || (direction && decision%5==0)) {
      sendInput(heldDirection,false);
      sendInput(direction,true);
      heldDirection=direction;
   }
   sendInput(action,true);
   heldAction=action;
}
