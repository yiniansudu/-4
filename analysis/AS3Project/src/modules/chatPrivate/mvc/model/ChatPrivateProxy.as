package modules.chatPrivate.mvc.model
{
   import models.proxys.RequestProxy;
   import modules.utils.CreateComponent;
   
   public class ChatPrivateProxy extends RequestProxy
   {
      
      public static const NAME:String = "ChatPrivateProxy";
      
      private var _list:Array = [];
      
      public function ChatPrivateProxy(param1:String = null, param2:Object = null)
      {
         super("ChatPrivateProxy",param2);
      }
      
      public function setMessage(param1:Object) : void
      {
         if(param1.contentLength > 0)
         {
            sendMessage("scene.socialHandler.chat",getMessage,param1);
         }
         else
         {
            CreateComponent.createAutoWarnBar("发送内容不能为空,请重新输入.");
         }
      }
      
      public function getMessage(param1:Object) : void
      {
         facade.sendNotification("scene.socialHandler.chat",param1);
      }
      
      public function push(param1:Object) : void
      {
         _list.push(param1);
      }
      
      public function hasNext() : Boolean
      {
         return _list.length > 0;
      }
      
      public function getNext() : Object
      {
         return _list.splice(0,1)[0];
      }
   }
}

