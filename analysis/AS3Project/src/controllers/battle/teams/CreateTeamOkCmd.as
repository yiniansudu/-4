package controllers.battle.teams
{
   import controllers.UICommnd;
   import modules.teams.TeamView;
   import modules.teams.TeamViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamOkCmd extends UICommnd
   {
      
      public function CreateTeamOkCmd()
      {
         super();
         "cmdCreateTeamOk";
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:TeamView = new TeamView(param1.getBody());
         facade.registerMediator(new TeamViewMediator(_loc2_));
         addChild(_loc2_);
      }
   }
}

