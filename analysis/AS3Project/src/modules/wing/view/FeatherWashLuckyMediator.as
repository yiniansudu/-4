package modules.wing.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import modules.EventMediator;
   import modules.wing.model.WingModelManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FeatherWashLuckyMediator extends EventMediator
   {
      
      protected var viewer:FeatherWashLuckyView = new FeatherWashLuckyView();
      
      public function FeatherWashLuckyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var proxy:RequestProxy;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btn_qy")
         {
            if(viewer.canWash)
            {
               proxy = new RequestProxy();
               proxy.againSure(0,viewer.tips).backFunction = function():void
               {
                  proxy.sendMessageSPW("scene.equipSecondHandler.featherLuckReset",callBack,viewer.param);
               };
            }
         }
      }
      
      protected function callBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("featherLuckyReset"))
         {
            WingModelManager.getIns().lucky = param1.featherLuckyReset;
         }
         param1["feather"] = {"pos":param1.pos};
         facade.sendNotification("UPDATE_LUCKY",param1);
         viewer.removeFromParent();
         viewer.alert(0,"强运洗炼成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FEATHER_LUCKY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_FEATHER_LUCKY" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
   }
}

