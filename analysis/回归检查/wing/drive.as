private var wingStart:int, nextThink:int, nextReport:int, nextCheck:int, returned:int, winClick:int;
private var logWing:Array=[];
private var traceWing:Array=[];
private var stopWing:Boolean;
private var liveWing:Boolean;
private var foxType:Class;
private var foxActions:Object={};
private var actions:int;
private var charged:Boolean;
private var debugWing:Boolean;
private var without:String;
private var targetLevel:int;
private var heldDirection:int;
private var heldAction:int;
private var manager:Object;
private var roleType:Class;
private var prevUnits:Dictionary=new Dictionary(true);
private var lastWs:int=-1;
private var lastLevel:int=-1;
private var lastWave:String="";
private var status:Array=[];
private var clocks:Array=[];
private var bossDead:Boolean;
private var patrol:int=68;
private var lastKill:int;
private var aerialStart:int;
private var nextAerial:int;

private function sendInput(code:int,down:Boolean):void {
   if(code) (stage.focus || this.game).dispatchEvent(new KeyboardEvent(down?"keyDown":"keyUp",true,true,0,code));
}
private function markStep(a:Array):void {
   if(a[1]=="sealPixels"){sealNext();return;}
   if(a[1]=="pixels"){pendingAssets=a[2];checkNext();return;}
   if(a[1]=="notify" && a[2]=="cmdCreateBattle"){
      manager=domain.getDefinition("models.managers.BattleModelManager")["getIns"]();
      roleType=domain.getDefinition("viewers.entitys.man.RoleEntity") as Class;
      foxType=domain.getDefinition("viewers.entitys.man.pets.P2002030") as Class;
      wingStart=getTimer(); targetLevel=int(a[3]); debugWing=a[4]; without=a[5];
      if(without=="full"){
         var view:Object=domain.getDefinition("models.managers.RecordNewManager")["getIns"]();
         logWing.push([wingStart,"visible",view.showWing,view.showZhouYin,view.showZhouYinSkill]);
      }
      if(without=="sealBody"){
         var prefs:Object=domain.getDefinition("models.managers.RecordNewManager")["getIns"]();
         prefs.showZhouYin=1;
         logWing.push([wingStart,"sealBody",prefs.showZhouYin,prefs.showZhouYinSkill]);
      }
      clocks.push([wingStart,new Date().time,getTimer()]);
      logWing.push([wingStart,"enter",targetLevel]);
   }
}
private function flushPerf():void {
   clocks.push([getTimer(),new Date().time,getTimer()]);
   if(domain.hasDefinition("devlocal.BenchTrace")){
      var t:Object=domain.getDefinition("devlocal.BenchTrace");
      dump("times.json",JSON.stringify(t.data.slice(0,t.cursor)));
   }
   dump("wing.json",JSON.stringify({events:logWing,trace:traceWing,ws:status,clock:clocks,sealTicks:fileHandler.sealTicks}));
}
private function sampleFrame(now:int):void {
   if(!wingStart || stopWing) return;
   try { drive(now); } catch(e:Error) { logWing.push([now,"error",e.toString()]); stopWing=true; script.unshift([0,"exit"]); }
}
private function drive(now:int):void {
   var p:Object,u:Object,a:Object,l:Object=manager.levelInfo;
   var level:int=l?l.id:-1;
   if(lastLevel!=level) {logWing.push([now,"level",level]);lastLevel=level;}
   for each(a in manager.getCamp1()){
      if(!p && a is roleType)p=a;
      if(a is foxType && a.display && a.display.stage){
         var act:int=a.currentActionState;
         if(!foxActions[act]){
            foxActions[act]=true;
            logWing.push([now,"foxAction",act]);
         }
      }
   }
   var units:Array=[];
   var closest:Number=1e8,dx:Number=0,dy:Number=0;
   for(var prev:Object in prevUnits) {
      if(prev.hp<=0 && prev.isDie) {if([3471,3600,4060].indexOf(int(prev.charID))>=0)bossDead=true;
         lastKill=now;logWing.push([now,"kill",prev.charID]);delete prevUnits[prev];}
   }
   for each(a in manager.getCamp2()){
      if(!("userVo" in a) || !a.userVo) continue;
      u=a.userVo;
      if(u.hp<=0)continue;
      if(!prevUnits[u]){prevUnits[u]=true;logWing.push([now,"spawn",u.charID,u.hp]);}
      if(p && Math.abs(u.x-p.position.x)<closest){dx=u.x-p.position.x;dy=u.y-p.position.y;closest=Math.abs(dx);}
      if(now>=nextReport)units.push([u.charID,int(u.x),int(u.y),u.hp]);
   }
   if(p && level>=2000 && !liveWing){
      var eq:Object=p.userVo.equipments;
      var parts:Array=[];
      for each(var part:String in ["suit","fashionWeapon","zhouYin","wing"])parts.push(eq[part] && eq[part]!=-1 ? eq[part].id : 0);
      logWing.push([now,"gear",parts,p.userVo.showFashion]);
      var fox:Object=domain.getDefinition("models.managers.UserModelManager")["getIns"]().getCurretPlayerInfo().petListVo.petInfoVos[0];
      logWing.push([now,"fox",fox.petItemVo.id,fox.petSkillVos.length,p.userVo.suitSkillId,Boolean(l.closeSuitSkill)]);
      liveWing=true;logWing.push([now,"hero",p.userVo.atk,p.userVo.hp,p.userVo.level]);
   }
   if(p && lastWs!=int(p.userVo.isWuShuan)){lastWs=int(p.userVo.isWuShuan);status.push([now,lastWs,p.userVo.xp]);}
   if(now>=nextCheck){
      nextCheck=now+420;
      var top:DisplayObjectContainer=find(stage,"viewers.container.layers::TopLayer") as DisplayObjectContainer;
      if(top)for(var i:int=top.numChildren-1;i>=0;i--){
         var s:Sprite=top.getChildAt(i) as Sprite;
         if(s && s.hasEventListener("click") && s.numChildren==1 && s.getChildAt(0) is Bitmap && s.width>800){
            logWing.push([now,"comic"]);s.dispatchEvent(new MouseEvent("click",true));return;
         }
      }
      var w:Object=find(stage,"txt_wave");
      if(w && w.text!=lastWave){lastWave=w.text;logWing.push([now,"wave",lastWave]);}
      var over:DisplayObject=find(stage,"modules.gameover::GameOverModule");
      var button:DisplayObject=find(over,"btn_fhdt");
      if(button && !winClick){
         logWing.push([now,"return-click",Object(over).isWin]);winClick=now;
         button.dispatchEvent(new MouseEvent("click",true));
      }
      if(winClick && !over && !returned && (find(stage,"viewers.container::TownMap")||find(stage,"viewers.container::TownBattleMap"))){
         returned=now;logWing.push([now,"town",level]);
      }
      if(returned && now-returned>5500 || !liveWing && now-wingStart>33000 || winClick && !returned && now-winClick>30000) {
         stopWing=true;script.unshift([0,"exit"]);if(debugWing)script.unshift([1,"shot"]);return;
      }
   }
   if(now>=nextReport){
      nextReport=now+2000;
      var row:Array=[now,level,lastWave,p?[int(p.position.x),int(p.position.y),p.userVo.hp,p.userVo.mp,p.userVo.xp,p.canManipulate,Boolean(p.getInGateWay())]:null,units,logWing.length,System.totalMemory>>10];
      traceWing.push(row);
      if(debugWing)dump("progress.json",JSON.stringify([row,logWing.slice(-6),status.slice(-1)]));
   }
   if((now<nextThink && !(p && p.getInGateWay() && heldAction!=87)) || winClick || !liveWing)return;
   nextThink=now+180;actions++;
   var dir:int=0,key:int=0;
   if(p && p.userVo.hp>0 && level>=2000){
      if(!charged && lastWave=="第3波" && without!="suit"){
         charged=true;
         p.userVo.updateXP(10000-p.userVo.xp);
         logWing.push([now,"charge",p.userVo.xp]);
      }
      if(closest<1e8){
         if(closest>32)dir=dx>0?68:65;
         if(without!="suit" && p.userVo.xp>=10000 && !p.userVo.isWuShuan)key=32;
         else if(closest<180 && dy<-94 && actions%4==0)key=75;
         else if(closest<270)key=[73,74,85,74,79,74][actions%6];
         else if(closest<540 && actions%4==0)key=85;
         // 抑制连续普攻抢占起跳。仅持续未击杀且敌人在高处时尝试二段跳。
         if(level==2067 && now-lastKill>9000 && now>nextAerial && dy < -165 && closest<210){
            aerialStart=now;
            nextAerial=now+3200;
            logWing.push([now,"jump",int(dy)]);
         }
         if(aerialStart && now-aerialStart<2200){
            var dt:int=now-aerialStart;
            key=dt<950 ? 0 : dt<1730 ? (heldAction==75 ? 0 : 75) : (heldAction==74 ? 73 : 74);
         }
      }else if(p.getInGateWay() && now==lastKill){dir=0;}
      else if(p.getInGateWay()){key=87;if(heldAction!=87)logWing.push([now,"gate",level]);}
      else if(bossDead && level!=2054){
         if(p.position.x>1040)patrol=65;
         if(p.position.x<180)patrol=68;
         dir=patrol;
      }
      else dir=68;
   }
   sendInput(heldAction,false);
   if(dir!=heldDirection || actions%6==0){sendInput(heldDirection,false);sendInput(dir,true);heldDirection=dir;}
   sendInput(key,true);heldAction=key;
}
