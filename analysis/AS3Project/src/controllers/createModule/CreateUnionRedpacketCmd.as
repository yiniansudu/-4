package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.unionRedpacket.UnionRedpacketMediator;
   import modules.unionRedpacket.UnionRedpacketModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateUnionRedpacketCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateUnionRedpacketCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("unionRedpacet"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:UnionRedpacketModule = new UnionRedpacketModule();
         var _loc3_:UnionRedpacketMediator = new UnionRedpacketMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         _loc3_.open(int(param));
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

