package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.stoneMelt.StoneJoinMeltMediator;
   import modules.stoneMelt.StoneJoinMeltModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateStoneJoinMeltCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateStoneJoinMeltCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         param = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("stoneJoinMelt"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:StoneJoinMeltModule = new StoneJoinMeltModule();
         var _loc3_:StoneJoinMeltMediator = new StoneJoinMeltMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

