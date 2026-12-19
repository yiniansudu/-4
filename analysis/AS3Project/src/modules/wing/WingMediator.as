package modules.wing
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import models.vo.wing.WingVo;
   import modules.ApplicationFacade;
   import modules.MediatorBasic;
   import modules.utils.CreateComponent;
   import modules.wing.model.WingModelManager;
   import modules.wing.view.FeatherQualityMediator;
   import modules.wing.view.FeatherWashLuckyMediator;
   import modules.wing.view.FeatherWashMediator;
   import modules.wing.view.WingBagMediator;
   import modules.wing.view.WingChangeMediator;
   import modules.wing.view.WingListMediator;
   import modules.wing.view.WingQualityChangeMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WingMediator extends MediatorBasic
   {
      
      private var _viewer:WingModule;
      
      private var paramData:Object;
      
      public function WingMediator(param1:String = null, param2:Object = null)
      {
         NAME = "WingMediator";
         super(NAME,param2);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new WingListMediator("WING_LIST_MEDIATOR",_viewer));
         facade.registerMediator(new WingBagMediator("WING_BAG_MEDIATOR",_viewer));
         facade.registerMediator(new WingChangeMediator("WING_CHANGE_MEDIATOR",_viewer));
         facade.registerMediator(new FeatherWashMediator("FEATHER_WASH_MEDIATOR",_viewer));
         facade.registerMediator(new WingQualityChangeMediator("WING_QUALITY_CHANGE_MEDIATOR",_viewer));
         facade.registerMediator(new FeatherQualityMediator("FEATHER_QUALITY_MEDIATOR",viewComponent,"wing"));
         facade.registerMediator(new FeatherWashLuckyMediator("FEATHER_LUCKY_MEDIATOR",viewComponent,"wing"));
         facade.sendNotification("OPEN_WING_LIST");
         facade.sendNotification("OPEN_WING_BAG");
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as WingModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ghwg").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_xl").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jh").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_yjcj").addEventListener("click",onSendMessage);
         _viewer.getMc("btn_more").addEventListener("click",onMcClick);
         _viewer.backFunction = backFunction;
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().next();
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:RequestVO = null;
         if(param1.type == "UNINLAY_FEATHER")
         {
            _loc2_ = {
               "wingId":_viewer.wingVo.id,
               "pos":param1.pos,
               "pNum":_viewer.pNum
            };
            _loc3_ = new RequestVO("scene.equipSecondHandler.peelInlayFeather",_loc2_,onBackUninlay);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               LocalServerMethod.refreshAllData();
               break;
            case "btn_ghwg":
               facade.sendNotification("OPEN_WING_CHANGE",_viewer.wingVo);
               break;
            case "btn_xl":
               if(_viewer.wingItemVo.featherInfo.length > 0)
               {
                  facade.sendNotification("OPEN_FEATHER_WASH",_viewer.wingItemVo);
                  break;
               }
               CreateComponent.createAutoWarnBar("至少需要镶嵌一根羽毛");
               break;
            case "btn_jh":
               if(WingModelManager.getIns().taskIdIsPass(_viewer.wingVo.taskId))
               {
                  facade.sendNotification("OPEN_WING_QUALITY_CHANGE",_viewer.wingVo);
               }
               break;
            case "btn_yjcj":
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().featherBag.itemVos;
               _loc4_ = "feather";
               paramData = {
                  "itemVos":_loc3_,
                  "type":_loc4_
               };
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD",null,"input");
                  return;
               }
               this.openMoreSelect();
         }
      }
      
      private function openMoreSelect() : void
      {
         if(paramData)
         {
            facade.sendNotification("CMD_SELL_MORE_ITEM",paramData);
            paramData = null;
         }
      }
      
      private function onMcClick(param1:MouseEvent) : void
      {
         var _loc6_:RequestVO = null;
         var _loc5_:String = null;
         var _loc2_:Function = null;
         var _loc3_:int = int(WingModule(_viewer).mcMoreBtn.currentPage);
         var _loc4_:Object = {"wingId":_viewer.wingVo.id};
         _loc4_.pNum = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         if(_loc3_ == 0)
         {
            if(!checkPropNum(_loc4_.wingId))
            {
               return;
            }
            _loc5_ = "scene.equipSecondHandler.activeWing";
            _loc2_ = backActivate;
         }
         else if(_loc3_ == 1)
         {
            _loc5_ = "scene.equipSecondHandler.equipWing";
            _loc2_ = backUp;
         }
         else if(_loc3_ == 2)
         {
            _loc5_ = "scene.equipSecondHandler.unEquipWing";
            _loc2_ = backDown;
         }
         _loc6_ = new RequestVO(_loc5_,_loc4_,_loc2_);
         facade.sendNotification("cmdRequestServer",_loc6_);
      }
      
      private function checkPropNum(param1:*) : Boolean
      {
         var _loc4_:String = null;
         var _loc2_:WingVo = ItemVoManager.getIns().getWingVoById(param1);
         var _loc3_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc2_.consumeItemId);
         if(_loc3_ && _loc3_.count >= _loc2_.num)
         {
            return true;
         }
         _loc4_ = ItemVoManager.getIns().getPropName(_loc2_.consumeItemId);
         CreateComponent.createAutoWarnBar("道具不足，所需道具" + _loc4_ + "x" + _loc2_.num);
         return false;
      }
      
      private function backDown(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.changeStatus(param1);
         _viewer.isUpWing = false;
         updateBattleRole(param1.pNum);
      }
      
      private function backUp(param1:Object) : void
      {
         var _loc2_:Object = null;
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.changeStatus(param1);
         _viewer.isUpWing = true;
         updateBattleRole(param1.pNum);
         if(NewGuidManager.getIns().isVer2)
         {
            _loc2_ = NewGuidManager.getIns().getCurr();
            if(_loc2_ && _loc2_.id == 5)
            {
               NewGuidManager.getIns().finish(5);
               NewGuidManager.getIns().next();
            }
         }
      }
      
      private function backActivate(param1:Object) : void
      {
         var _loc2_:Object = null;
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.pushWingItemVo(param1);
         var _loc3_:WingVo = ItemVoManager.getIns().getWingVoById(param1.wing1.id);
         _viewer.setData(_loc3_);
         facade.sendNotification("CMD_REMOVE_PROP",{
            "id":param1.itemId,
            "num":param1.num
         });
         facade.sendNotification("UPDATE_RED");
         CreateComponent.createAutoWarnBar("激活成功");
         if(NewGuidManager.getIns().isVer2)
         {
            _loc2_ = NewGuidManager.getIns().getCurr();
            if(_loc2_ && _loc2_.id == 5)
            {
               NewGuidManager.getIns().finish(5);
               NewGuidManager.getIns().next();
            }
         }
      }
      
      private function onBackInlay(param1:Object) : void
      {
         trace("穿羽毛",param1);
         onBackSameData(param1,"up");
         ApplicationFacade.getInstance().sendNotification("NF_PLAYER_CHANGE_SPEED_JUMP",param1.pNum || 1);
      }
      
      private function onBackSameData(param1:Object, param2:String) : void
      {
         checkChangeUserVo(param1);
         var _loc3_:UpdateVo = new UpdateVo();
         if(param2 == "up")
         {
            _loc3_.entityId = param1.feather.entityId;
            _loc3_.type = 1;
         }
         else
         {
            _loc3_.itemVo = new ItemVo();
            _loc3_.itemVo.buildFromObject(param1.feather);
            _loc3_.itemVo.count = 1;
            _loc3_.type = 0;
         }
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         facade.sendNotification("UPDATE_WING_BAG");
         UserModelManager.getIns().getCurretPlayerInfo().wingListVo.changeWingItemVo(param1);
         _viewer.updateFeather();
      }
      
      private function onBackUninlay(param1:Object) : void
      {
         trace("脱羽毛",param1);
         onBackSameData(param1,"down");
         ApplicationFacade.getInstance().sendNotification("NF_PLAYER_CHANGE_SPEED_JUMP",param1.pNum || 1);
      }
      
      private function checkChangeUserVo(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.wing.status > 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemVo = new ItemVo();
            _loc2_.itemVo.buildFromObject(param1.wing);
            _loc2_.type = _viewer.pNum;
            facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:WingVo = null;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc2_:Object = null;
         var _loc6_:RequestVO = null;
         var _loc4_:Object = null;
         switch(param1.getName())
         {
            case "SELECT_WING":
               _viewer.setData(param1.getBody() as WingVo);
               break;
            case "CHANGE_WING_FACE":
               _loc5_ = ItemVoManager.getIns().getWingVoById(int(param1.getBody()));
               _viewer.setData(_loc5_);
               updateBattleRole(UserModelManager.getIns().getCurretPlayerInfo().pNum);
               break;
            case "INLAY_FEATHER":
               if(_viewer.wingItemVo == null)
               {
                  CreateComponent.createAutoWarnBar("",3,82);
                  return;
               }
               _loc7_ = WingModelManager.getIns().getEmptyPosByItemVo(_viewer.wingItemVo);
               if(_loc7_ > 0)
               {
                  if(_viewer.wingItemVo.featherInfo.length == _viewer.wingVo.featherNum)
                  {
                     CreateComponent.createAutoWarnBar("",3,81);
                     return;
                  }
                  _loc3_ = param1.getBody() as String;
                  _loc2_ = {
                     "wingId":_viewer.wingVo.id,
                     "eId":_loc3_,
                     "pNum":_viewer.pNum,
                     "pos":_loc7_
                  };
                  _loc6_ = new RequestVO("scene.equipSecondHandler.inlayFeather",_loc2_,onBackInlay);
                  facade.sendNotification("cmdRequestServer",_loc6_);
                  break;
               }
               CreateComponent.createAutoWarnBar("羽毛已经镶嵌满了");
               break;
            case "UPDATE_FEATHER":
               _loc4_ = param1.getBody();
               checkChangeUserVo(_loc4_);
               UserModelManager.getIns().getCurretPlayerInfo().wingListVo.changeWingItemVo(_loc4_);
               _viewer.updateFeather();
               break;
            case "UPDATE_WASH_ITEM":
            case "SELL_MORE_ITEM_COMPLETE":
               _viewer.updateWashItemNum();
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               openMoreSelect();
         }
      }
      
      private function updateBattleRole(param1:int) : void
      {
         facade.sendNotification("nfPlayerChangeFashion",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SELECT_WING","CHANGE_WING_FACE","INLAY_FEATHER","UPDATE_FEATHER","UPDATE_WASH_ITEM","SELL_MORE_ITEM_COMPLETE","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_cb");
         facade.removeMediator("WING_LIST_MEDIATOR");
         facade.removeMediator("WING_BAG_MEDIATOR");
         facade.removeMediator("WING_CHANGE_MEDIATOR");
         facade.removeMediator("WING_QUALITY_CHANGE_MEDIATOR");
         facade.removeMediator("FEATHER_WASH_MEDIATOR");
         facade.removeMediator("FEATHER_QUALITY_MEDIATOR");
         facade.removeMediator("FEATHER_LUCKY_MEDIATOR");
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ghwg").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_xl").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jh").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_yjcj").removeEventListener("click",onSendMessage);
         _viewer.getMc("btn_more").removeEventListener("click",onMcClick);
         _viewer.destroy();
         super.onRemove();
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().remove();
            NewGuidManager.getIns().enter();
         }
      }
   }
}

