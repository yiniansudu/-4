package modules.whacAMole
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import modules.MediatorBasic;
   
   public class WhacAMoleMediator extends MediatorBasic
   {
      
      private var _viewer:WhacAMoleModule;
      
      public function WhacAMoleMediator(param1:String = null, param2:Object = null)
      {
         NAME = "WhacAMoleMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as WhacAMoleModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_close").visible = false;
         _viewer.backFunction = backFunction;
      }
      
      public function backFunction(param1:int) : void
      {
         var _loc2_:Object = {
            "name":NAME,
            "type":param1
         };
         facade.sendNotification("nfCloseSmallGame",_loc2_);
         removeMySelf();
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
      }
   }
}

