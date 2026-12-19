package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.union.UnionMediator;
   import modules.union.UnionModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateUnionCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var type:int = 0;
      
      public function CreateUnionCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_UNION";
         OnReadying = true;
         type = int(param1.getBody());
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("union"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:UnionModule = new UnionModule();
         var _loc3_:UnionMediator = new UnionMediator(null,_loc2_);
         _loc3_.type = type;
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

