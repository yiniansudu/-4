package modules.teams
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ShowTeamViewMediator extends Mediator
   {
      
      public static const NAME:String = "ShowTeamViewMediator";
      
      public function ShowTeamViewMediator(param1:Object = null)
      {
         super("ShowTeamViewMediator",param1);
      }
      
      public function get mcc() : ShowTeamView
      {
         return viewComponent as ShowTeamView;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function onRemove() : void
      {
         this.mcc.destroy();
         super.onRemove();
      }
   }
}

