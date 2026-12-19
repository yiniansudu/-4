package modules.wing.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.wing.WingVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WingChangeMediator extends Mediator
   {
      
      private var _viewer:WingChangeView;
      
      private var container:Sprite;
      
      public function WingChangeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new WingChangeView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("WING_FACE_DO",onSendMessage);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         if(container.contains(_viewer))
         {
            container.removeChild(_viewer);
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc5_:Function = null;
         var _loc3_:Object = param1.data;
         var _loc2_:Object = {
            "pNum":_loc3_.pNum,
            "face":_loc3_.face,
            "wingId":_loc3_.wingId
         };
         var _loc4_:String = _loc3_.type;
         if(_loc4_ == "scene.equipSecondHandler.activeWingFace")
         {
            _loc5_ = backActivate;
         }
         else
         {
            _loc5_ = backChange;
         }
         var _loc6_:RequestVO = new RequestVO(_loc4_,_loc2_,_loc5_);
         facade.sendNotification("cmdRequestServer",_loc6_);
      }
      
      private function backActivate(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.setActivateFace(param1);
         _viewer.update();
         facade.sendNotification("CMD_REMOVE_PROP",{
            "id":param1.itemId,
            "num":param1.num
         });
         CreateComponent.createAutoWarnBar("激活成功");
      }
      
      private function backChange(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.setChangeFace(param1);
         _viewer.update();
         facade.sendNotification("CHANGE_WING_FACE",param1.wingId);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_CHANGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_WING_CHANGE" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody() as WingVo);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.newRemoveEventListener("WING_FACE_DO",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

