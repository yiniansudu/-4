package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.sword.SwordMediator;
   import modules.sword.SwordModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateSwordCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var type:int = 0;
      
      public function CreateSwordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         OnReadying = true;
         addLoad();
         type = int(param1.getBody());
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("sword"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:SwordModule = new SwordModule();
         var _loc3_:SwordMediator = new SwordMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

