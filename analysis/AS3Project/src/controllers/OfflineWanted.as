package controllers
{
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.managers.WantedWeatherManamger;
   import modules.task.model.TaskModelManager;

   internal final class OfflineWanted
   {
      private static function active(save:Object, id:int) : Object
      {
         for each(var task:Object in save.curTasks)
            if(task.taskId == id) return task;
         return null;
      }

      private static function offers(save:Object, now:Date) : Array
      {
         var weather:int = WantedWeatherManamger.getIns().getWeatherInt(now);
         var suffix:String = String(weather) + String(Math.min(134,int(save.p1.level)));
         var file:Object = LocalHold.fileHandler;
         var table:XML = new XML(file.read(file.getAppFloderFileUrl("造梦西游4/config/Wanted.xml")));
         var ids:Array = [];
         var task:Object;
         for each(var current:Object in save.curTasks)
         {
            task = TaskModelManager.getIns().getTaskVoById(current.taskId);
            if(task && task.taskClass == 3) ids.push(int(task.id));
         }
         for each(var row:XML in table.RECORD)
         {
            if(String(row.id) != "1" + suffix && String(row.id) != "2" + suffix) continue;
            var list:Array = String(row.taskId).split(";");
            if(int(row.specialTaskId) > 0) list.unshift(int(row.specialTaskId));
            for each(var id:int in list)
            {
               task = TaskModelManager.getIns().getTaskVoById(id);
               if(task && task.taskClass == 3 && !task.isClose && ids.indexOf(id) < 0 && ids.length < 6)
                  ids.push(id);
            }
         }
         return ids;
      }

      public static function handle(action:String, req:Object) : Object
      {
         var save:Object = LocalServerMethod.curSave;
         var task:Object;
         var id:int;
         if(action == "startTask" || action == "handoverTask")
         {
            id = req.taskId;
            task = TaskModelManager.getIns().getTaskVoById(id);
            if(!task || task.taskClass != 3) return null;
         }
         else if(action != "lookupWantedTask" && action != "buyWantedTaskNum") return null;
         if(save.p1.level < CommonConfig.wantedAcceptLevel) return {code:500,error:"未达到悬赏等级"};
         var now:Date = new Date();
         var today:Number = new Date(now.fullYear,now.month,now.date).time;
         var board:Object = save.offlineWanted;
         if(!board || today > board.day)
         {
            board = {day:today,taskIdList:offers(save,now),completeList:[],doubleReward:[],wantedDayNum:0};
            save.offlineWanted = board;
         }
         var remaining:int = CommonConfig.wantedDayNum + VipModelManager.getIns().vipVo.wantedDayNum - board.wantedDayNum;
         var result:Object;
         if(action == "startTask")
         {
            if(remaining <= 0 || board.taskIdList.indexOf(id) < 0 || active(save,id) || board.completeList.indexOf(id) >= 0)
               return {code:500,error:"请检查悬赏状态和今日剩余次数"};
            result = LocalServerCopyHandler.startTask(req);
            if(result.code == 200 && result.taskData.length) board.wantedDayNum++;
            return result;
         }
         if(action == "handoverTask")
         {
            var current:Object = active(save,id);
            if(!current || current.taskState != 1 || board.completeList.indexOf(id) >= 0)
               return {code:500,error:"悬赏未完成或已经交付"};
            result = LocalServerCopyHandler.handoverTask(req);
            if(result.code == 200) board.completeList.push(id);
            return result;
         }
         if(action == "buyWantedTaskNum")
         {
            var available:Boolean = false;
            for each(var offer:int in board.taskIdList)
               if(!active(save,offer) && board.completeList.indexOf(offer) < 0) available = true;
            if(!available || remaining >= CommonConfig.wantedDayNum + VipModelManager.getIns().vipVo.wantedDayNum ||
               !(save.pointTicket >= CommonConfig.wantedBuyPointTicket))
               return {code:500,error:"无可接悬赏、次数已满或点券不足"};
            save.pointTicket -= CommonConfig.wantedBuyPointTicket;
            --board.wantedDayNum;
         }
         if(req.isRefresh == 2) return {code:500,error:"离线悬赏每日刷新，未扣点券"};
         return {code:200,now:now.time,gem:save.pointTicket,taskList:JSON.parse(JSON.stringify(board))};
      }
   }
}
