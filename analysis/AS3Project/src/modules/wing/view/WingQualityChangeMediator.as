package modules.wing.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.wing.WingVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WingQualityChangeMediator extends Mediator
   {
      
      private var _viewer:WingQualityChangeView;
      
      private var container:Sprite;
      
      public function WingQualityChangeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new WingQualityChangeView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.getBtn("btn_jh").addEventListener("click",onSendMessage);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         if(container.contains(_viewer))
         {
            container.removeChild(_viewer);
         }
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         Unify.againSure(463).backFunction = function():void
         {
            var _loc1_:Object = {
               "pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum,
               "wingId":_viewer.wingId
            };
            var _loc2_:RequestVO = new RequestVO("scene.equipSecondHandler.changeWingQuality",_loc1_,backChangeFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         };
      }
      
      private function backChangeFunction(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("进化成功");
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.setChangeWingItemVo(param1);
         facade.sendNotification("CMD_REMOVE_PROP",{
            "id":param1.needItem,
            "num":param1.needNum
         });
         facade.sendNotification("UPDATE_WING_LIST",param1.wing.id);
         facade.sendNotification("UPDATE_WASH_ITEM");
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_QUALITY_CHANGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_WING_QUALITY_CHANGE" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody() as WingVo);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.getBtn("btn_jh").removeEventListener("click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

