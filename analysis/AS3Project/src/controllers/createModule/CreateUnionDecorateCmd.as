package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.unionDecorate.UnionDecMediator;
   import modules.unionDecorate.UnionDecModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateUnionDecorateCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateUnionDecorateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_UNION_DECORATE";
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("unionDecorate"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:UnionDecModule = new UnionDecModule();
         var _loc3_:UnionDecMediator = new UnionDecMediator(null,_loc2_);
         _loc3_.init(param);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

