package modules.summerSurfing.model
{
   import models.managers.LocalDataManager;
   import models.proxys.RequestProxy;
   
   public class SumSurProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetElfProxy";
      
      public function SumSurProxy(param1:String = null, param2:Object = null)
      {
         super("PetElfProxy",param2);
      }
      
      public static function isTwoPreson() : Boolean
      {
         var _loc1_:Object = LocalDataManager.getIns().getData("summerSurfing");
         if(_loc1_ && _loc1_.state)
         {
            return _loc1_.state == 2;
         }
         return false;
      }
      
      public function toaHun(param1:Object) : void
      {
         sendMessage("scene.soulHandler.refine",toaHunBack,param1);
      }
      
      private function toaHunBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_SOUL_AND_BAG",param1.soul);
         facade.sendNotification("UPDATE_LUCK",param1.luck);
         this.alert(0,"铸魂成功");
      }
   }
}

