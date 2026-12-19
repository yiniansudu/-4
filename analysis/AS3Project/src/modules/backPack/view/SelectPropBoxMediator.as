package modules.backPack.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SelectPropBoxMediator extends Mediator
   {
      
      private var viewer:SelectPropBoxView;
      
      private var container:Sprite;
      
      public function SelectPropBoxMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         viewer = new SelectPropBoxView();
         viewer.newAddEventListener("complete",onRenderComplete);
      }
      
      protected function onRenderComplete(param1:MoonEvent) : void
      {
         viewer.getBtn("btn_sure").addEventListener("click",onSendMessage);
         viewer.getBtn("btn_cancel").addEventListener("click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:RequestVO = null;
         var _loc2_:String = param1.currentTarget.name;
         if(_loc2_ == "btn_sure")
         {
            if(viewer.selectIndex < 0)
            {
               viewer.alert(0,"请选择一项你想要的");
               return;
            }
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
            {
               _loc3_ = viewer.param;
               _loc3_.backFun = backFunction;
               _loc3_.type = "scene.playerHandler.useItem1";
               facade.sendNotification("CMD_SECOND_PASSWORD",_loc3_,"input");
               return;
            }
            _loc4_ = new RequestVO("scene.playerHandler.useItem1",viewer.param,backFunction);
            facade.sendNotification("cmdRequestServer",_loc4_);
         }
         else
         {
            viewer.removeFromParent();
         }
      }
      
      protected function backFunction(param1:Object) : void
      {
         facade.sendNotification("OPEN_BOX_COMPLETE",param1);
         if(param1.rechargeAdd)
         {
            RechargeManager.getIns().pushSelectReward(param1.rechargeAdd);
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT_PROP_BOX"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SELECT_PROP_BOX" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         if(viewer)
         {
            if(viewer.getMainPanel())
            {
               viewer.getBtn("btn_sure").removeEventListener("click",onSendMessage);
               viewer.getBtn("btn_cancel").removeEventListener("click",onSendMessage);
            }
            viewer.removeFromParent(true);
            viewer = null;
            container = null;
         }
         super.onRemove();
      }
   }
}

