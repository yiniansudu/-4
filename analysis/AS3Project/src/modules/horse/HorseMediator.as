package modules.horse
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.horse.model.HorseModelManager;
   import modules.horse.utils.HorseConst;
   import modules.horse.view.HorseEquRefineMediator;
   import modules.horse.view.HorseEquipMediator;
   import modules.horse.view.HorseFeedMediator;
   import modules.horse.view.HorsePropertyMediator;
   import modules.horse.view.HorseSoulChangeMediator;
   import modules.horse.view.HorseSoulMediator;
   import modules.horse.view.refine.HorseCjhSureView;
   import modules.horse.view.refine.HorseSkillUpgradeMediator;
   import modules.pet.view.AttributeResetMediator;
   import modules.pet.view.RenameMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HorseMediator extends MediatorBasic
   {
      
      private var _viewer:HorseModule;
      
      private var cjhView:HorseCjhSureView;
      
      public function HorseMediator(param1:String = null, param2:Object = null)
      {
         NAME = "HorseMediator";
         super("HorseMediator",param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as HorseModule;
         super.onRegister();
         _viewer.addEventListener("complete",onSendMessage2);
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_gm").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cjh").addEventListener("click",onSendMessage);
         _viewer.backFunction = changeHorseHandler;
         checkHorseState();
         cjhView = new HorseCjhSureView();
         cjhView.newAddEventListener("event-click",onCjh);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new HorsePropertyMediator("HORSE_PROPERTY_MEDIATOR",_viewer));
         facade.registerMediator(new HorseEquipMediator("HORSE_EQUIP_MEDIATOR",_viewer));
         facade.registerMediator(new HorseFeedMediator("HORSE_FEED_MEDIATOR",_viewer));
         facade.registerMediator(new HorseEquRefineMediator("HORSE_EQU_REFINE_MEDIATOR",_viewer));
         facade.registerMediator(new RenameMediator("RENAME_MEDIATOR",_viewer,"horse"));
         facade.registerMediator(new HorseSkillUpgradeMediator("SKILL_UPGRADE_MEDIATOR",_viewer,"horse"));
         facade.registerMediator(new AttributeResetMediator("ATTRIBUTE_MEDIATOR",_viewer,"horse"));
         if(_viewer.hasHorseSoul)
         {
            facade.registerMediator(new HorseSoulMediator("HORSE_SOUL_MEDIATOR",_viewer));
            facade.registerMediator(new HorseSoulChangeMediator("HORSE_SOUL_CHANGE_MEDIATOR",_viewer));
         }
         if(_viewer.param == "feed")
         {
            facade.sendNotification("OPEN_HORSE_FEED");
         }
         else if(_viewer.param == "equip")
         {
            facade.sendNotification("OPEN_HORSE_EQUIP");
         }
         else
         {
            facade.sendNotification("OPEN_HORSE_PROPERTY");
         }
      }
      
      private function changeHorseHandler() : void
      {
         facade.sendNotification("CHANGE_HORSE");
      }
      
      private function checkHorseState() : void
      {
         HorseConst.HORSE_STATE_1 = 1;
         HorseConst.HORSE_STATE_2 = 1;
         var _loc1_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         if(_loc1_.getCurrentHorse(1))
         {
            if(_loc1_.p1.currentUserVo.currentHorser)
            {
               HorseConst.HORSE_STATE_1 = 4;
            }
         }
         if(_loc1_.getCurrentHorse(2))
         {
            if(_loc1_.p2.currentUserVo.currentHorser)
            {
               HorseConst.HORSE_STATE_2 = 5;
            }
         }
         if(_loc1_.getCurrentHorse(1))
         {
            if(_loc1_.getCurrentHorse(1).horseConfigVo.fatigue > 0)
            {
               HorseConst.HORSE_STATE_1 = 2;
            }
         }
         if(_loc1_.p2 && _loc1_.getCurrentHorse(2))
         {
            if(_loc1_.getCurrentHorse(2).horseConfigVo.fatigue > 0)
            {
               HorseConst.HORSE_STATE_2 = 3;
            }
         }
         _viewer.updateButtonState();
      }
      
      private function onSendMessage2(param1:Event) : void
      {
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:RequestVO = null;
         var _loc6_:WarnBar = null;
         switch(_viewer.tabBarIndex)
         {
            case 0:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_HORSE_PROPERTY");
               break;
            case 1:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_HORSE_EQUIP");
               break;
            case 2:
               _loc4_ = HorseModelManager.getIns().currentHorse.horseItemVo.entityId;
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().pNum;
               _loc3_ = {
                  "entityId":_loc4_,
                  "pNum":_loc2_
               };
               _loc5_ = new RequestVO("scene.animalHandler.rideHorse",_loc3_,onRideDownHorse);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case 3:
               _loc4_ = HorseModelManager.getIns().currentHorse.horseItemVo.entityId;
               _loc2_ = HorseModelManager.getIns().currentHorse.horseItemVo.status;
               _loc3_ = {
                  "entityId":_loc4_,
                  "pNum":_loc2_
               };
               _loc5_ = new RequestVO("scene.animalHandler.downHorse",_loc3_,onRideDownHorse);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case 4:
               if(HorseModelManager.getIns().currentHorse.horseItemVo.status > 0)
               {
                  CreateComponent.createAutoWarnBar("",3,9);
                  return;
               }
               if(HorseModelManager.getIns().currentHorse.horseItemVo.lock > 0)
               {
                  CreateComponent.createAutoWarnBar("锁定坐骑无法放生，请先解锁");
                  return;
               }
               _loc6_ = CreateComponent.createWarnBar("",10);
               _loc6_.newAddEventListener("sure",onWanrBar);
               break;
            case 5:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_HORSE_FEED");
               break;
            case 6:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_HORSE_SOUL");
         }
         switch(_viewer.tabBarIndex)
         {
            case 0:
            case 1:
            case 5:
               changeHorseHandler();
         }
      }
      
      private function onWanrBar(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWanrBar);
         _loc2_.dispose();
         _loc2_ = null;
         if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
         {
            facade.sendNotification("CMD_SECOND_PASSWORD",{"isFree":true},"input");
            return;
         }
         sendFree();
      }
      
      private function sendFree() : void
      {
         var _loc2_:String = HorseModelManager.getIns().currentHorse.horseItemVo.entityId;
         var _loc1_:Object = {"entityId":_loc2_};
         var _loc3_:RequestVO = new RequestVO("scene.animalHandler.freeHorse",_loc1_,onFreeHorse);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onRideDownHorse(param1:Object) : void
      {
         trace(param1);
         var _loc3_:int = 0;
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = _loc3_;
         _loc2_.data.entityId = param1.entityId;
         _loc2_.data.status = param1.status;
         facade.sendNotification("CMD_UPDATE_HORSELIST",_loc2_);
         _viewer.update(_loc3_);
      }
      
      private function onFreeHorse(param1:Object) : void
      {
         trace(param1);
         var _loc3_:int = 1;
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = _loc3_;
         _loc2_.data.entityId = param1.entityId;
         facade.sendNotification("CMD_UPDATE_HORSELIST",_loc2_);
         if(HorseModelManager.getIns().getHorseNames().length > 0)
         {
            _viewer.update(_loc3_);
            changeHorseHandler();
         }
         else
         {
            removeMySelf();
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "UPDATE_PROPERTY":
            case "ATTRIBUTE_COMPLETE":
               _viewer.updateProperty();
               UserModelManager.getIns().updateHorse();
               _viewer.updateFight();
               break;
            case "FEED":
               _viewer.playExp();
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               _loc2_ = param1.getBody();
               if(_loc2_.hasOwnProperty("isFree"))
               {
                  sendFree();
               }
               break;
            case "RENAME_COMPLETE":
               _viewer.updateName("");
               break;
            case Const.NF_HORSE_SKILL_UPGRADE:
               _viewer.updateFight();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_PROPERTY","FEED","NF_SECOND_PASSWORD_COMPLETE","RENAME_COMPLETE","ATTRIBUTE_COMPLETE",Const.NF_HORSE_SKILL_UPGRADE];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               facade.removeMediator(NAME);
               break;
            case "btn_gm":
               facade.sendNotification("OPEN_RENAME",HorseModelManager.getIns().currentHorse.horseItemVo);
               break;
            case "btn_cjh":
               _viewer.addChild(cjhView);
               cjhView.update();
         }
      }
      
      private function onCjh(param1:MoonEvent) : void
      {
         var _loc3_:RequestProxy = new RequestProxy();
         var _loc4_:Object = param1.data;
         var _loc2_:Boolean = !!_loc4_.ticket;
         _loc3_.sendMessageSPWByType("scene.animalHandler.horseSpecialEvolution",callBackCjh,_loc4_,_loc2_);
      }
      
      private function callBackCjh(param1:Object) : void
      {
         cjhView.onClose(null);
         facade.sendNotification("CMD_ADD_REMOVE_ITEM",param1);
         Unify.updateGem(param1);
         HorseModelManager.getIns().currentHorse.updateData(param1.horse);
         _viewer.updateCurrHorse();
         _viewer.updateTx();
         changeHorseHandler();
         CreateComponent.createAutoWarnBar("进阶成功");
      }
      
      override public function onRemove() : void
      {
         _viewer.removeEventListener("complete",onSendMessage2);
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_gm").removeEventListener("click",onSendMessage);
         facade.removeMediator("HORSE_PROPERTY_MEDIATOR");
         facade.removeMediator("HORSE_EQUIP_MEDIATOR");
         facade.removeMediator("HORSE_FEED_MEDIATOR");
         facade.removeMediator("HORSE_EQU_REFINE_MEDIATOR");
         facade.removeMediator("HORSE_SOUL_MEDIATOR");
         facade.removeMediator("HORSE_SOUL_CHANGE_MEDIATOR");
         facade.removeMediator("RENAME_MEDIATOR");
         facade.removeMediator("SKILL_UPGRADE_MEDIATOR");
         facade.removeMediator("ATTRIBUTE_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

