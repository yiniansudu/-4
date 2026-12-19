package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.npcTalk.NpcTalkMediator;
   import modules.npcTalk.NpcTalkModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateNpcTalkCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var param:Object;
      
      public function CreateNpcTalkCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         OnReadying = true;
         addLoad();
         param = param1.getBody();
         if(param == null)
         {
            param = 0;
         }
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("npcTalk"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:NpcTalkModule = new NpcTalkModule();
         _loc2_.npcId = int(param);
         var _loc3_:NpcTalkMediator = new NpcTalkMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

