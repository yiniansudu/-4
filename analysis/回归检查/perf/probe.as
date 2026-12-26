// Inserted only into the disposable performance harness. Buffers are flushed on exit.
private var marks:Array = [];
private var manager:Object;
private var roleType:Class;
private var recording:Boolean;
private var count:int;
private var actorIDs:Dictionary = new Dictionary(true);
private var actorCount:int;
private var previousUnits:Object = {};
private var previousHp:Object = {};
private var terminal:Array = [];
private var statusRows:Array = [];
private var rewards:Array = [];
private var lastLevel:int = -1;
private var lastExp:int = -1;
private var lastXp:int = -1;
private var lastWs:int = -1;
private var samples:Vector.<int> = new Vector.<int>(1200000,true);
private var overflow:Boolean;

private function markStep(a:Array):void {
   marks.push([getTimer(), frames.length, a, fileHandler.writes]);
   if(a[1]=="perf") {
      recording = Boolean(a[2]);
      if(recording && !manager) {
         manager = domain.getDefinition("models.managers.BattleModelManager")["getIns"]();
         roleType = domain.getDefinition("viewers.entitys.man.RoleEntity") as Class;
      }
   }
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
}

private function flushPerf():void {
   if(domain.hasDefinition("devlocal.BenchTrace")) {
      var traceClass:Object = domain.getDefinition("devlocal.BenchTrace");
      dump("trace.json",JSON.stringify({overflow:traceClass.overflow,rows:traceClass.data.slice(0,traceClass.cursor)}));
   }
   dump("saves.json",JSON.stringify({overflow:fileHandler.truncated,rows:fileHandler.saves}));
   dump("combat.json",JSON.stringify({terminal:terminal,status:statusRows,rewards:rewards}));
   dump("marks.json",JSON.stringify({steps:marks,overflow:overflow,end:getTimer()}));
   if(count) dump("actors.csv",samples.slice(0,count).join(","));
}
