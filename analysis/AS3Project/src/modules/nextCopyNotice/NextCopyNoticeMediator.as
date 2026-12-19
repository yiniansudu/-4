package modules.nextCopyNotice
{
   import flash.events.Event;
   import modules.MediatorBasic;
   
   public class NextCopyNoticeMediator extends MediatorBasic
   {
      
      private var _viewer:NextCopyNoticeModule;
      
      private var data:Object;
      
      public function NextCopyNoticeMediator(param1:String = null, param2:Object = null)
      {
         NAME = "NextCopyNoticeMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as NextCopyNoticeModule;
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:Event) : void
      {
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

