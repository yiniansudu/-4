package
{
   import flash.events.*;
   import flash.net.*;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import modules.task.model.TaskModelManager;
   
   public class LocalServerCopyHandler
   {
      
      public function LocalServerCopyHandler()
      {
         super();
      }
      
      public static function syncDropInfo1(param:Object) : *
      {
         var curSave:Object = LocalServerMethod.curSave;
         var add:Object = new Object();
         add.totalSpirit = 0;
         add.petInfo = [];
         add.newSouls = [];
         add.newEquips = [];
         add.buffs = [];
         add.horseInfo = [];
         add.newFeatherInfo = [];
         if(param.pickExp)
         {
            LocalHold.showMsg("人物升级");
            LocalServerPlayerHandler.updateLevel(param.pickExp);
            LocalHold.showMsg("坐骑升级");
            if(LocalServerAnimalHandler.getNowHorse() != null)
            {
               LocalServerAnimalHandler.updateHorseLevel(param.pickExp / 2);
               add.horseInfo.push(LocalServerAnimalHandler.getNowHorse());
            }
            LocalHold.showMsg("宠物升级");
            if(LocalServerAnimalHandler.getNowPet() != null)
            {
               LocalServerAnimalHandler.updatePetLevel(param.pickExp / 2);
               add.petInfo.push(LocalServerAnimalHandler.getNowPet());
            }
         }
         if(param.pickSp)
         {
            curSave.spirit = Number(curSave.spirit) + Number(param.pickSp);
            add.totalSpirit = curSave.spirit;
         }
         if(param.propertyP1Str)
         {
            var userArr:Array = param.propertyP1Str.split(";");
         }
         if(param.pickItems)
         {
            var i:int = 0;
            while(i < param.pickItems.length)
            {
               LocalHold.showMsg("捡起装备: " + param.pickItems[i]);
               var item:* = LocalServerEquipHandler.addEquip(param.pickItems[i]);
               if(item != null)
               {
                  add.newEquips.push(item);
               }
               else
               {
                  LocalHold.showMsg("捡起道具");
                  LocalServerEquipHandler.addItem(param.pickItems[i]);
                  LocalHold.showMsg("捡起羽毛");
                  item = LocalServerEquipHandler.addFeather(param.pickItems[i]);
                  if(item != null)
                  {
                     add.newFeatherInfo.push(item);
                  }
                  else
                  {
                     LocalHold.showMsg("捡起宠物");
                     LocalHold.showMsg("捡起坐骑");
                     LocalHold.showMsg("捡起魂器");
                     item = LocalServerEquipHandler.addSoul(param.pickItems[i]);
                     if(item != null)
                     {
                        add.newSouls.push(item);
                     }
                     LocalHold.showMsg("捡起buff");
                  }
               }
               i++;
            }
            LocalHold.showMsg("更新任务");
            checkTask(param.pickItems);
         }
         if(param.killMonsters)
         {
            LocalHold.showMsg("更新任务");
            checkTask(param.killMonsters,true);
         }
         if(param.killMonsters && param.copyId)
         {
            switch(param.copyId)
            {
               case 463192:
                  LocalHold.showMsg("福星副本更新buff");
                  LocalServerPlayerHandler.addBuff(30025);
                  break;
               case 463201:
                  LocalHold.showMsg("禄星副本更新buff");
                  LocalServerPlayerHandler.addBuff(40025);
                  break;
               case 463202:
                  LocalHold.showMsg("寿星副本更新buff");
                  LocalServerPlayerHandler.addBuff(70025);
            }
         }
         add.buffs = LocalServerPlayerHandler.getCurBuffs();
         LocalHold.showMsg("更新存档数据完成,开始返回数据");
         return add;
      }
      
      public static function updateCopyLevel(param:Object, status:int) : *
      {
         LocalHold.show("调整关卡等级");
         var ret:* = param;
         var curSave:Object = LocalServerMethod.curSave;
         var copyLevel:* = LocalServerPlayerHandler.getObjFromArrayById("id",param.copyId,curSave.copyHistory);
         if(copyLevel == null)
         {
            copyLevel = {
               "id":param.copyId,
               "num":1,
               "level":1
            };
         }
         if(status == 1)
         {
            var _loc6_:* = copyLevel;
            var _loc7_:Number = Number(_loc6_.level) + 1;
            _loc6_.level = _loc7_;
         }
         else
         {
            _loc6_ = copyLevel;
            _loc7_ = Number(_loc6_.level) - 1;
            _loc6_.level = _loc7_;
            curSave.spirit -= 10000;
         }
         curSave.copyHistory.push(copyLevel);
         ret.code = 200;
         ret.level = copyLevel.level;
         ret.totalSpirit = curSave.spirit;
         return ret;
      }
      
      public static function finishDungeon(param:Object) : *
      {
         var wanted:Object;
         var needed:int;
         var completed:int;
         var alternatives:Array;
         var targets:Array;
         var progress:Array;
         var matched:Boolean;
         var taskIndex:int;
         var targetCount:int;
         var recorded:int;
         var liveTask:Object;
         var entry:Object;
         var num:int = 0;
         var obj:Object;
         LocalHold.show("更新通关记录");
         var curSave:Object = LocalServerMethod.curSave;
         if(param.dungeonId == 1047)
         {
            curSave.areaId = 6;
            UserModelManager.getIns().townID = 6;
         }
         // A bounty must be cleared after acceptance, not by a historical clear.
         for each(var current:Object in curSave.curTasks)
         {
            wanted = TaskModelManager.getIns().getTaskVoById(current.taskId);
            if(wanted && wanted.taskClass == 3 && wanted.targetId == param.dungeonId)
            {
               needed = int(wanted.targetNum);
               completed = int(current.taskData.dungeonCnt) + 1;
               current.taskData.dungeonCnt = needed > 0 ? Math.min(needed,completed) : completed;
               if(needed <= 0 || completed >= needed)
               {
                  current.taskState = 1;
               }
            }
            else if(wanted && wanted.taskType == 0 && int(wanted.targetId) == int(param.dungeonId))
            {
               needed = int(wanted.targetNum);
               completed = int(current.taskData.dungeonCnt) + 1;
               current.taskData.dungeonCnt = needed > 0 ? Math.min(needed,completed) : completed;
               if(needed <= 0 || completed >= needed)
               {
                  current.taskState = 1;
               }
            }
            else if(wanted && wanted.taskType == 10 && wanted.targetIdList)
            {
               alternatives = String(wanted.targetIdList).split(";");
               targets = String(wanted.targetNumList).split(";");
               progress = current.taskData.killedList as Array;
               if(!progress)
               {
                  progress = [];
                  current.taskData.killedList = progress;
               }
               matched = false;
               for(taskIndex = 0; taskIndex < alternatives.length; taskIndex++)
               {
                  if(int(alternatives[taskIndex]) == int(param.dungeonId))
                  {
                     targetCount = taskIndex < targets.length ? int(targets[taskIndex]) : 1;
                     entry = taskIndex < progress.length ? progress[taskIndex] : null;
                     recorded = entry && typeof entry == "object" && entry.hasOwnProperty("num") ? int(entry.num) : int(entry);
                     recorded = Math.min(targetCount,recorded + 1);
                     progress[taskIndex] = {modbId:int(alternatives[taskIndex]),num:recorded};
                     matched = true;
                  }
                  else if(taskIndex < progress.length && typeof progress[taskIndex] == "number")
                  {
                     progress[taskIndex] = {modbId:int(alternatives[taskIndex]),num:int(progress[taskIndex])};
                  }
               }
               // Task 20027/20028 say “or”, so one listed boss is sufficient.
               if(matched && recorded >= targetCount)
               {
                  current.taskState = 1;
               }
            }
            liveTask = UserModelManager.getIns().getCurretPlayerInfo().taskListVo.getTaskInfoById(int(current.taskId));
            if(liveTask)
            {
               liveTask.taskState = int(current.taskState);
               liveTask.taskDataVo.buildFromObject(current.taskData);
               liveTask.updateTaskData();
            }
         }
         while(num < curSave.copyHistory.length)
         {
            if(curSave.copyHistory[num].id == param.dungeonId)
            {
               curSave.copyHistory[num].num += 1;
               break;
            }
            num++;
         }
         if(num >= curSave.copyHistory.length)
         {
            LocalHold.show("没有查询到关卡数据,直接新增");
            obj = new Object();
            obj.id = param.dungeonId;
            obj.num = 1;
            obj.level = 1;
            curSave.copyHistory.push(obj);
         }
         AddRecordNewManager();
         LocalHold.saveDataAll();
      }
      
      // Type 3 main quests store a count per monster, not a single mobKilled.
      // Each sync contains the whole run. Scan it independently per objective
      // and cap counts so a repeated sync cannot count the same kills twice.
      private static function updateMainKills(task:Object, config:Object, kills:Array) : void
      {
         var targets:Array = config.targetIdList.split(";");
         var needed:Array = config.targetNumList.split(";");
         if(!task.taskData || targets.length != needed.length) return;
         var counts:Array = task.taskData.killedList as Array;
         if(!counts) return;
         var complete:Boolean = true;
         for(var i:int = 0; i < targets.length; i++)
         {
            var target:int = int(targets[i]);
            var required:int = int(needed[i]);
            if(target <= 0 || required <= 0) return;
            var hits:int = 0;
            for each(var id:int in kills)
            {
               if(id == target && ++hits >= required) break;
            }
            // Older saves used the string returned by split, e.g. "1".
            counts[i] = int(Math.min(required,Math.max(int(counts[i]),hits)));
            if(counts[i] < required) complete = false;
         }
         if(complete) task.taskState = 1;
      }

      public static function checkTask(ids:Array = null, monsterSync:Boolean = false) : *
      {
         var curSave:Object = LocalServerMethod.curSave;
         var i:int = 0;
         var taskId:int = 0;
         var j:int = 0;
         LocalHold.showMsg("查询任务信息 任务数量 " + curSave.curTasks.length);
         while(i < curSave.curTasks.length)
         {
            if(curSave.curTasks[i] && curSave.curTasks[i].taskId)
            {
               taskId = int(curSave.curTasks[i].taskId);
               var task:* = curSave.curTasks[i];
               var taskConfig:* = TaskModelManager.getIns().getTaskVoById(taskId);
               if(taskConfig.taskClass == 3)
               {
                  ++i;
                  continue;
               }
               if(taskConfig.taskType == 0)
               {
                  LocalHold.show("主要是通过某些关卡boss dungeonCnt");
                  // Historical clears must not satisfy a newly accepted task.
                  // Use only the progress stored on this active task.
                  var dungeonNeeded:int = int(taskConfig.targetNum);
                  if(dungeonNeeded > 0 && int(task.taskData.dungeonCnt) >= dungeonNeeded)
                  {
                     task.taskData.dungeonCnt = dungeonNeeded;
                     task.taskState = 1;
                  }
               }
               else if(taskConfig.taskType == 1)
               {
                  LocalHold.show("一般是击败某些boss,指定数量  mobKilled = targetNum");
                  if(ids)
                  {
                     j = 0;
                     while(j < ids.length)
                     {
                        if(ids[j] == taskConfig.targetId)
                        {
                           var _loc13_:* = task.taskData;
                           var _loc14_:int = int(taskConfig.targetNum);
                           _loc13_.mobKilled = _loc14_ > 0 ? Math.min(_loc14_,int(_loc13_.mobKilled) + 1) : int(_loc13_.mobKilled) + 1;
                           if(_loc14_ <= 0 || int(task.taskData.mobKilled) >= _loc14_)
                           {
                              task.taskState = 1;
                           }
                        }
                        j++;
                     }
                  }
               }
               else if(taskConfig.taskType == 2)
               {
                  LocalHold.show("收集任务  collectedNum = targetNum");
                  if(ids)
                  {
                     j = 0;
                     while(j < ids.length)
                     {
                        if(ids[j] == taskConfig.targetId)
                        {
                           _loc13_ = task.taskData;
                           _loc14_ = int(taskConfig.targetNum);
                           _loc13_.collectedNum = _loc14_ > 0 ? Math.min(_loc14_,int(_loc13_.collectedNum) + 1) : int(_loc13_.collectedNum) + 1;
                           if(_loc14_ <= 0 || int(task.taskData.collectedNum) >= _loc14_)
                           {
                              task.taskState = 1;
                           }
                        }
                        j++;
                     }
                  }
               }
               else if(taskConfig.taskClass == 0 && taskConfig.taskType == 3)
               {
                  if(monsterSync) updateMainKills(task,taskConfig,ids);
               }
               else
               {
                  LocalHold.show("悬赏任务 一般是击败某些boss  targetIdList 中,一般不止一个");
                  if(ids)
                  {
                     j = 0;
                     var targetIdList:* = taskConfig.targetIdList.split(";");
                     var targetNumList:* = taskConfig.targetNumList.split(";");
                     var killList:* = task.taskData.killedList;
                     var k:int = 0;
                     var isFinish:Boolean = true;
                     while(k < targetIdList.length)
                     {
                        if(!killList[k])
                        {
                           killList[k] = 0;
                        }
                        while(j < ids.length)
                        {
                           if(targetIdList[k] == ids[j])
                           {
                              killList[k] = Number(killList[k]) + 1;
                           }
                           j++;
                        }
                        if(killList[k] >= targetNumList[k])
                        {
                           killList[k] = targetNumList[k];
                        }
                        else
                        {
                           isFinish = false;
                        }
                        k++;
                     }
                     task.taskData.killedList = killList;
                     if(isFinish)
                     {
                        task.taskState = 1;
                     }
                  }
               }
               i++;
            }
         }
         AddRecordNewManager();
      }
      
      public static function handoverTask(param:Object) : *
      {
         LocalHold.showMsg("获取任务完成奖励");
         var curSave:Object = LocalServerMethod.curSave;
         var taskId:* = param.taskId;
         var activeTask:Object = null;
         var activeIndex:int = 0;
         while(activeIndex < curSave.curTasks.length)
         {
            if(int(curSave.curTasks[activeIndex].taskId) == int(taskId))
            {
               activeTask = curSave.curTasks[activeIndex];
               break;
            }
            activeIndex++;
         }
         if(activeTask == null || int(activeTask.taskState) != 1)
         {
            return {"code":400,"taskId":taskId,"message":"任务尚未完成或已领取"};
         }
         var task:* = LocalServerPlayerHandler.getObjFromArrayById("taskId",taskId,curSave.oldTasks);
         if(task == null)
         {
            task = {
               "taskId":taskId,
               "num":1
            };
         }
         else
         {
            var _loc9_:* = task;
            var _loc10_:Number = Number(_loc9_.num) + 1;
            _loc9_.num = _loc10_;
         }
         if(taskId < 2008601)
         {
            curSave.oldTasks.push(task);
         }
         LocalHold.show("查询任务奖励,并添加返回");
         var taskConfig:* = TaskModelManager.getIns().getTaskVoById(taskId);
         var roleNum:int = LocalServerMethod.getRoleNum(curSave.p1.charID);
         var rewardId:* = taskConfig["rewardId" + roleNum];
         var ret:* = LocalServerUseItemHandler.getReword(rewardId);
         ret.taskId = taskId;
         if(activeIndex >= 0)
         {
            curSave.curTasks.splice(activeIndex,1);
         }
         AddRecordNewManager();
         LocalHold.saveDataAll();
         return ret;
      }
      
      public static function deleteTask(param:Object) : *
      {
         LocalHold.showMsg("取消任务");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         ret.task = LocalServerPlayerHandler.getObjFromArrayById("taskId",param.taskId,curSave.curTasks);
         return ret;
      }
      
      // A repeated acceptance tracks the same kills. Preserve the strongest
      // progress per objective, without adding counters or granting completion.
      private static function mergeMainProgress(keep:Object, other:Object) : void
      {
         if(!other) return;
         for each(var key:String in ["dungeonCnt","mobKilled","collectedNum"])
         {
            if(int(other[key]) > int(keep[key])) keep[key] = other[key];
         }
         if(!(other.killedList is Array)) return;
         if(!(keep.killedList is Array)) keep.killedList = [];
         for(var i:int = 0; i < other.killedList.length; ++i)
         {
            var next:* = other.killedList[i];
            var prev:* = keep.killedList[i];
            var count:int = next && next.hasOwnProperty("num") ? int(next.num) : int(next);
            var prior:int = prev && prev.hasOwnProperty("num") ? int(prev.num) : int(prev);
            if(count > prior) keep.killedList[i] = next;
         }
      }

      public static function normalizeMainTasks(active:Array, history:Array) : void
      {
         if(!active || !history) return;
         var claimed:Object = {};
         var slots:Object = {};
         for each(var old:Object in history)
         {
            if(old) claimed[int(old.taskId)] = true;
         }
         for(var i:int = 0; i < active.length; ++i)
         {
            var row:Object = active[i];
            if(!row) continue;
            var id:int = int(row.taskId);
            var config:Object = TaskModelManager.getIns().getTaskVoById(id);
            if(!config || config.taskClass != 0 || config.isRepeat) continue;
            if(!claimed[id])
            {
               if(!slots.hasOwnProperty(id))
               {
                  slots[id] = i;
                  continue;
               }
               var previous:Object = active[slots[id]];
               if(int(row.taskState) > int(previous.taskState)) previous.taskState = row.taskState;
               if(!previous.taskData) previous.taskData = row.taskData;
               else mergeMainProgress(previous.taskData,row.taskData);
            }
            active.splice(i--,1);
         }
      }

      public static function startTask(param:Object) : *
      {
         LocalHold.showMsg("发起新任务");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var taskConfig:* = TaskModelManager.getIns().getTaskVoById(param.taskId);
         ret.taskData = [];
         if(taskConfig.taskClass == 0 && !taskConfig.isRepeat)
         {
            if(LocalServerPlayerHandler.getObjFromArrayById("taskId",param.taskId,curSave.oldTasks,false))
            {
               return {"code":400,"taskId":param.taskId,"message":"主线任务已领取"};
            }
            for each(var active:Object in curSave.curTasks)
            {
               if(active && int(active.taskId) == int(param.taskId))
               {
                  ret.taskData.push(active);
                  return ret;
               }
            }
         }
         var task:Object = {
            "taskId":param.taskId,
            "taskState":0,
            "taskData":{
               "mobKilled":0,
               "dungeonCnt":0,
               "collectedNum":0,
               "killListString":taskConfig.targetDescribe,
               "killedList":[0,0,0,0,0]
            }
         };
         if(taskConfig.taskType == 0 && taskConfig.taskClass != 3)
         {
            var task_old:Object = LocalServerPlayerHandler.getObjFromArrayById("taskId",param.taskId,curSave.oldTasks);
            if(task_old != null)
            {
               curSave.oldTasks.push(task_old);
               LocalHold.showMsg("主线任务只完成一次即可: ");
               return ret;
            }
         }
         ret.taskData.push(task);
         curSave.curTasks.push(task);
         if(param.taskId == 63)
         {
            checkTask();
         }
         return ret;
      }
      
      public static function AddRecordNewManager() : *
      {
         var curSave:Object;
         var RecordNewObj:Object;
         var i:*;
         LocalHold.showMsg("更新游戏数据: RecordNewManager");
         curSave = LocalServerMethod.curSave;
         RecordNewObj = JSON.parse(LocalServerMethod.getConfigStr("RecordNewManager"));
         LocalHold.showMsg("缎带");
         for(i in RecordNewObj)
         {
            if(curSave[i])
            {
               RecordNewObj[i] = curSave[i];
            }
         }
         LocalHold.showMsg("更新游戏数据: ddd");
         RecordNewObj.sword = curSave.sword;
         RecordNewObj.swordShi = curSave.swordShi;
         RecordNewObj.swordYi = curSave.swordYi;
         RecordNewObj.task.curTasks = curSave.curTasks;
         RecordNewObj.task.oldTasks = curSave.oldTasks;
         try
         {
            LocalHold.showMsg("更新游戏数据: dddf");
            RecordNewManager.getIns().setData(RecordNewObj);
         }
         catch(e:Error)
         {
         }
      }
   }
}

