package modules.chat
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.chat.mvc.model.ChatModelManager;
   import modules.chat.mvc.view.GmMediator;
   import modules.chat.mvc.view.InputFastMediator;
   import modules.chat.mvc.view.InputMediator;
   import modules.chat.mvc.view.OutputMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChatMediator extends MediatorBasic
   {
      
      public static var MName:String = "";
      
      private var _viewer:ChatModule;
      
      private var _isInit:Boolean;
      
      public function ChatMediator(param1:String = null, param2:Object = null)
      {
         MName = NAME = "ChatMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as ChatModule;
         initStartupCommand();
         _viewer.mainView.addEventListener("mouseOver",onMouseOver);
         _viewer.backFunction = backFunction;
         _viewer.windowMin();
         _viewer.mcTabBtn.buttonmc.visible = true;
         _viewer.windowMin();
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new OutputMediator("output_meditor",_viewer.mainView));
         facade.registerMediator(new InputMediator("put_meditor",_viewer.mainView));
         facade.registerMediator(new GmMediator("GM_MEDIATOR",_viewer.mainView));
         facade.registerMediator(new InputFastMediator("INPUTFAST_MEDIATOR",_viewer.mainView));
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfShowGameMenu","nfGoToTown","NF_START_BATTLE",Const.PUSH_CHAT,"onSendChat"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfShowGameMenu":
               _viewer.visible = false;
               break;
            case "nfGoToTown":
               _viewer.visible = true;
               break;
            case "NF_START_BATTLE":
               break;
            case Const.PUSH_CHAT:
            case "onSendChat":
               _viewer.updateRed();
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         _viewer.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(_viewer && _viewer.stage)
         {
            if(checkIsOutSide(_viewer.mainView))
            {
               facade.sendNotification("showbg");
               _viewer.mcTabBtn.buttonmc.visible = true;
            }
            else
            {
               facade.sendNotification("hidebg");
               _viewer.stage.removeEventListener("mouseMove",onFollowMouse);
               _viewer.mcTabBtn.buttonmc.visible = false;
               _viewer.stage.focus = null;
            }
         }
      }
      
      protected function backFunction(param1:int) : void
      {
         _viewer.mainView.removeEventListener("mouseOver",onMouseOver);
         _viewer.focusRect = false;
         if(param1 == 0)
         {
            _viewer.stage.focus = _viewer;
            facade.sendNotification("showbg");
            _viewer.mainView.addEventListener("mouseOver",onMouseOver);
         }
         else
         {
            if(_viewer.stage)
            {
               _viewer.stage.focus = null;
               _viewer.stage.removeEventListener("mouseMove",onFollowMouse);
            }
            facade.sendNotification("hidebg");
         }
      }
      
      private function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         var _loc2_:Number = ChatModelManager.getIns().addHeight;
         if(param1.mouseX > -2 && param1.mouseX < param1.width + 2)
         {
            if(param1.mouseY > _loc2_ - 2 && param1.mouseY < param1.height + 2)
            {
               return true;
            }
         }
         return false;
      }
      
      public function init() : void
      {
         Unify.log(ChatModelManager.getIns().isTeamChat,ChatModelManager.getIns().roomId);
         if(_isInit != ChatModelManager.getIns().isTeamChat)
         {
            _isInit = ChatModelManager.getIns().isTeamChat;
            if(ChatModelManager.getIns().isTeamChat)
            {
               facade.sendNotification("OPEN_INPUTFAST");
            }
            else
            {
               facade.sendNotification("CLOSE_INPUTFAST");
            }
            if(_viewer)
            {
               _viewer.devChatInit();
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("output_meditor");
         facade.removeMediator("put_meditor");
         facade.removeMediator("GM_MEDIATOR");
         facade.removeMediator("INPUTFAST_MEDIATOR");
         ChatModelManager.getIns().clear();
         _viewer.destroy();
         super.onRemove();
      }
   }
}

