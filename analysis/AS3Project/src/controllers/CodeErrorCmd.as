package controllers
{
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CodeErrorCmd extends SimpleCommand
   {
      
      public function CodeErrorCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CODE_ERROR";
         CreateComponent.createAutoWarnBar(String(param1.getBody()));
      }
   }
}

