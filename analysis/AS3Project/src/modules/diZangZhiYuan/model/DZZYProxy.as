package modules.diZangZhiYuan.model
{
   import models.proxys.RequestProxy;
   
   public class DZZYProxy extends RequestProxy
   {
      
      public static const NAME:String = "DCZYProxy";
      
      public function DZZYProxy(param1:String = null, param2:Object = null)
      {
         super("DCZYProxy",param2);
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

