package controllers.battle.yaoyuan
{
   import controllers.UICommnd;
   import modules.yaoyuan.YaoYuanWaterView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LandWaterCmd extends UICommnd
   {
      
      public function LandWaterCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:YaoYuanWaterView = new YaoYuanWaterView(param1.getBody().landData);
         addChild(_loc2_);
      }
   }
}

