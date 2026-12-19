package modules.chatPrivate
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.chatPrivate.mvc.model.ChatPrivateProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChatPrivateMediator extends MediatorBasic
   {
      
      public static const CNAME:String = "ChatPrivateMediator";
      
      private var _viewer:ChatPrivateModule;
      
      private var proxy:ChatPrivateProxy;
      
      public function ChatPrivateMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ChatPrivateMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         initStartupCommand();
         _viewer = viewComponent as ChatPrivateModule;
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_min").addEventListener("click",onClick);
         _viewer.backFunction = sendMessage;
         setListData();
      }
      
      private function sendMessage(param1:Object) : void
      {
         var _loc2_:* = param1.type;
         if(1 === _loc2_)
         {
            proxy.setMessage(param1.data);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_min":
               removeMySelf();
               facade.sendNotification(Const.MIN_CHAT_PRIVATE);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
      }
      
      private function setListData() : void
      {
         var _loc1_:Array = [];
         while(proxy.hasNext())
         {
            _loc1_.push(proxy.getNext());
         }
         _viewer.setListData(_loc1_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["scene.socialHandler.chat",Const.PUSH_CHAT_PRIVATE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "scene.socialHandler.chat":
               _viewer.setOutPutData(param1.getBody());
               break;
            case Const.PUSH_CHAT_PRIVATE:
               _viewer.setOutPutData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.destroy();
         _viewer = null;
         super.onRemove();
      }
   }
}

