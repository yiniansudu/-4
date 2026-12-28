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
            checkTask(param.killMonsters);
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
            var wanted:Object = TaskModelManager.getIns().getTaskVoById(current.taskId);
            if(wanted && wanted.taskClass == 3 && wanted.targetId == param.dungeonId)
            {
               current.taskState = 1;
               current.taskData.dungeonCnt = 1;
            }
         }
         var num:int = 0;
         while(num < curSave.copyHistory.length)
         {
            if(curSave.copyHistory[num].id == param.dungeonId)
            {
               curSave.copyHistory[num].num += 1;
               return;
            }
            num++;
         }
         LocalHold.show("没有查询到关卡数据,直接新增");
         var obj:Object = new Object();
         obj.id = param.dungeonId;
         obj.num = 1;
         obj.level = 1;
         curSave.copyHistory.push(obj);
         checkTask();
      }
      
      public static function checkTask(ids:Array = null) : *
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
                  j = 0;
                  while(j < curSave.copyHistory.length)
                  {
                     if(curSave.copyHistory[j].id == taskConfig.targetId)
                     {
                        task.taskState = 1;
                        task.taskData.dungeonCnt = 1;
                     }
                     j++;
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
                           var _loc14_:Number = Number(_loc13_.mobKilled) + 1;
                           _loc13_.mobKilled = _loc14_;
                           if(task.taskData.mobKilled == taskConfig.targetNum)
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
                           _loc14_ = Number(_loc13_.collectedNum) + 1;
                           _loc13_.collectedNum = _loc14_;
                           if(task.taskData.collectedNum == taskConfig.targetNum)
                           {
                              task.taskState = 1;
                           }
                        }
                        j++;
                     }
                  }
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
         LocalServerPlayerHandler.getObjFromArrayById("taskId",taskId,curSave.curTasks);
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
      
      public static function startTask(param:Object) : *
      {
         LocalHold.showMsg("发起新任务");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var taskConfig:* = TaskModelManager.getIns().getTaskVoById(param.taskId);
         ret.taskData = [];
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

