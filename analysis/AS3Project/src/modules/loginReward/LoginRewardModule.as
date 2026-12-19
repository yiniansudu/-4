package modules.loginReward
{
   import modules.ModuleBasic;
   import modules.loginReward.iface.ILogin;
   import modules.loginReward.iface.ILoginFactory;
   import modules.loginReward.view.LoginBasic;
   import modules.loginReward.view.LoginFactory;
   
   public class LoginRewardModule extends ModuleBasic
   {
      
      private var loginFactor:ILoginFactory;
      
      private var login:ILogin;
      
      public function LoginRewardModule()
      {
         super();
      }
      
      override public function setInitData(param1:Object) : void
      {
         loginFactor = new LoginFactory();
         login = loginFactor.create(param1.paramData);
         this.addChild(loginBasic);
      }
      
      public function get loginBasic() : LoginBasic
      {
         return LoginBasic(login);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

