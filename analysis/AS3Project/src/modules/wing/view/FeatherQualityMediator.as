package modules.wing.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FeatherQualityMediator extends EventMediator
   {
      
      protected var viewer:FeatherQualityView = new FeatherQualityView();
      
      public function FeatherQualityMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:RequestProxy = null;
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_jj")
         {
            _loc2_ = new RequestProxy();
            _loc2_.sendMessage("scene.equipSecondHandler.featherAdvance",callBack,viewer.param);
         }
      }
      
      protected function callBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("removeItems"))
         {
            facade.sendNotification("CMD_REMOVE_PROP",param1);
         }
         param1["feather"] = {"pos":param1.pos};
         facade.sendNotification("UPDATE_FEATHER",param1);
         viewer.removeFromParent();
         viewer.alert(0,"进阶成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FEATHER_QUALITY","CMD_ADD_PROP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_FEATHER_QUALITY":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "CMD_ADD_PROP":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
         }
      }
   }
}

