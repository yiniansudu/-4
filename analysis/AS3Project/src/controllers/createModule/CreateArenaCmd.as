package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.arena.ArenaMediator;
   import modules.arena.ArenaModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateArenaCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var type:int = 0;
      
      public function CreateArenaCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         OnReadying = true;
         addLoad();
         type = int(param1.getBody());
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("arena"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ArenaModule = new ArenaModule();
         var _loc3_:ArenaMediator = new ArenaMediator(null,_loc2_);
         _loc3_.type = type;
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

