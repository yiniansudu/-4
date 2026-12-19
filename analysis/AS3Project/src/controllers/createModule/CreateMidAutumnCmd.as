package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.midAutumn.MidAutumnMediator;
   import modules.midAutumn.MidAutumnModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateMidAutumnCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateMidAutumnCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("midAutumn"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:MidAutumnModule = new MidAutumnModule();
         var _loc3_:MidAutumnMediator = new MidAutumnMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

