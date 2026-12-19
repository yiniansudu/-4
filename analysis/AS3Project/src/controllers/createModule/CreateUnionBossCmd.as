package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.NewUnionBossMediator;
   import modules.unionBoss.NewUnionBossModule;
   import modules.unionBoss.UnionBossMediator;
   import modules.unionBoss.UnionBossModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateUnionBossCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateUnionBossCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Function = null;
         "CMD_CREATE_UNION_BOSS";
         addLoad();
         param = param1.getBody();
         if(param == "new")
         {
            _loc2_ = onLoadCNew;
         }
         else
         {
            _loc2_ = onLoadC;
         }
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("unionBoss"),"swf",_loc2_,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:UnionBossModule = new UnionBossModule();
         var _loc3_:UnionBossMediator = new UnionBossMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
      
      protected function onLoadCNew(... rest) : void
      {
         var _loc3_:Object = UnionModelManager.getIns().unionData.bossSettings;
         if(_loc3_ && _loc3_.time)
         {
            UnionModelManager.getIns().unionData.setUnionBossTime();
         }
         this.removeChild(load);
         load = null;
         var _loc2_:NewUnionBossModule = new NewUnionBossModule();
         var _loc4_:NewUnionBossMediator = new NewUnionBossMediator(null,_loc2_);
         facade.registerMediator(_loc4_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc4_);
      }
   }
}

