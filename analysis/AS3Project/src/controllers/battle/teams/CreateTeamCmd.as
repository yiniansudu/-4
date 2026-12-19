package controllers.battle.teams
{
   import controllers.UICommnd;
   import modules.teams.CreateTeamView;
   import modules.teams.CreateTeamViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamCmd extends UICommnd
   {
      
      public function CreateTeamCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CreateTeamView = new CreateTeamView();
         facade.registerMediator(new CreateTeamViewMediator(_loc2_));
         addChild(_loc2_);
      }
   }
}

