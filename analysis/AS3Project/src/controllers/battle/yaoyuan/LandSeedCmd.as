package controllers.battle.yaoyuan
{
   import controllers.UICommnd;
   import modules.yaoyuan.YaoYuanSeedView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LandSeedCmd extends UICommnd
   {
      
      public function LandSeedCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:YaoYuanSeedView = new YaoYuanSeedView(param1.getBody().landData);
         addChild(_loc2_);
      }
   }
}

