package controllers
{
   import models.managers.BattleModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UsePorpCmd extends SimpleCommand
   {
      
      public function UsePorpCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         BattleModelManager.getIns().useItems(_loc2_.itemId,1);
      }
   }
}

