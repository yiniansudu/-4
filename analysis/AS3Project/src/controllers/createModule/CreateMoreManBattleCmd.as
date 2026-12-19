package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.moreManBattle.MoreManBattleMediator;
   import modules.moreManBattle.MoreManBattleModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateMoreManBattleCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var param:Object;
      
      public function CreateMoreManBattleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         OnReadying = true;
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("moreManBattle"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:MoreManBattleModule = new MoreManBattleModule();
         var _loc3_:MoreManBattleMediator = new MoreManBattleMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

