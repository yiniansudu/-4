package controllers.createModule
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.BattleModelManager;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import modules.gameover.GameOverMediator;
   import modules.gameover.GameOverModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateGameOverCmd extends UICommnd
   {
      
      private var data:Object;
      
      private var _created:Boolean;
      
      public function CreateGameOverCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(this._created)
         {
            return;
         }
         addLoad();
         this.data = param1.getBody();
         SimpleTextLog.getIns().log2("CreateGameOver queue",ResourceManager.getIns().getAssetURLByName("gameOver"));
         AssetManager.getIns().pushAsset(ResourceManager.getIns().getAssetURLByName("gameOver"),"swf",onLoadC,onProgree,1000);
      }
      
      protected function onLoadC(... rest) : void
      {
         if(this._created)
         {
            return;
         }
         this._created = true;
         SimpleTextLog.getIns().log2("CreateGameOver loaded");
         this.removeChild(load);
         load = null;
         var _loc2_:GameOverModule = new GameOverModule(data);
         var _loc3_:GameOverMediator = new GameOverMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.onStart();
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo1);
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.onStart();
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo2);
         }
         UserModelManager.getIns().onStart();
         BattleModelManager.getIns()["init"]();
         facade.removeMediator("BattleMapMediator");
      }
   }
}

