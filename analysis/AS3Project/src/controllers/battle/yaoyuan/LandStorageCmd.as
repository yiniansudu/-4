package controllers.battle.yaoyuan
{
   import controllers.UICommnd;
   import modules.yaoyuan.YaoYuanStorageView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LandStorageCmd extends UICommnd
   {
      
      public function LandStorageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:YaoYuanStorageView = new YaoYuanStorageView();
         addChild(_loc2_);
      }
   }
}

