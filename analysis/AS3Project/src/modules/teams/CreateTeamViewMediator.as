package modules.teams
{
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CreateTeamViewMediator extends Mediator
   {
      
      public static const NAME:String = "CreateTeamViewMediator";
      
      public function CreateTeamViewMediator(param1:Object = null)
      {
         super("CreateTeamViewMediator",param1);
      }
      
      public function get mcc() : CreateTeamView
      {
         return viewComponent as CreateTeamView;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         mcc.destroy();
         super.onRemove();
      }
   }
}

