package modules.wing.view
{
   import controllers.SecondPassWordCmd;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.horse.view.refine.EquipWashSureView;
   import modules.utils.Unify;
   import modules.wing.model.WingModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FeatherWashMediator extends Mediator
   {
      
      private var _viewer:FeatherWashView;
      
      private var container:Sprite;
      
      private var washSure:EquipWashSureView;
      
      private var newEquip:Object;
      
      private var oldEquip:Object;
      
      public function FeatherWashMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new FeatherWashView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.getBtn("btn_qy").addEventListener("click",onClick);
         _viewer.newAddEventListener("WASH_FEATHER",onSendMessage);
         _viewer.newAddEventListener("event-click",backFun0);
         _viewer.newAddEventListener("change",selectItemVo);
         washSure = new EquipWashSureView("wing");
         washSure.newAddEventListener("event-click",backFun3);
         washSure.newAddEventListener("keep-feather",keepFeather);
         washSure.setTextPosition(new Point(335,293),new Point(500,293));
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         _viewer.resetLock();
         _viewer.removeFromParent();
         facade.sendNotification("UPDATE_WASH_ITEM");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         facade.sendNotification("OPEN_FEATHER_LUCKY",_viewer.luckyParam);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         _viewer.addCover(1);
         if(VipModelManager.getIns().vipVo.featherWashCanChange == 0)
         {
            Unify.againSure(540).backFunction = function():void
            {
               var _loc1_:RequestVO = null;
               if(SecondPassWordCmd.doSecond("scene.equipSecondHandler.resetFeather",e.data,onBackWash))
               {
                  _loc1_ = new RequestVO("scene.equipSecondHandler.resetFeather",e.data,onBackWash);
                  facade.sendNotification("cmdRequestServer",_loc1_);
               }
            };
         }
         else
         {
            backFun0(e);
         }
      }
      
      protected function selectItemVo(param1:MoonEvent) : void
      {
         oldEquip = param1.data;
      }
      
      private function backFun0(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(SecondPassWordCmd.doSecond("scene.equipSecondHandler.tryResetFeather",param1.data,backFun1))
         {
            _loc2_ = new RequestVO("scene.equipSecondHandler.tryResetFeather",param1.data,backFun1);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function backFun1(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.subNum != 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(param1.subItemId,param1.subNum,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         if(param1.hasOwnProperty("resetFeatherNum"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().resetFeatherNum = param1.resetFeatherNum;
         }
         if(param1.hasOwnProperty("featherLuckyReset"))
         {
            WingModelManager.getIns().lucky = param1.featherLuckyReset;
         }
         _viewer.updateWashItemNum();
         newEquip = param1.newFeather;
         setTimeout(backFun2,200);
      }
      
      private function backFun2() : void
      {
         container.addChild(washSure);
         washSure.setData(oldEquip,newEquip);
      }
      
      private function keepFeather(event:MoonEvent) : void
      {
         facade.sendNotification("cmdRequestServer",new RequestVO("scene.equipSecondHandler.confirmResetFeather",{isReplace:0}));
      }

      private function backFun3(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.equipSecondHandler.confirmResetFeather",param1.data,backFun4);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backFun4(param1:Object) : void
      {
         oldEquip = new ItemVo();
         oldEquip.buildFromObject(newEquip);
         facade.sendNotification("UPDATE_FEATHER",param1);
         _viewer.updateFeather(newEquip.pos);
         facade.sendNotification("UPDATE_WASH_ITEM");
      }
      
      private function onBackWash(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         trace(param1);
         facade.sendNotification("UPDATE_FEATHER",param1);
         _viewer.updateFeather(param1.feather.pos);
         if(param1.subNum != 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(param1.subItemId,param1.subNum,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         if(param1.resetFeatherNum)
         {
            UserModelManager.getIns().getCurretPlayerInfo().resetFeatherNum = param1.resetFeatherNum;
         }
         _viewer.updateWashNum();
         facade.sendNotification("UPDATE_WASH_ITEM");
         _viewer.updateWashItemNum();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FEATHER_WASH","UPDATE_LUCKY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_FEATHER_WASH":
               container.addChild(_viewer);
               _viewer.initSelectLight();
               _viewer.setData(param1.getBody() as ItemVo);
               _viewer.updateWashItemNum();
               break;
            case "UPDATE_LUCKY":
               onBackWash(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("WASH_FEATHER",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

