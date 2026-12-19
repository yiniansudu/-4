package modules.doubleNinthDay.model
{
   import models.proxys.RequestProxy;
   import models.vo.module.ChongYangHelpVo;
   import modules.utils.Unify;
   
   public class DNDProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetElfProxy";
      
      public static var helpVo:ChongYangHelpVo;
      
      private var entityId:String;
      
      public function DNDProxy(param1:String = null, param2:Object = null)
      {
         super("PetElfProxy",param2);
         helpVo = Unify.vo(1,"ChongYangHelp.xml");
      }
      
      public function getSignInInfo(param1:Object) : void
      {
         sendMessage("scene.playerThirdHandler.getSignInfo",getSignInInfoBack,param1);
      }
      
      private function getSignInInfoBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_SIGNIN",param1);
      }
      
      public function signIn(param1:Object) : void
      {
         sendMessage("scene.playerThirdHandler.sign",signInBack,param1);
      }
      
      private function signInBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_SIGNIN",param1.signDay);
      }
      
      public function evolve(param1:Object) : void
      {
         entityId = param1.entityId;
         sendMessage("scene.equipHandler.equipmentEvolve",evolveBack,param1);
      }
      
      private function evolveBack(param1:Object) : void
      {
         Unify.currPlayer.equipsBag.removeItemByEntityId(entityId);
         if(param1.evolveEquipmentId)
         {
            Unify.currPlayer.equipsBag.removeItemByEntityId(param1.evolveEquipmentId);
         }
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ADVANCE");
      }
   }
}

