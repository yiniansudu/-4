package controllers
{
   import models.managers.EveryWeekManager;
   import modules.treeDay.model.TreeDayProxy;

   internal final class OfflineSeed
   {
      public static function handle(route:String, req:Object) : Object
      {
         var save:Object = LocalServerMethod.curSave;
         var cfg:Object = TreeDayProxy.helpVo;
         var state:Object = save.composeSeed;
         var invalid:Object = {code:500,error:"育种状态已变化，请重新打开活动"};
         if(!state || !cfg || state.id != cfg.activityId || !(state.points >= 0)) return invalid;
         if(route == "scene.playerFourthHandler.beginComposeSeed")
         {
            var now:Date = new Date();
            var today:Number = new Date(now.fullYear,now.month,now.date).time;
            if(!state.offlineDay || today > state.offlineDay)
            {
               state.plays = state.offlineDay ? 0 : EveryWeekManager.getIns().composeSeedNum;
               state.offlineDay = today;
            }
            var paid:Boolean = state.plays >= cfg.dayMaxNum;
            if(req.gem != (paid ? 1 : 0)) return invalid;
            if(paid)
            {
               if(!(save.pointTicket >= cfg.challengeAgainPointTicket)) return {code:500,error:"点券不足"};
               save.pointTicket -= cfg.challengeAgainPointTicket;
            }
            else state.plays++;
            state.playing = true;
            return {code:200,gem:save.pointTicket,composeSeed:state};
         }
         var levels:Array = cfg.seedLevel.split(";");
         var rewards:Array = cfg.plantPoints.split(";");
         var pos:int = levels.indexOf(String(req.index));
         if(!state.playing || req.index < 1 || pos < 0 || !(Number(rewards[pos]) >= 0)) return invalid;
         var score:int = int(rewards[pos]);
         state.points += score;
         state.playing = false;
         return {code:200,score:score,composeSeed:state};
      }
   }
}
