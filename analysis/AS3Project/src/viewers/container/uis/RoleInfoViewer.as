package viewers.container.uis
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.configs.LevelConfigVO;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.HorseVO;
   import models.vo.ManConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import modules.pet.model.PetModelManager;
   import modules.utils.IconLoad;
   import modules.utils.buff.BuffIcon;
   import viewers.component.HorseCDEffMc;
   import viewers.component.ViewerBasic;
   
   public class RoleInfoViewer extends ViewerBasic
   {
      
      private var _mcHp:MovieClip;
      
      private var _mcMp:MovieClip;
      
      private var _mcExp:MovieClip;
      
      private var _mc:MovieClip;
      
      private var _p:int;
      
      private var horseCD:HorseCDEffMc;
      
      private var _type:String;
      
      private var _petMc:MovieClip;
      
      private var _petHeadIcon:IconLoad;
      
      private var _petHeadIconName:String;
      
      public function RoleInfoViewer(param1:int)
      {
         this._p = param1;
         super();
      }
      
      public function get p() : int
      {
         return _p;
      }
      
      public function getBtnRevive() : DisplayObject
      {
         return _mc.btn_revive.btn_revive;
      }
      
      public function change(param1:String = "roleInfo") : void
      {
         if(param1 == "roleInfo")
         {
            _type = "role";
         }
         else
         {
            _type = ManType.HORSE;
         }
         var _loc2_:Class = _ass.getClass("mission",param1 + p);
         if(_mc)
         {
            removeChild(_mc);
         }
         _mc = null;
         if(horseCD)
         {
            horseCD.destroy();
         }
         horseCD = null;
         _mc = new _loc2_();
         addChild(_mc);
         if(_mc.mc_luobo)
         {
            _mc.mc_luobo.visible = false;
         }
         _mcHp = _mc.mcHp;
         _mcMp = _mc.mcMp;
         _mcExp = _mc.mcExp;
         reMask(_mcHp);
         reMask(_mcMp);
         reMask(_mcExp);
         _mc.smallHead.visible = false;
         if(!_petMc)
         {
            _loc2_ = _ass.getClass("mission","petInfo" + p);
            _petMc = new _loc2_();
            addChild(_petMc);
            _petMc.y = 100;
            _petMc.visible = false;
            if(p == 2)
            {
               _petMc.x = 42;
            }
            reMask(_petMc.mcHp);
            reMask(_petMc.mcExp);
         }
      }
      
      override public function initialization() : void
      {
         super.initialization();
         change();
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
      }
      
      public function update(param1:UserVO) : void
      {
         var _loc6_:int = 0;
         var _loc5_:HorseVO = null;
         var _loc2_:int = 0;
         var _loc4_:ResourceVO = null;
         if(param1.ps != p)
         {
            return;
         }
         if(param1.type != _type)
         {
            return;
         }
         param1 = param1.getCurrentUVO();
         if(param1.isDie)
         {
            param1.hp = 0;
            if(!param1.isPk && !_mc.btn_revive.visible && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _mc.btn_revive.visible = true;
            }
         }
         else if(_mc.btn_revive.visible)
         {
            _mc.btn_revive.visible = false;
         }
         _mc.txt_lev.text = param1.level + "";
         var _loc3_:Number = Math.round(param1.hpMax);
         if(param1.hpMax2 > 0)
         {
            _loc3_ = param1.hpMax2;
         }
         _mc.txt_hp.text = Math.round(param1.hp) + "/" + _loc3_;
         if(_type == ManType.HORSE)
         {
            _loc5_ = param1 as HorseVO;
            _mc.txt_mp.text = _loc5_.fatigueMax - _loc5_.fatigue + "/" + _loc5_.fatigueMax;
            updatePer(_mcMp,(_loc5_.fatigueMax - _loc5_.fatigue) / _loc5_.fatigueMax);
            _loc2_ = param1.charID / 100 - 10000;
            _loc4_ = ResourceManager.getIns().getResourcesByID(param1.configVo.resourcesId);
            if(_loc4_ && _loc4_.frame > 0)
            {
               _loc2_ = _loc4_.frame;
            }
            _mc.head.gotoAndStop(_loc2_);
            _loc6_ = ManModelManager.getIns().getRoleIconFrame(_loc5_.parent.charID);
            _mc.smallHead.gotoAndStop(_loc6_);
            _mc.smallHead.visible = true;
         }
         else
         {
            _mc.txt_mp.text = param1.mp + "/" + param1.mpMax;
            updatePer(_mcMp,param1.mp / param1.mpMax);
            _loc6_ = ManModelManager.getIns().getRoleIconFrame(param1.charID);
            _mc.head.gotoAndStop(_loc6_);
            if(_mc.mc_luobo)
            {
               _mc.mc_luobo.visible = param1.charID == 20001;
               if(_mc.mc_luobo.visible)
               {
                  _mc.mc_luobo.mc_barMask.scaleY = param1.getLuoBoPercent();
                  _mc.mc_luobo.mc_fullEff.visible = param1.getLuoBoPercent() >= 1;
               }
            }
            showHorseSM(param1);
         }
         _mc.txt_exp.text = param1.experience + "/" + UserModelManager.getIns().getNextLevelExp(param1.level);
         updatePer(_mcHp,param1.hp / _loc3_);
         updatePer(_mcExp,param1.experience / UserModelManager.getIns().getNextLevelExp(param1.level));
      }
      
      private function showHorseSM(param1:UserVO) : void
      {
         var _loc2_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc3_:HorseInfoVo = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(param1.ps);
         if(_loc3_)
         {
            _loc2_ = _loc3_.horseConfigVo.id / 100 - 10000;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc3_.horseConfigVo.resourcesId);
            if(_loc4_ && _loc4_.frame > 0)
            {
               _loc2_ = _loc4_.frame;
            }
            _mc.smallHead.gotoAndStop(_loc2_);
            _mc.smallHead.visible = true;
            if(!horseCD)
            {
               horseCD = new HorseCDEffMc(_mc.smallHead,_loc3_,param1);
            }
            if(horseCD)
            {
               horseCD.advanceTime();
            }
         }
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         param1.mcMask.scaleX = param2;
      }
      
      public function getHeadMcPoint() : Point
      {
         return _mc.head.localToGlobal(new Point());
      }
      
      public function updateHorse(param1:UserVO, param2:Boolean) : void
      {
         if(_type != "role")
         {
            return;
         }
         if(param2 == false)
         {
            _mc.smallHead.visible = false;
         }
         else
         {
            showHorseSM(param1);
         }
      }
      
      public function updatePet(param1:UserVO) : void
      {
         var _loc2_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         if(_loc2_ && _loc2_.take && _loc2_.take.length > 0)
         {
            if(int(_loc2_.take[0]) == 0)
            {
               param1 = null;
            }
         }
         if(!param1 || BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isPetTrainMain())
         {
            _petMc.visible = false;
            return;
         }
         _petMc.visible = true;
         _petMc.txt_lev.text = param1.level.toString();
         _petMc.txt_hp.text = Math.round(param1.hp) + "/" + Math.round(param1.hpMax);
         updatePer(_petMc.mcHp,param1.hp / param1.hpMax);
         _petMc.txt_exp.text = param1.experience + "/" + PetModelManager.getIns().getPetExpById(param1.level).upgradeEXP;
         updatePer(_petMc.mcExp,param1.experience / PetModelManager.getIns().getPetExpById(param1.level).upgradeEXP);
         var _loc4_:ManConfigVO = param1.configVo;
         var _loc3_:int = _loc4_.resourcesId;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc3_);
         if(_loc5_)
         {
            var _loc6_:PetConfigVO = _loc4_ as PetConfigVO;
            if(_loc5_.frame > _petMc.head.totalFrames && _loc6_ && _loc6_.petHeadIcon)
            {
               if(!_petHeadIcon)
               {
                  _petHeadIcon = new IconLoad();
                  _petHeadIcon.type = IconLoad.PET_HEAD;
                  _petHeadIcon.transform.matrix = _petMc.head.transform.matrix.clone();
                  _petMc.addChild(_petHeadIcon);
               }
               if(_petHeadIconName != _loc6_.petHeadIcon)
               {
                  _petHeadIconName = _loc6_.petHeadIcon;
                  _petHeadIcon.load(_petHeadIconName);
               }
               _petHeadIcon.visible = true;
               _petMc.head.visible = false;
            }
            else
            {
               if(_petHeadIcon)
               {
                  _petHeadIcon.visible = false;
               }
               _petMc.head.visible = true;
               _petMc.head.gotoAndStop(_loc5_.frame);
            }
         }
      }
      
      public function addBuff(param1:Object) : void
      {
         var _loc2_:BuffIcon = null;
         var _loc4_:BuffVO = param1.buff;
         var _loc3_:UserVO = param1.user;
         var _loc5_:String = param1.url;
         if(_loc3_ && _loc3_.userId == UserModelManager.getIns().playerUserVo1.userId)
         {
            _loc2_ = new BuffIcon(_loc5_,_loc4_);
            if(_loc3_.type == "pet")
            {
               if(_petMc && _loc3_.ps == p)
               {
                  _petMc.addChild(_loc2_);
                  _loc2_.y = 62;
                  updateBuffIcon(_petMc);
               }
            }
            else if(_mc && _loc3_.ps == p)
            {
               _mc.addChild(_loc2_);
               _loc2_.y = 72;
               updateBuffIcon(_mc);
            }
         }
      }
      
      public function delBuff(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc2_:BuffIcon = null;
         var _loc6_:int = 0;
         var _loc3_:BuffIcon = null;
         var _loc5_:BuffVO = param1.buff;
         var _loc4_:UserVO = param1.user;
         if(_petMc)
         {
            _loc7_ = 0;
            while(_loc7_ < _petMc.numChildren)
            {
               _loc2_ = _petMc.getChildAt(_loc7_) as BuffIcon;
               if(_loc2_ && _loc2_.buff.id == _loc5_.id)
               {
                  _loc2_.destroy();
                  break;
               }
               _loc7_++;
            }
            updateBuffIcon(_petMc);
         }
         if(_mc)
         {
            _loc6_ = 0;
            while(_loc6_ < _mc.numChildren)
            {
               _loc3_ = _mc.getChildAt(_loc6_) as BuffIcon;
               if(_loc3_ && _loc3_.buff.id == _loc5_.id)
               {
                  _loc3_.destroy();
                  break;
               }
               _loc6_++;
            }
            updateBuffIcon(_mc);
         }
      }
      
      private function updateBuffIcon(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 79;
         if(p == 2)
         {
            _loc3_ = 119;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            if(param1.getChildAt(_loc2_) is BuffIcon)
            {
               param1.getChildAt(_loc2_).x = _loc3_;
               if(p == 2)
               {
                  _loc3_ -= 32;
               }
               else
               {
                  _loc3_ += 32;
               }
            }
            _loc2_++;
         }
      }
      
      public function refreshPetExp(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:UserVO = null;
         var _loc3_:Array = [UserModelManager.getIns().playerUserVo1,UserModelManager.getIns().playerUserVo2];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_)
            {
               _loc2_ = _loc2_.getCurrentUVO();
               if(param1.type == "pet" && _loc2_.currentPet && PetUserVO(_loc2_.currentPet).petInfo.petItemVo.entityId == param1.entityId)
               {
                  _loc2_.currentPet.experience = param1.exp;
                  this.update(_loc2_);
               }
               if(param1.type == "horse" && _loc2_.currentHorser && HorseVO(_loc2_.currentHorser).hosrseInfo.horseItemVo.entityId == param1.entityId)
               {
                  _loc2_.currentHorser.experience = param1.exp;
                  this.update(_loc2_);
               }
            }
            _loc4_++;
         }
      }
      
      public function releaseLuobo(param1:UserVO) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.userId != UserModelManager.getIns().playerUserVo1.userId)
         {
            return;
         }
         if(param1.ps != p)
         {
            return;
         }
         if(param1.type != _type)
         {
            return;
         }
         _mc.mc_luobo.mc_barMask.scaleY = 0;
         _mc.mc_luobo.mc_fullEff.visible = false;
         _mc.mc_luobo.mc_releaseEff.gotoAndPlay(1);
         _mc.mc_luobo.mc_releaseEff.visible = true;
      }
   }
}

