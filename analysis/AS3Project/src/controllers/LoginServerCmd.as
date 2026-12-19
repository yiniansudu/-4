package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import models.net.LoginSocketProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoginServerCmd extends SimpleCommand
   {
      
      public function LoginServerCmd()
      {
         super();
         SimpleTextLog.getIns().log("LoginServerCmd");
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         facade.registerProxy(new LoginSocketProxy(_loc2_.host,_loc2_.port));
      }
   }
}

