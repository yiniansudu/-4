package modules.dragonBoat.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.dragonBoat.model.DragonBoatManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class DragonBoatRewardMediator extends Mediator
   {
      
      private var _viewer:DragonBoatRewardView;
      
      private var container:Sprite;
      
      private var getBody:Object;
      
      private var proxy:RequestProxy;
      
      public function DragonBoatRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new DragonBoatRewardView();
         proxy = new RequestProxy();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_lqjl").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("event-click",onSend);
      }
      
      private function onSend(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.holidayHandler.getDragonBoatReward",backReward,{
            "id":_viewer.id,
            "index":param1.data.index
         });
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var send:* = function():void
         {
            var _loc1_:int = int(indexs[i]);
            proxy.sendMessage("scene.holidayHandler.getDragonBoatReward",cbSend,{
               "id":_viewer.id,
               "index":_loc1_
            });
         };
         var cbSend:* = function(param1:Object):void
         {
            if(param1.items.items.length > 0)
            {
               items.push(param1.items.items[0]);
            }
            if(param1.items.feathers.length > 0)
            {
               feathers.push(param1.items.feathers[0]);
            }
            i = i + 1;
            if(i < indexs.length)
            {
               send();
            }
            else
            {
               param1.items = {
                  "items":items,
                  "feathers":feathers
               };
               backReward(param1);
            }
         };
         var indexs:Array = _viewer.indexs;
         var i:int = 0;
         var items:Array = [];
         var feathers:Array = [];
         send();
      }
      
      private function backReward(param1:Object) : void
      {
         DragonBoatManager.getIns().updateData(param1);
         facade.sendNotification("CMD_GET_REWARD",param1.items);
         facade.sendNotification("UPDATE");
         _viewer.update(getBody);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DBOAT_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_DBOAT_REWARD" === _loc2_)
         {
            container.addChild(_viewer);
            getBody = param1.getBody();
            _viewer.update(getBody);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_lqjl").removeEventListener("click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

