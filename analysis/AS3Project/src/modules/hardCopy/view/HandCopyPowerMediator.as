package modules.hardCopy.view
{
   import modules.collect.view.CollectPowerMediator;
   
   public class HandCopyPowerMediator extends CollectPowerMediator
   {
      
      public function HandCopyPowerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         _viewer = new HandCopyPowerView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY_POWER",onSendMessage);
         _viewer.newAddEventListener("goshop",onSendMessage);
      }
   }
}

