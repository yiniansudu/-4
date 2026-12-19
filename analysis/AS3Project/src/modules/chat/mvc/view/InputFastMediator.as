package modules.chat.mvc.view
{
   import flash.display.Sprite;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.chat.mvc.model.ChatModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class InputFastMediator extends Mediator
   {
      
      private var _viewer:InputFastView;
      
      private var container:Sprite;
      
      public function InputFastMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new InputFastView();
         _viewer.newAddEventListener("event-click",onClickSend);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INPUTFAST","CLOSE_INPUTFAST","showbg","hidebg"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_INPUTFAST":
               container.addChild(_viewer);
               break;
            case "CLOSE_INPUTFAST":
               _viewer.removeFromParent();
               break;
            case "showbg":
               _viewer.visible = true;
               break;
            case "hidebg":
               _viewer.visible = false;
         }
      }
      
      protected function onClickSend(param1:MoonEvent) : void
      {
         var _loc5_:String = null;
         var _loc3_:RequestProxy = null;
         var _loc2_:String = "<rtf><text>" + param1.data + "</text></rtf>";
         var _loc4_:Object = {
            "scope":"team",
            "content":_loc2_,
            "uid":GameData.uid,
            "from":GameData.playName
         };
         if(ChatModelManager.getIns().isTeamChat)
         {
            _loc5_ = "room.awaitHandler.chat";
            _loc4_["roomId"] = ChatModelManager.getIns().roomId;
            _loc3_ = new RequestProxy();
            _loc3_.sendMessage(_loc5_,null,_loc4_);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         _viewer.dispose();
         _viewer = null;
      }
   }
}

