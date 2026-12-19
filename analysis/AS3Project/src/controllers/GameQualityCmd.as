package controllers
{
   import models.GameData;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GameQualityCmd extends SimpleCommand
   {
      
      public function GameQualityCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getBody())
         {
            case 1:
               GameData.stage.quality = "best";
               break;
            case 2:
               GameData.stage.quality = "medium";
               break;
            case 3:
               GameData.stage.quality = "low";
         }
      }
   }
}

