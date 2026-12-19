package modules.wardRobe.model
{
   import models.managers.ClickRoleHead;
   import models.proxys.RequestProxy;
   
   public class WardRobeProxy extends RequestProxy
   {
      
      public static const NAME:String = "WardRobeProxy";
      
      public function WardRobeProxy(param1:String = null, param2:Object = null)
      {
         super("WardRobeProxy",param2);
      }
      
      public function active(param1:Object) : void
      {
         sendMessage("scene.equipHandler.activeWardRobe",activeBack,param1);
      }
      
      private function activeBack(param1:Object) : void
      {
         alert(0,"激活成功");
         WardRobeManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ACTIVE_BAG");
         LocalHold.show("激活后直接装备");
         ClickRoleHead.userVo.equipments[param1.part] = param1.id;
         putOnBack(param1);
      }
      
      public function putOn(param1:Object) : void
      {
         var _loc2_:String = WardRobeManager.getIns().getPartByHeart(param1.part);
         if(WardRobeManager.getIns().checkPartAndHeart(_loc2_))
         {
            param1["part"] = _loc2_;
            sendMessage("scene.equipHandler.equipWardRobe",putOnBack,param1);
         }
      }
      
      private function putOnBack(param1:Object) : void
      {
         param1["type"] = 1;
         facade.sendNotification("CMD_UPDATE_USER",param1);
      }
      
      public function takeOff(param1:Object) : void
      {
         var _loc4_:String = WardRobeManager.getIns().getPartByHeart(param1.part);
         var _loc3_:int = ClickRoleHead.heart;
         var _loc2_:Number = Number(ClickRoleHead.userVo.equipments[_loc4_]);
         if(_loc2_ == param1.id)
         {
            if(WardRobeManager.getIns().checkPartAndHeart(_loc4_))
            {
               param1["part"] = _loc4_;
               sendMessage("scene.equipHandler.unEquipWardRobe",takeOffBack,param1);
            }
         }
         else
         {
            alert(184,"当前心法与位置不一至");
         }
      }
      
      private function takeOffBack(param1:Object) : void
      {
         param1["type"] = -1;
         facade.sendNotification("CMD_UPDATE_USER",param1);
      }
   }
}

