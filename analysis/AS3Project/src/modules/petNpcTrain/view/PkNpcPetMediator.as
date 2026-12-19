package modules.petNpcTrain.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PkNpcPetMediator extends Mediator
   {
      
      private var _viewer:PkNpcPetView;
      
      private var container:Sprite;
      
      public function PkNpcPetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PkNpcPetView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_tz").addEventListener("click",onClick);
         _viewer.getBtn("btn_gm").addEventListener("click",onClick);
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         _viewer.removeFromParent();
         facade.sendNotification("OPEN_PET_LAYOUT");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var proxy:RequestProxy;
         var send:*;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "btn_tz":
               if(_viewer.hasPk())
               {
                  facade.sendNotification("CMD_GO_PET_NPC_PK",_viewer.data);
                  facade.sendNotification(Const.CLOSE_MODULE);
               }
               break;
            case "btn_gm":
               send = function():void
               {
                  _viewer.buyUpdate();
               };
               proxy = new RequestProxy();
               proxy.fastBuyItem({
                  "itemId":_viewer.buyItemId,
                  "backFun":send,
                  "totalNum":1
               });
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PK_NPC_PET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PK_NPC_PET" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_tz").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("change",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

