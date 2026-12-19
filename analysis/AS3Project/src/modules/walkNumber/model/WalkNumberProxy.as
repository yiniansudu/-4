package modules.walkNumber.model
{
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.GridEventsVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.UpdateVo;
   import modules.mazeTwo.model.MazeTwoModelManager;
   
   public class WalkNumberProxy extends RequestProxy
   {
      
      public static const NAME:String = "WalkNumberProxy";
      
      public function WalkNumberProxy(param1:String = null, param2:Object = null)
      {
         super("WalkNumberProxy",param2);
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getGridActiveInfoNew",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         param1.gridInfo["now"] = param1.now;
         WalkNumberManager.getIns().initData(param1.gridInfo);
         facade.sendNotification("UPDATE_WALK_DATA");
      }
      
      public function getItem(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getGridActiveItem",getItemBack,param1);
      }
      
      private function getItemBack(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.itemId,param1.itemNum,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         this.alert(0,"领取成功");
         facade.sendNotification("UPDATE_GET_SAIZI",param1);
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.goGrid",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         WalkNumberManager.getIns().updateCurGrid(param1.gridInfo);
         facade.sendNotification("CMD_REMOVE_PROP",{"removeItems":[{
            "id":param1.costItem,
            "num":1
         }]});
         param1["showTips"] = false;
         if(param1.itemId)
         {
            param1["items"] = [{
               "id":param1.itemId,
               "count":param1.itemNum
            }];
         }
         if(param1.totalSpirit)
         {
            param1["addSpirit"] = param1.totalSpirit - UserModelManager.getIns().getCurretPlayerInfo().spirit;
         }
         this.updateSaveData(param1);
         facade.sendNotification("START_GO",param1);
      }
      
      public function removeCd(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.removeActiveCD",removeCdBack,param1);
      }
      
      private function removeCdBack(param1:Object) : void
      {
         this.alert(0,"成功消除等待时间");
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         WalkNumberManager.getIns().remainTime = 1;
      }
      
      public function showReward(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc6_:GridEventsVo = null;
         var _loc2_:BuffSceneConfigVo = null;
         var _loc4_:Number = NaN;
         var _loc3_:String = "";
         if(param1.eventsId)
         {
            _loc5_ = int(param1.eventsId[param1.eventsId.length - 1]);
            if(_loc5_ > 0 && _loc5_ < 100)
            {
               _loc6_ = MazeTwoModelManager.getIns().getGridEventsVoById(_loc5_);
               _loc3_ = _loc6_.describe;
            }
         }
         if(param1.itemId)
         {
            _loc3_ += ItemVoManager.getIns().getPropName(param1.itemId) + param1.itemNum + "个";
         }
         if(param1.buffs)
         {
            _loc2_ = ItemVoManager.getIns().getBuffSceneConfigVoById(param1.buffId);
            _loc3_ += _loc2_.name;
         }
         if(param1.totalSpirit)
         {
            _loc4_ = Number(param1["addSpirit"] || 0);
            if(_loc4_ > 0)
            {
               _loc3_ += _loc4_ + "灵魂";
            }
         }
         if(_loc3_ != "")
         {
            this.alert(0,_loc3_);
         }
      }
   }
}

