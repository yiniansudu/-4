package modules.magicweapon
{
   import controllers.SecondPassWordCmd;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.magicweapon.model.MagicModelManager;
   import modules.magicweapon.view.MagLuckyWashMediator;
   import modules.magicweapon.view.MagPropertyMediator;
   import modules.magicweapon.view.MagSkillMediator;
   import modules.magicweapon.view.MagWashMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicWeaponMediator extends MediatorBasic
   {
      
      private var _viewer:MagicWeaponModule;
      
      public function MagicWeaponMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MagicWeaponMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MagicWeaponModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sj").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sjTicket").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sxcz").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_mfcz").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz_1").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz_2").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz_3").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jj").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_qy").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("OPEN_SKILL",onOpenCloseSkill);
      }
      
      protected function onOpenCloseSkill(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_SKILL",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new MagPropertyMediator("PROPERTY_MEDIATOR",_viewer));
         facade.registerMediator(new MagWashMediator("WASH_MEDIATOR",_viewer));
         facade.registerMediator(new MagLuckyWashMediator("WASH_LUCKY_MEDIATOR",_viewer));
         facade.registerMediator(new MagSkillMediator("SKILL_MEDIATOR",_viewer.skillContainer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE" === _loc2_)
         {
            _viewer.update();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var proxy:RequestProxy;
         var propName:String;
         var warnBar:WarnBar;
         var param:Object;
         var rvo:RequestVO;
         var e:Event = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         var data:Object = _viewer.data;
         viewer.addCover(1);
         proxy = new RequestProxy();
         switch(btn.name)
         {
            case "btn_close":
               facade.removeMediator(NAME);
               break;
            case "btn_sxcz":
               if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.amuletResetItem) == null)
               {
                  CreateComponent.createAutoWarnBar("道具不足");
                  return;
               }
               propName = ItemVoManager.getIns().getPropName(CommonConfig.amuletResetItem);
               warnBar = CreateComponent.createWarnBar(Unify.tip(539,propName));
               warnBar.newAddEventListener("sure",onWarnBar);
               warnBar.name = "sxcz";
               break;
            case "btn_sj":
               param = {"pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum};
               rvo = new RequestVO("scene.equipHandler.upgradeMagicEquip",param,upgradeBackFun);
               facade.sendNotification("cmdRequestServer",rvo);
               break;
            case "btn_sjTicket":
               warnBar = CreateComponent.createWarnBar("你确定花费" + _viewer.ticket + "点券升级吗？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function():void
                  {
                     if(Unify.checkGem(_viewer.ticket))
                     {
                        param = {"pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum};
                        proxy.sendMessageSPW("scene.equipHandler.upgradeMagicEquipTicket",upgradeBackFun,param);
                        return;
                     }
                  };
               })());
               break;
            case "btn_cz_3":
               facade.sendNotification("OPEN_WASH",data);
               break;
            case "btn_mfcz":
               Unify.againSure(390).backFunction = function():void
               {
                  data.resetType = 1;
                  if(VipModelManager.getIns().vipVo.magicweaponWashCanChange == 0)
                  {
                     if(SecondPassWordCmd.doSecond("scene.equipHandler.resetAmulet",data,resetBackFun))
                     {
                        rvo = new RequestVO("scene.equipHandler.resetAmulet",data,resetBackFun);
                        facade.sendNotification("cmdRequestServer",rvo);
                     }
                  }
                  else
                  {
                     facade.sendNotification("OPEN_PROPERTY",data);
                  }
               };
               break;
            case "btn_jj":
               if(MagicModelManager.getIns().evolveItemNumById(_viewer.itemId) == false)
               {
                  CreateComponent.createAutoWarnBar("道具不足");
                  return;
               }
               param = {"pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum};
               rvo = new RequestVO("scene.equipSecondHandler.changeMagicEquip",param,upgradeBackFun);
               facade.sendNotification("cmdRequestServer",rvo);
               break;
            case "btn_qy":
               facade.sendNotification("OPEN_LUCKY_WASH",data);
               break;
            case "btn_cz_1":
               if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.growthRateReset) == null)
               {
                  CreateComponent.createAutoWarnBar("道具不足");
                  return;
               }
               data.resetType = 3;
               facade.sendNotification("OPEN_PROPERTY",data);
               return;
            case "btn_cz_2":
               if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.fiveElementsReset) == null)
               {
                  CreateComponent.createAutoWarnBar("道具不足");
                  return;
               }
               data.resetType = 2;
               facade.sendNotification("OPEN_PROPERTY",data);
               return;
         }
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:RequestVO = null;
         var _loc2_:Object = null;
         var _loc6_:WarnBar = param1.currentTarget as WarnBar;
         var _loc3_:String = _loc6_.name;
         _loc6_.newRemoveEventListener("sure",onWarnBar);
         _loc6_.removeFromParent(true);
         _loc6_ = null;
         _loc4_ = _viewer.data;
         if(_loc3_ == "sxcz")
         {
            _loc4_.resetType = 1;
            _loc4_["useItem"] = true;
         }
         else
         {
            _loc2_ = {"pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum};
            _loc5_ = new RequestVO("scene.equipHandler.upgradeMagicEquip",_loc2_,upgradeBackFun);
            facade.sendNotification("cmdRequestServer",_loc5_);
         }
         if(_loc4_ != null)
         {
            if(SecondPassWordCmd.doSecond("scene.equipHandler.resetAmulet",_loc4_,resetBackFun))
            {
               _loc5_ = new RequestVO("scene.equipHandler.resetAmulet",_loc4_,resetBackFun);
               facade.sendNotification("cmdRequestServer",_loc5_);
            }
         }
         updateLucky(_loc4_);
      }
      
      private function upgradeBackFun(param1:Object) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         var _loc3_:Object = param1["magicEquip"];
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(_loc3_);
         _loc2_.type = param1["pNum"];
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         if(param1.hasOwnProperty("totalSpirit"))
         {
            UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         }
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         if(param1.hasOwnProperty("item"))
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(param1.item.itemId,param1.item.count,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         _viewer.update();
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s1",
            "effect":_viewer.getMovieClip("effect_mc")
         });
      }
      
      private function updateLucky(param1:Object) : void
      {
         if(param1.amuletLuckyReset)
         {
            MagicModelManager.getIns().updateLucky(param1.amuletLuckyReset);
         }
      }
      
      private function resetBackFun(param1:Object) : void
      {
         trace(param1);
         updateLucky(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         var _loc3_:Object = param1["magicEquip"];
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(_loc3_);
         _loc2_.type = param1["pNum"];
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         if(param1.itemId > 0 && param1.itemNum > 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemId = param1.itemId;
            _loc2_.num = param1.itemNum;
            _loc2_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         if(param1.vipMagicEquipNum)
         {
            VipModelManager.getIns().vipInfoVo.magicEquipNum = param1.vipMagicEquipNum;
            _viewer.isShowFreeBtn();
         }
         _viewer.update();
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sj").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sxcz").removeEventListener("click",onSendMessage);
         facade.removeMediator("PROPERTY_MEDIATOR");
         facade.removeMediator("WASH_MEDIATOR");
         facade.removeMediator("WASH_LUCKY_MEDIATOR");
         facade.removeMediator("SKILL_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

