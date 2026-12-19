package modules.tenWater
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.utils.setTimeout;
   import modules.MediatorBasic;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TenWaterMediator extends MediatorBasic
   {
      
      private var _viewer:TenWaterModule;
      
      public function TenWaterMediator(param1:String = null, param2:Object = null)
      {
         NAME = "TenWaterMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as TenWaterModule;
         super.onRegister();
         _viewer.getBtn("btn_close").visible = false;
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:int) : void
      {
         var type:int = param1;
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               var _loc1_:Object = {
                  "name":NAME,
                  "type":type
               };
               facade.sendNotification("nfCloseSmallGame",_loc1_);
               removeMySelf();
            };
         })(),3000);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:Object = null;
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc4_:String = _loc3_.name;
         if("btn_close" === _loc4_)
         {
            _loc2_ = {
               "name":NAME,
               "type":4
            };
            facade.sendNotification("nfCloseSmallGame",_loc2_);
            facade.removeMediator(NAME);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
      }
   }
}

