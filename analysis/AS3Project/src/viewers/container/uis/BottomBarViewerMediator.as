package viewers.container.uis
{
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import models.GameData;
   import models.constants.Const;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.ModuleManager;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.MediatorBasic;
   import modules.systemset.SystemSetMediator;
   import modules.skill.model.SkillUpgradeModel;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.component.MovieClipButton;
   import viewers.container.BattleMap;
   import viewers.container.XingTianBattleMap;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   
   import flash.utils.Dictionary;
   public class BottomBarViewerMediator extends Mediator
   {
      
      public static const NAME:String = "BottomBarViewer";
      
      private var _btnBB:MovieClipButton;
      
      private var _btnSkill:MovieClipButton;
      
      private var _btnFB:MovieClipButton;
      
      private var _btnCW:MovieClipButton;
      
      private var _btnZJ:MovieClipButton;
      
      private var _btnSZ:MovieClipButton;
      
      private var skillLight:MovieClip;
      
      private var _isForceOpen:Boolean;
      
      private var _noKey:Boolean;
      
      public function BottomBarViewerMediator(param1:Object)
      {
         super("BottomBarViewer",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         if(!UserModelManager.getIns().getCurretPlayerInfo() || UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
         {
            getview().mc.p2.visible = false;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.pmode == 1)
         {
            getview().mc.p2.visible = false;
         }
         _btnBB = new MovieClipButton(getview().mc.btn_bb);
         _btnBB.addEventListener("click",onBBClick);
         _btnSkill = new MovieClipButton(getview().mc.btn_jn);
         _btnSkill.addEventListener("click",onJNClick);
         _btnFB = new MovieClipButton(getview().mc.btn_fb);
         _btnFB.addEventListener("click",onFBClick);
         _btnCW = new MovieClipButton(getview().mc.btn_cw);
         _btnCW.addEventListener("click",onCWClick);
         _btnZJ = new MovieClipButton(getview().mc.btn_zj);
         _btnZJ.addEventListener("click",onZJClick);
         _btnSZ = new MovieClipButton(getview().mc.btn_sz);
         _btnSZ.addEventListener("click",onSZClick);
         facade.sendNotification(Const.NF_UPDATE_KEY_SET);
         GameData.stage.addEventListener("keyUp",onKeyDown);
         checkPK();
         checkPetBtn();
         checkBattle();
      }
      
      protected function getUILayer() : UILayer
      {
         var _loc1_:UILayerMediator = facade.retrieveMediator("UILayerMediator") as UILayerMediator;
         return _loc1_.getViewComponent() as UILayer;
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:MediatorBasic = null;
         var _loc5_:int = 0;
         if(GameData.stage.focus != null)
         {
            return;
         }
         if(GameData.playerIsInTown == true || !BattleModelManager.getIns().levelInfo)
         {
            return;
         }
         if(_noKey)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo.isPK() || BattleModelManager.getIns().levelInfo.isLegBoss() || BattleModelManager.getIns().levelInfo.isQC() || BattleModelManager.getIns().levelInfo.isPetPk() || BattleModelManager.getIns().levelInfo.isPetTrain() || BattleModelManager.getIns().isTeam || BattleModelManager.getIns().levelInfo.closeSys || BattleModelManager.getIns().levelInfo.isPantao() || BattleModelManager.getIns().levelInfo.isNewPlayer)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo.isCanNotUseShortKey)
         {
            return;
         }
         var _loc4_:int = int(param1.keyCode);
         if(BattleModelManager.getIns().levelInfo.closeSys_pet && _loc4_ == 66)
         {
            return;
         }
         var settingsKey:Boolean = _loc4_ == 27 || _loc4_ == 13;
         if(settingsKey)
         {
            if(param1.altKey || param1.ctrlKey || param1.shiftKey || !GameData.stage.mouseChildren) return;
            for each(_loc2_ in ModuleManager.getIns().module)
            {
               if(_loc2_.moduleName != "SystemSetMediator") return;
            }
         }
         var panelName:String;
         switch(_loc4_)
         {
            case 27: panelName = "SystemSetMediator"; break;
            case 13: panelName = ""; break;
            case 67: panelName = "BackPackMediator"; break;
            case 86: panelName = "SkillMediator"; break;
            case 66: panelName = "PetMediator"; break;
            case 78: panelName = "HorseMediator"; break;
            default: return;
         }
         for each(_loc2_ in ModuleManager.getIns().module)
         {
            if(_loc2_.moduleName == panelName)
            {
               _loc2_.removeMySelf();
               return;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < getUILayer().numChildren)
         {
            if(getUILayer().getChildAt(_loc5_) is load_moudule)
            {
               return;
            }
            _loc5_++;
         }
         switch(_loc4_)
         {
            case 27:
               onSZClick(param1);
               break;
            case 13:
               SystemSetMediator.returnToMap();
               break;
            case 67:
               openPack();
               break;
            case 86:
               openSkill();
               break;
            case 66:
               facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_PET");
               break;
            case 78:
               facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_HORSE");
         }
      }
      
      protected function onFBClick(param1:Event) : void
      {
         facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_MAGICWEAPON");
      }
      
      protected function onCWClick(param1:Event) : void
      {
         facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_PET");
      }
      
      protected function onZJClick(param1:Event) : void
      {
         facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_HORSE");
      }
      
      protected function onSZClick(param1:Event) : void
      {
         facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_SYSTEMSET");
      }
      
      protected function onJNClick(param1:Event) : void
      {
         openSkill();
      }
      
      protected function onBBClick(param1:Event) : void
      {
         openPack();
      }
      
      private function openSkill() : void
      {
         if(skillLight)
         {
            getview().mc.removeChild(skillLight);
            skillLight = null;
         }
         facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_SKILL");
      }
      
      private function openPack() : void
      {
         facade.sendNotification(Const.CMD_SYNC_DROP,null,"CMD_CREATE_BACKPACK");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange","NF_START_BATTLE",Const.SYNC_DROP_COMPLETE,Const.NF_UPDATE_KEY_SET,"NF_PLAY_WU_SHUAN","nfCatchPetMode","nfItemMode","nfItemTypeMode","nfSkillMode","CMD_CATCH_PET_COMPLETE","NF_CHANGE_PLAYER_TYPE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfPlayerInfoChange":
               updateInfo(param1.getBody() as UserVO);
               break;
            case "NF_START_BATTLE":
               if(!UserModelManager.getIns().getCurretPlayerInfo() || UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
               {
                  getview().mc.p2.visible = false;
               }
               else
               {
                  getview().mc.p2.visible = true;
               }
               if(UserModelManager.getIns().playerUserVo1.isNewPlayer)
               {
                  addBtnEffect();
               }
               if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.pmode == 1)
               {
                  getview().mc.p2.visible = false;
               }
               getview().clearCD(1);
               getview().clearCD(2);
               checkPK();
               checkPetBtn();
               checkBattle();
               break;
            case Const.SYNC_DROP_COMPLETE:
               facade.sendNotification(param1.getType());
               break;
            case Const.NF_UPDATE_KEY_SET:
               if(GameData.playerIsInTown)
               {
                  return;
               }
               if(param1.getBody())
               {
                  updateKeySet(param1.getBody() as UserVO);
               }
               else if(!(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isFixed()))
               {
                  updateKeySet(UserModelManager.getIns().playerUserVo1);
                  updateKeySet(UserModelManager.getIns().playerUserVo2);
               }
               break;
            case "NF_PLAY_WU_SHUAN":
               getview().releaseWuShuan(param1.getBody() as UserVO);
               break;
            case "nfCatchPetMode":
               getview().changeToCathPetMode(param1.getBody().user);
               break;
            case "nfItemTypeMode":
               getview().changeToItemTypeMode(param1.getBody().user);
               break;
            case "nfItemMode":
               getview().changeToItemMode(param1.getBody().user,param1.getBody().check);
               break;
            case "nfSkillMode":
               getview().changeToSkillMode(param1.getBody().user);
               break;
            case "CMD_CATCH_PET_COMPLETE":
               getview().updatePropNum();
               break;
            case "NF_SHOW_BOTTOM_BUTTON":
               break;
            case "NF_CHANGE_PLAYER_TYPE":
               this.getview().changeUserVo(param1.getBody() as UserVO);
         }
      }
      
      private function checkBattle() : void
      {
         _noKey = false;
         if(BattleModelManager.getIns().levelInfo.isPantao())
         {
            _btnBB.enabled(false);
            _btnBB.gray(true);
            _btnSkill.enabled(false);
            _btnSkill.gray(true);
            _btnFB.enabled(false);
            _btnFB.gray(true);
            _btnCW.enabled(false);
            _btnCW.gray(true);
            _btnZJ.enabled(false);
            _btnZJ.gray(true);
         }
         else
         {
            _btnBB.enabled(true);
            _btnBB.gray(false);
            _btnSkill.enabled(true);
            _btnSkill.gray(false);
            _btnFB.enabled(true);
            _btnFB.gray(false);
            _btnCW.enabled(true);
            _btnCW.gray(false);
            _btnZJ.enabled(true);
            _btnZJ.gray(false);
         }
         if(BattleModelManager.getIns().levelInfo && (BattleModelManager.getIns().levelInfo.isNewPlayer || BattleModelManager.getIns().levelInfo.id == 1) && NewGuidManager.getIns().showBottom == false)
         {
            _btnBB.visible = false;
            _btnSkill.visible = false;
            _btnFB.visible = false;
            _btnCW.visible = false;
            _btnZJ.visible = false;
            _btnSZ.visible = false;
            getview().mc.mc_b1.visible = false;
            _noKey = true;
         }
      }
      
      private function checkPK() : void
      {
         if(BattleModelManager.getIns().levelInfo.isPK() || BattleModelManager.getIns().levelInfo.isLegBoss() || BattleModelManager.getIns().levelInfo.isQC() || BattleModelManager.getIns().levelInfo.isPetTrain() || BattleModelManager.getIns().isTeam || BattleModelManager.getIns().levelInfo.closeSys || BattleModelManager.getIns().levelInfo.isNewPlayer)
         {
            _btnBB.visible = _btnSkill.visible = _btnFB.visible = _btnCW.visible = _btnZJ.visible = _btnSZ.visible = false;
            getview().mc.mc_b1.visible = false;
         }
         else
         {
            _btnBB.visible = _btnSkill.visible = _btnFB.visible = _btnCW.visible = _btnZJ.visible = _btnSZ.visible = true;
            getview().mc.mc_b1.visible = true;
         }
      }
      
      private function checkPetBtn() : void
      {
         if(BattleModelManager.getIns().levelInfo.closeSys_pet)
         {
            _btnCW.enabled(false);
            _btnCW.gray(true);
         }
         else
         {
            _btnCW.enabled(true);
            _btnCW.gray(false);
         }
      }
      
      private function addBtnEffect() : void
      {
         var _loc1_:Class = null;
         if(NewGuidManager.getIns().isVer2)
         {
            return;
         }
         if(SkillUpgradeModel.getIns().isSkillWarn())
         {
            if(skillLight == null)
            {
               _loc1_ = AssetManager.getIns().getClass("town1","btn_light");
               skillLight = new _loc1_();
               skillLight.scaleX = skillLight.scaleY = 0.6;
               getview().mc.addChild(skillLight);
               getview().mc.addChild(getview().mc.btn_jn);
               skillLight.x = getview().mc.btn_jn.x;
               skillLight.y = getview().mc.btn_jn.y;
            }
         }
      }
      
      private function updateKeySet(param1:UserVO) : void
      {
         getview().updateKeySet(param1);
      }
      
      private function updateInfo(param1:UserVO) : void
      {
         if(!param1 || param1.type != "role" || param1.isRole == false)
         {
            return;
         }
         if(param1.userId != UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            return;
         }
         param1 = param1.getCurrentUVO();
         if(BattleMap.Ins && BattleMap.Ins is XingTianBattleMap)
         {
            if(BattleModelManager.getIns().levelInfo && !BattleModelManager.getIns().levelInfo.isRole(param1))
            {
               return;
            }
         }
         getview().update(param1);
      }
      
      private function updateHorseInfo(param1:UserVO) : void
      {
         if(!param1 || param1.type != ManType.HORSE)
         {
            return;
         }
         if(param1.userId != UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            return;
         }
         getview().update(param1);
      }
      
      public function getview() : BottomBarViewer
      {
         return getViewComponent() as BottomBarViewer;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

