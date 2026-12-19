package modules.swordYi.model
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.ClickRoleHead;
   import models.proxys.RequestProxy;
   import modules.sword.model.SwordModelManager;
   import modules.utils.Unify;
   
   public class SwordYiProxy extends RequestProxy
   {
      
      public static const NAME:String = "SwordYiProxy";
      
      public function SwordYiProxy(param1:String = null, param2:Object = null)
      {
         super("SwordYiProxy",param2);
      }
      
      public function updageShi(param1:Object) : void
      {
         sendMessage("scene.swordHandler.upSwordShiLv",updageShiBack,param1);
      }
      
      private function updageShiBack(param1:Object) : void
      {
         SwordModelManager.getIns().updateSwordShiYi(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_SWORD");
      }
      
      public function updageYi(param1:Object) : void
      {
         sendMessage("scene.swordHandler.upSwordYiLv",updageYiBack,param1);
      }
      
      private function updageYiBack(param1:Object) : void
      {
         SwordModelManager.getIns().upgradeSwordYi(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_SWORD");
      }
      
      public function equipShi(param1:Object) : void
      {
         sendMessage("scene.swordHandler.equipSwordShi",equipShiBack,param1);
      }
      
      private function equipShiBack(param1:Object) : void
      {
         SwordModelManager.getIns().updateBody(param1.sword,ClickRoleHead.pNum);
         facade.sendNotification("UPDATE_SWORD");
      }
      
      public function resetYi(param1:Object) : void
      {
         var send:*;
         var data:Object = param1 || {};
         SimpleTextLog.getIns().log("SWORDYI_PROXY_RESET_YI data=" + describeData(data));
         send = function():void
         {
            SimpleTextLog.getIns().log("SWORDYI_PROXY_SEND route=refinedSwordYi data=" + describeData(data));
            sendMessageSPWByType("scene.swordHandler.refinedSwordYi",resetShiBack,data,true);
         };
         if(data.cost)
         {
            SimpleTextLog.getIns().log("SWORDYI_PROXY_FASTBUY id=" + data.cost.id + " count=" + data.cost.count);
            Unify.checkAndFastBuy(data.cost.id,data.cost.count,send);
         }
         else
         {
            send();
         }
      }
      
      private function resetShiBack(param1:Object) : void
      {
         SimpleTextLog.getIns().log("SWORDYI_PROXY_RESET_BACK_RESPONSE data=" + describeData(param1));
         if(param1 == null || int(param1.code) != 200 || param1.attr == null)
         {
            SimpleTextLog.getIns().log("SWORDYI_PROXY_RESET_BACK_INVALID");
            return;
         }
         var swordYi:Object = SwordModelManager.getIns().getSwordYi();
         var oldAttr:Object = this.cloneAttr(swordYi && swordYi.attr ? swordYi.attr : null);
         var newAttr:Object = param1 && param1.attr ? param1.attr : param1;
         SimpleTextLog.getIns().log("SWORDYI_RESET_BACK old=" + this.describeAttr(oldAttr) + " new=" + this.describeAttr(newAttr));
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_RESET",newAttr);
      }
      
      private function cloneAttr(param1:Object) : Object
      {
         var key:String = null;
         var result:Object = {};
         if(param1 == null)
         {
            return result;
         }
         for(key in param1)
         {
            result[key] = param1[key];
         }
         return result;
      }
      
      private function describeAttr(param1:Object) : String
      {
         var result:String = "";
         var key:String = null;
         if(param1 == null)
         {
            return "null";
         }
         for(key in param1)
         {
            if(result.length > 0)
            {
               result += ",";
            }
            result += key + "=" + param1[key];
         }
         return result.length > 0 ? result : "empty";
      }
      
      public function resetYi2(param1:Object) : void
      {
         SimpleTextLog.getIns().log("SWORDYI_PROXY_RESET_YI2 data=" + describeData(param1));
         sendMessage("scene.swordHandler.replaceSwordYiAttr",resetShi2Back,param1);
      }
      
      private function resetShi2Back(param1:Object) : void
      {
         SimpleTextLog.getIns().log("SWORDYI_PROXY_RESET_YI2_RESPONSE data=" + describeData(param1));
         if(param1 == null || int(param1.code) != 200 || param1.swordYi == null)
         {
            SimpleTextLog.getIns().log("SWORDYI_PROXY_RESET_YI2_INVALID");
            return;
         }
         SwordModelManager.getIns().updateSwordShiYi(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_RESET_SURE");
      }
      
      private function describeData(param1:Object) : String
      {
         var result:String = "";
         var key:String = null;
         if(param1 == null)
         {
            return "null";
         }
         for(key in param1)
         {
            if(result.length > 0)
            {
               result += ",";
            }
            result += key + "=" + param1[key];
         }
         return result.length > 0 ? result : "empty";
      }
   }
}

