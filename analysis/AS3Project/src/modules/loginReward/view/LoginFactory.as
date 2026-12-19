package modules.loginReward.view
{
   import modules.loginReward.iface.ILogin;
   import modules.loginReward.iface.ILoginFactory;
   
   public class LoginFactory implements ILoginFactory
   {
      
      private var login:ILogin;
      
      public function LoginFactory()
      {
         super();
      }
      
      public function create(param1:String) : ILogin
      {
         switch(param1)
         {
            case "thank_day":
               login = new ThanksgivingDayLogin();
               break;
            case "thank_day_2":
               login = new ThanksgivingDayLogin2();
         }
         return login;
      }
   }
}

