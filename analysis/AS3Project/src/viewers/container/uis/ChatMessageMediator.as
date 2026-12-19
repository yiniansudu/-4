package viewers.container.uis
{
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.constants.Const;
   import org.moon.sun.McButton;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.container.layers.UILayerMediator;
   
   public class ChatMessageMediator extends Mediator
   {
      
      public static const NAME:String = "ChatMessageMediator";
      
      private var container:Sprite;
      
      private var btnMc:McButton;
      
      public function ChatMessageMediator(param1:Object = null)
      {
         super("ChatMessageMediator",param1);
         var _loc2_:UILayerMediator = facade.retrieveMediator("UILayerMediator") as UILayerMediator;
         container = _loc2_.getViewComponent() as Sprite;
         createMcBtn();
      }
      
      private function createMcBtn() : void
      {
         var _loc2_:Class = AssetManager.getIns().getClass("toolTop","btn_chatPrivate");
         var _loc1_:MovieClip = new _loc2_();
         _loc1_.x = 15;
         _loc1_.y = 450;
         btnMc = new McButton();
         btnMc.buttonmc = _loc1_;
         btnMc.addEvent();
         btnMc.isButtonModel = true;
         btnMc.newAddEventListener("event-down",onMoonHandler);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.PUSH_CHAT_PRIVATE,"nfShowGameMenu",Const.MIN_CHAT_PRIVATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.PUSH_CHAT_PRIVATE:
               addStage();
               break;
            case "nfShowGameMenu":
               if(container.contains(btnMc.buttonmc))
               {
                  container.removeChild(btnMc.buttonmc);
               }
               break;
            case Const.MIN_CHAT_PRIVATE:
               addStage();
         }
      }
      
      private function addStage() : void
      {
         if(facade.hasMediator("ChatPrivateMediator") == false)
         {
            container.addChildAt(btnMc.buttonmc,0);
         }
      }
      
      private function onMoonHandler(param1:Object) : void
      {
         facade.sendNotification("CMD_CREATE_CHAT_PRIVATE");
         container.removeChild(btnMc.buttonmc);
      }
   }
}

