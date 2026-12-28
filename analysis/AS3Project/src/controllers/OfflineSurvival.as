package controllers
{
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;

   internal final class OfflineSurvival
   {
      private static var questions:Object;
      private static var groups:Array;
      private static var roles:Array;

      public static function accepts(route:String) : Boolean
      {
         return /^scene\.holidayHandler\.(getSurvivalInfo|beginSurvival|answerSurvival|getSurvivalReward)$/.test(route);
      }

      private static function rows(name:String) : XMLList
      {
         var file:Object = LocalHold.fileHandler;
         return new XML(file.read(file.getAppFloderFileUrl("造梦西游4/config/" + name + ".xml"))).RECORD;
      }

      private static function init() : void
      {
         if(questions) return;
         var table:Object = {};
         var row:XML;
         // QuestionVo converts the attribute names and reward lists to int.
         // Keep the original XML strings for the offline checks.
         for each(row in rows("Question")) table[int(row.id)] = row;
         groups = [];
         for each(row in rows("QuestionPush"))
            groups.push({pool:String(row.titleId).split(";"),n:int(row.pushNum)});
         roles = [];
         for each(row in rows("QuestionSurvival"))
            roles.push({id:int(row.id),born:String(row.born),health:int(row.health),power:int(row.power),
               wisdom:int(row.wisdom),charm:int(row.charm),luck:int(row.luck),smart:int(row.smart)});
         questions = table;
      }

      private static function schedule() : Array
      {
         var ids:Array = [];
         for each(var group:Object in groups)
         {
            var pool:Array = group.pool.concat();
            for(var i:int = 0; i < group.n; ++i)
               ids.push(int(pool.splice(int(Math.random() * pool.length),1)[0]));
         }
         return ids;
      }

      public static function handle(action:String, req:Object) : Object
      {
         init();
         var save:Object = LocalServerMethod.curSave;
         var now:Date = new Date();
         var day:int = now.day == 0 ? 7 : now.day;
         var week:Number = new Date(now.fullYear,now.month,now.date - day + 1).time;
         if(!save.offlineSurvival || week > save.offlineSurvival.week)
            save.offlineSurvival = {week:week,role:roles[0],info:{curPoint:0,currDay:0,curQ:0,question:[],
               pointList:[0,0,0,0,0,0,0,0],rewardList:{},aresult:0,isAttk:0}};
         var state:Object = save.offlineSurvival;
         var info:Object = state.info;
         var stale:Object = {code:500,error:"冒险状态已变化，请重新打开生存大冒险"};
         info.isAttk = state.freeDay == day ? 1 : 0;
         if(action == "getSurvivalReward") return reward(info,req);
         if(action == "answerSurvival") return answer(state,req);
         if(action == "beginSurvival")
         {
            var chosen:int = req.day == 0 ? 7 : req.day;
            if(chosen < 1 || chosen > day || (info.aresult == 1 && chosen == info.currDay)) return stale;
            if(info.aresult == 1) return {code:500,error:"请先继续并完成进行中的冒险"};
            var free:Boolean = chosen == day && !info.isAttk;
            if(free != (req.type == 1)) return stale;
            var cost:int = free ? 0 : CommonConfig.questionAgainPointTicket;
            if(cost && !(save.pointTicket >= cost)) return {code:500,error:"点券不足"};
            var ids:Array = schedule();
            if(!roles.length || ids.length != 10) return stale;
            for each(var id:int in ids) if(!questions[id]) return stale;
            state.role = JSON.parse(JSON.stringify(roles[int(Math.random() * roles.length)]));
            info.currDay = chosen;
            info.curPoint = info.curQ = 0;
            info.question = ids;
            info.aresult = 1;
            if(free)
            {
               state.freeDay = day;
               info.isAttk = 1;
            }
            else save.pointTicket -= cost;
         }
         // The view updates its own pointList on each answer.
         return {code:200,day:day,gem:save.pointTicket,survivalAttr:state.role,
            survivalInfo:JSON.parse(JSON.stringify(info))};
      }

      private static function answer(state:Object, req:Object) : Object
      {
         var info:Object = state.info;
         var role:Object = state.role;
         var choice:int = req.answer;
         var id:int = info.question[info.curQ];
         var row:XML = questions[id];
         if(info.aresult != 1 || req.day != info.currDay || choice < 1 || choice > 4 || !row)
            return {code:500,error:"本题已结束"};
         // Some answers require two attributes, e.g. power;smart with 4;3.
         var attributes:Array = String(row["attributeT" + choice]).split(";");
         var limits:Array = String(row["attributV" + choice]).split(";");
         if(attributes.length != limits.length) return {code:500,error:"题目条件不完整"};
         var pass:Boolean = true;
         for(var j:int = 0; j < attributes.length; ++j)
         {
            if(!role.hasOwnProperty(attributes[j]) || !isFinite(Number(limits[j])))
               return {code:500,error:"题目属性无效"};
            if(role[attributes[j]] < Number(limits[j])) pass = false;
         }
         var prefix:String = pass ? "successReward" : "failReward";
         var keys:Array = String(row[prefix + "T"]).split(";")[choice - 1].split(",");
         var values:Array = String(row[prefix + "V"]).split(";")[choice - 1].split(",");
         var tip:Object = {integral:pass ? int(row.integralSuc) : int(row.integralFail)};
         for(var i:int = 0; i < keys.length; ++i)
         {
            var key:String = keys[i];
            if(key == "-1") continue;
            var delta:int = Math.max(-role[key],int(values[i]));
            role[key] += delta;
            tip[key] = delta;
         }
         info.curPoint += tip.integral;
         ++info.curQ;
         if(role.health <= 0 || info.curQ >= info.question.length)
         {
            info.aresult = role.health <= 0 ? 3 : 2;
            info.pointList[info.currDay] = Math.max(info.pointList[info.currDay],info.curPoint);
         }
         return {code:200,curQuestionId:id,answer:choice,isTrue:pass,rewardTip:tip,aresult:info.aresult};
      }

      private static function reward(info:Object, req:Object) : Object
      {
         var cfg:Object = ItemVoManager.getIns().getQuestionRewardId(req.id);
         var index:int = req.curIndex;
         var score:int = 0;
         for each(var n:int in info.pointList) score += n;
         if(!cfg || index < 0 || index >= cfg.propIds.length || req.curIndex != index ||
            score < cfg.questionIntegral || info.rewardList.hasOwnProperty(String(cfg.id)))
            return {code:500,error:"积分不足或本档已领取"};
         var id:int = cfg.propIds[index];
         var count:int = cfg.nums[index];
         if(!OfflineCollect.canReceive(id,count)) return {code:500,error:"请先清理背包"};
         LocalServerEquipHandler.addItem(id,count);
         info.rewardList[cfg.id] = index;
         return {code:200,id:cfg.id,curIndex:index,propId:id,num:count};
      }
   }
}
