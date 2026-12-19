package controllers.battle.yaoyuan
{
   import controllers.UICommnd;
   import modules.yaoyuan.YaoYuanLockView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LandLockCmd extends UICommnd
   {
      
      public function LandLockCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:YaoYuanLockView = new YaoYuanLockView(param1.getBody().landData);
         addChild(_loc2_);
      }
   }
}

