package controllers.battle.teams
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import modules.teams.ShowTeamView;
   import modules.teams.ShowTeamViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowTeamCmd extends UICommnd
   {
      
      public function ShowTeamCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("team"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            return;
         }
         var _loc2_:ShowTeamView = new ShowTeamView();
         facade.registerMediator(new ShowTeamViewMediator(_loc2_));
         addChild(_loc2_);
      }
   }
}

