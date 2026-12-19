package modules.everyDayActive.model
{
   import flash.utils.setTimeout;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.LevelModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.RequestVO;
   import models.vo.module.LivenessVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EveryDayProxy extends Proxy
   {
      
      public static const NAME:String = "EveryDayProxy";
      
      public static const ids:Array = [30,60,90,120,150,450,1050];
      
      private var _everyDayVo:EveryDayVo = new EveryDayVo();
      
      public function EveryDayProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         setEveryDayVo();
      }
      
      protected function sendMessage(param1:String, param2:Function, param3:Object = null) : void
      {
         if(param3 == null)
         {
            param3 = {};
         }
         var _loc4_:RequestVO = new RequestVO(param1,param3,param2);
         _loc4_.allwayCallBack = allwayCallBack;
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function allwayCallBack(param1:Object) : void
      {
         if(param1.code != 200)
         {
            facade.sendNotification("CLOSE_COVER");
         }
      }
      
      public function openModule(param1:LivenessVo, param2:String, param3:String) : void
      {
         var _loc5_:LevelConfigVO = null;
         var _loc4_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         if(param1.startType == 1)
         {
            if(_loc4_.p1.level < param1.startConditions)
            {
               CreateComponent.createAutoWarnBar("等级需要达到" + param1.startConditions + "级才可前往");
               return;
            }
         }
         else
         {
            _loc5_ = LevelModelManager.getIns().getLevelByID(param1.startConditions);
            if(_loc5_.passNum == 0)
            {
               CreateComponent.createAutoWarnBar("需要通关" + _loc5_.name + "副本才可前往");
               return;
            }
         }
         facade.sendNotification(Const.CLOSE_MODULE);
         if(param3 == "-1")
         {
            facade.sendNotification(param2);
         }
         else if(param3 == "isHuLuShou")
         {
            facade.sendNotification(param2,{"isHuLuShou":true});
         }
         else if(param2 == "OPEN_MODULE")
         {
            Unify.openModule(param3);
         }
         else
         {
            facade.sendNotification(param2,param3);
         }
      }
      
      public function getActivePoint(param1:Object) : void
      {
         sendMessage("scene.livenessHandler.getLivenessPoint",backFunction,param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.livenessHandler.getReward",backRewardFunction,param1);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:int = param1.liveness.dayActivePoint - RecordNewManager.getIns().liveness.dayActivePoint;
         CreateComponent.createAutoWarnBar("活跃度+" + _loc2_);
         updateData(param1);
      }
      
      private function backRewardFunction(param1:Object) : void
      {
         facade.sendNotification("CMD_GET_REWARD",param1);
         updateData(param1);
      }
      
      private function updateData(param1:Object) : void
      {
         RecordNewManager.getIns().setLiveness(param1.liveness);
         setEveryDayVo();
         facade.sendNotification("EVERY_DAY_ACTION_UPDATE");
      }
      
      public function setEveryDayVo() : void
      {
         _everyDayVo.buildFromObject(RecordNewManager.getIns().liveness);
      }
      
      public function get everyDayVo() : EveryDayVo
      {
         return _everyDayVo;
      }
      
      public function get hasCanReward() : Boolean
      {
         var _loc7_:Object = null;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:Object = _everyDayVo.tasks;
         for(var _loc5_:String in _loc4_)
         {
            _loc7_ = _loc4_[_loc5_];
            if(_loc7_.isCompleted == 1)
            {
               return true;
            }
         }
         var _loc3_:Array = EveryDayProxy.ids;
         var _loc2_:int = 300;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc1_ = int(_loc3_[_loc6_]);
            if(everyDayVo.dayActivePoint >= _loc1_)
            {
               if(!(everyDayVo.dayRewardHistory && everyDayVo.dayRewardHistory[_loc1_]))
               {
                  return true;
               }
            }
            else if(_loc1_ > _loc2_ && everyDayVo.activePoint >= _loc1_)
            {
               if(!(everyDayVo.weekRewardHistory && everyDayVo.weekRewardHistory[_loc1_]))
               {
                  return true;
               }
            }
            _loc6_++;
         }
         return false;
      }
      
      public function getAllReward() : void
      {
         var _loc4_:Object = null;
         var _loc7_:Object = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         if(Unify.currPlayer.itemsBag.hasEmptyNum <= 0)
         {
            Unify.alert(0,"道具背包空间不足");
            facade.sendNotification("CLOSE_COVER");
            return;
         }
         if(hasCanReward)
         {
            _loc4_ = _everyDayVo.tasks;
            for(var _loc5_:String in _loc4_)
            {
               _loc7_ = _loc4_[_loc5_];
               if(_loc7_.isCompleted == 1)
               {
                  delayGetReward({"id":_loc7_.id});
                  return;
               }
            }
            _loc3_ = EveryDayProxy.ids;
            _loc2_ = 300;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc1_ = int(_loc3_[_loc6_]);
               if(everyDayVo.dayActivePoint >= _loc1_)
               {
                  if(!(everyDayVo.dayRewardHistory && everyDayVo.dayRewardHistory[_loc1_]))
                  {
                     delayGetReward({
                        "type":0,
                        "id":_loc1_
                     },1);
                     return;
                  }
               }
               else if(_loc1_ > _loc2_ && everyDayVo.activePoint >= _loc1_)
               {
                  if(!(everyDayVo.weekRewardHistory && everyDayVo.weekRewardHistory[_loc1_]))
                  {
                     delayGetReward({
                        "type":1,
                        "id":_loc1_
                     },1);
                     return;
                  }
               }
               _loc6_++;
            }
         }
         else
         {
            facade.sendNotification("CLOSE_COVER");
         }
      }
      
      public function delayGetReward(param1:Object, param2:int = 0) : void
      {
         if(param2 == 0)
         {
            getActivePoint(param1);
         }
         else
         {
            getReward(param1);
         }
         setTimeout(getAllReward,1000);
      }
   }
}

