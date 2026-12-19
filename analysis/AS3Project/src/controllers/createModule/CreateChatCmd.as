package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.configs.CommonConfig;
   import models.managers.ResourceManager;
   import modules.chat.ChatMediator;
   import modules.chat.ChatModule;
   import modules.chat.mvc.model.ChatModelManager;
   import modules.union.model.UnionModelManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateChatCmd extends UICommnd
   {
      
      public function CreateChatCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = null;
         "CMD_CREATE_CHAT";
         var _loc3_:ChatMediator = facade.retrieveMediator(ChatMediator.MName) as ChatMediator;
         var _loc4_:Boolean = false;
         if(param1.getBody() == "createTeam")
         {
            if(ChatModelManager.getIns().isTeamChat)
            {
               return;
            }
            _loc4_ = true;
         }
         else
         {
            if(CommonConfig.hasSocial == 0)
            {
               this.closeChat(_loc3_);
               return;
            }
            _loc2_ = UnionModelManager.getIns().unionId;
            if(_loc2_ == "NONE" || _loc2_ == null)
            {
               return;
            }
         }
         ChatModelManager.getIns().isTeamChat = _loc4_;
         ChatModelManager.getIns().roomId = param1.getType();
         if(_loc3_ == null)
         {
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("chat"),"swf",onLoadC,onProgree);
         }
         else
         {
            _loc3_.init();
         }
      }
      
      private function closeChat(param1:ChatMediator) : void
      {
         if(param1)
         {
            ChatModelManager.getIns().isTeamChat = false;
            facade.removeMediator(ChatMediator.MName);
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ChatModule = new ChatModule();
         var _loc3_:ChatMediator = new ChatMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         getTopLayer().addChild(_loc2_);
         _loc3_.init();
      }
   }
}

