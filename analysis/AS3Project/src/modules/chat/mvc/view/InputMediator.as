package modules.chat.mvc.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.proxys.RequestProxy;
   import modules.chat.mvc.model.ChatModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class InputMediator extends Mediator
   {
      
      private var _viewer:InputView;
      
      private var container:Sprite;
      
      public function InputMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new InputView();
         container.addChild(_viewer);
         _viewer.addEventListener("addedToStage",addEvent);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["showbg","hidebg"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "showbg":
               _viewer.visible = true;
               break;
            case "hidebg":
               _viewer.visible = false;
         }
      }
      
      private function addEvent(param1:Event) : void
      {
         _viewer.removeEventListener("addedToStage",addEvent);
         _viewer.sendBtn.addEventListener("click",onClickSend);
         _viewer.stage.addEventListener("keyDown",onKeyDown);
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = int(param1.keyCode);
         if(_loc2_ == 13)
         {
            if(_viewer.visible)
            {
               onClickSend();
            }
         }
         else if(_viewer.stage.focus != null)
         {
            param1.stopImmediatePropagation();
         }
      }
      
      protected function onClickSend(param1:MouseEvent = null) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc6_:XML = null;
         var _loc4_:String = null;
         var _loc7_:String = null;
         var _loc5_:Object = null;
         if(_viewer.text.numSprites > 0 || _viewer.text.textLength > 0)
         {
            _loc2_ = _viewer.text.textfield.text;
            _loc3_ = _loc2_.split(" ");
            if(_loc3_[0] == "gm1")
            {
               facade.sendNotification("INPUT_GM",_loc3_[1]);
               return;
            }
            if(_loc2_.substr(0,3) == "*#*")
            {
               _viewer.text.textfield.text = _loc2_.substr(3);
            }
            _loc6_ = _viewer.text.exportXML();
            _viewer.text.clear();
            _loc4_ = _loc6_.toString();
            _loc7_ = "league.leagueHandler.chatInLeague";
            _loc5_ = {
               "scope":"all",
               "content":_loc4_,
               "uid":GameData.uid,
               "from":GameData.playName
            };
            if(ChatModelManager.getIns().isTeamChat)
            {
               _loc7_ = "room.awaitHandler.chat";
               _loc5_["scope"] = "team";
               _loc5_["roomId"] = ChatModelManager.getIns().roomId;
               sendMessage(_loc7_,_loc5_);
            }
            else
            {
               sendMessage(_loc7_,_loc5_);
            }
         }
      }
      
      protected function sendMessage(param1:String, param2:Object) : void
      {
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.sendMessage(param1,null,param2);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         _viewer.sendBtn.removeEventListener("click",onClickSend);
         _viewer.stage.removeEventListener("keyDown",onKeyDown);
         _viewer.dispose();
         _viewer = null;
      }
   }
}

