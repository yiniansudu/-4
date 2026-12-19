package viewers.entitys.weapons
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.skills.SkillParam;
   import models.vo.BuffConfigVO;
   import models.vo.ManConfigVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.weapons.jianyis.MagicWeaponEntity2Yi;
   
   public class MagicWeaponEntity extends PlayerEntity
   {
      
      protected var _master:Entity;
      
      protected var _skillEntity:SkillEntity;
      
      protected var _skillConfigVo2:SkillConfigVO;
      
      protected var magicConfig:MagicweaponVo;
      
      public var enabled:Boolean = true;
      
      private var _magicNowCd:Number;
      
      protected var _needFollow:Boolean = true;
      
      private var _tempv:Vector2D;
      
      public var isPutDown:Boolean;
      
      public var jianYi:MagicWeaponEntity2Yi;
      
      public function MagicWeaponEntity()
      {
         super();
      }
      
      public function getManconfig() : MagicweaponVo
      {
         return ItemVoManager.getIns().getMagicweaponVoById(_userVo.charID);
      }
      
      override protected function getRes() : void
      {
         this.magicConfig = getManconfig();
         var _loc1_:int = this.magicConfig.resourceId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         _normalUrl = _loc2_.getManBattleURL();
         if(_loc2_.resourceType == 13)
         {
            this.resourceVo = _loc2_;
            _normalUrl = _loc2_.getManNormalURL();
            if(this.resourceVo.normal1)
            {
               _normalUrl = _loc2_.getManNormal1URL();
            }
         }
         _skillConfigVo = SkillModelManager.getIns().getSkillConfigVOByID(this.magicConfig.effect1);
         _skillConfigVo = _skillConfigVo.clone();
         _skillConfigVo.level = _userVo.level;
         _skillConfigVo.level2 = _userVo.level + 10;
         _skillConfigVo.updateBuff();
         if(userVo.roleName != null)
         {
            _skillConfigVo.cd *= CommonConfig.magicWeaponCDRate;
         }
         if(this.magicConfig.effect2)
         {
            _skillConfigVo2 = SkillModelManager.getIns().getSkillConfigVOByID(this.magicConfig.effect2);
            _skillConfigVo2 = _skillConfigVo2.clone();
            _skillConfigVo2.level = _userVo.level;
            _skillConfigVo2.level2 = _userVo.level + 10;
            _skillConfigVo2.updateBuff();
            if(userVo.roleName != null)
            {
               _skillConfigVo2.cd *= CommonConfig.magicWeaponCDRate;
            }
         }
         if(!isNaN(_magicNowCd))
         {
            _skillConfigVo.nowCD = _magicNowCd;
            if(_skillConfigVo.nowCD > 0)
            {
               this.display.visible = false;
            }
         }
      }
      
      override protected function loadNormal() : void
      {
         getRes();
         super.loadNormal();
      }
      
      public function follow(param1:Entity) : void
      {
         if(!param1)
         {
            return;
         }
         _master = param1;
         if(_body && param1.body && param1.bodyPosition)
         {
            _body.position.x = param1.bodyPosition.x;
            _body.position.y = param1.bodyPosition.y;
         }
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         var _loc3_:Body = Physics.Ins.createBox(new Rectangle(0,0,40,40));
         setPhysicsBody(_loc3_);
         _loc3_.shapes.at(0).filter.collisionGroup = 0;
         _loc3_.gravMass = 0;
         _material = Material.ice();
      }
      
      override public function getType() : String
      {
         return ManType.SKILL;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc8_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc9_:Number = Number(NaN);
         var _loc3_:Number = Number(NaN);
         var _loc5_:Number = Number(NaN);
         var _loc2_:Vector2D = null;
         var _loc7_:Number = Number(NaN);
         var _loc4_:Vector2D = null;
         super.advanceTime(param1);
         if(_master && _master.body && _needFollow)
         {
            if(!_tempv)
            {
               _tempv = new Vector2D();
            }
            _loc8_ = this._tempv;
            _loc6_ = 1;
            _loc6_ = getHasOther();
            _loc8_.x = _master.position.x - _master.direction * 70 * _loc6_;
            _loc8_.y = _master.position.y - 35;
            this.setDirection(_master.direction);
            _loc9_ = Math.abs(_master.body.velocity.length / 3 * 0.95);
            if(_loc9_ == 0)
            {
               _loc9_ = 10;
            }
            _loc3_ = _loc8_.x - position.x;
            _loc5_ = _loc8_.y - position.y;
            _loc8_.setXY(_loc3_,_loc5_);
            _loc2_ = _loc8_;
            _loc7_ = _loc2_.length;
            _loc4_ = _loc2_;
            _loc4_.x *= 0.1;
            _loc4_.y *= 0.1;
            if(_loc4_.length > _loc7_)
            {
               _loc4_.x = _loc4_.y = 0;
            }
            _position.x += _loc4_.x;
            _position.y += _loc4_.y;
         }
         updateDisplay();
         updateCD(param1);
      }
      
      protected function getHasOther() : int
      {
         return 1;
      }
      
      private function updateCD(param1:Number) : void
      {
         skillConfigVo.nowCD -= param1;
         if(skillConfigVo.nowCD <= 0)
         {
            skillConfigVo.nowCD = 0;
            if(this.display.visible == false && this.enabled)
            {
               this.display.visible = true;
            }
         }
      }
      
      override public function updateDisplay() : void
      {
         display.x = _position.x;
         display.y = _position.y;
         this.bodyPosition.x = display.x;
         this.bodyPosition.y = display.y;
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override public function getMoveType() : int
      {
         return 2;
      }
      
      override public function skill(param1:int) : void
      {
         if(this.isPutDown)
         {
            return;
         }
         if(false && GameData.uid == 100)
         {
         }
         if(enabled == false)
         {
            return;
         }
         if(_skillEntity && _skillEntity.deleted == false)
         {
            _skillEntity.handKey(72,1);
         }
         if(skillConfigVo.nowCD != 0 || !_assetDict)
         {
            return;
         }
         super.skill(param1);
         skillConfigVo.nowCD = skillConfigVo.cd;
         BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,skillConfigVo.id,0,this.userVo.type,this.userVo.campId);
         this.userVo.nowSkillHit = 0;
         toJianyiAttack(param1);
         onSkill();
         createMyBuff();
      }
      
      private function toJianyiAttack(param1:int) : void
      {
         if(jianYi)
         {
            jianYi.skill(param1);
         }
      }
      
      override public function createMyBuff() : void
      {
         var _loc1_:BuffConfigVO = null;
         var _loc2_:UserVO = null;
         if(this.skillConfigVo && this.skillConfigVo.myBuff)
         {
            _loc1_ = BuffModelManager.getIns().getBuffById(this.skillConfigVo.myBuff[0]);
            if(_loc1_ && _loc1_.type == 6)
            {
            }
            if(_loc1_)
            {
               if(_master)
               {
                  _loc2_ = _master.userVo;
                  BuffModelManager.getIns().createMyBuf(_loc2_,skillConfigVo);
               }
            }
         }
      }
      
      protected function onSkill() : void
      {
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x = BattleModelManager.getIns().viewPort.x;
         if(direction == -1)
         {
            _loc2_.x += 940;
         }
         _loc2_.y -= 140;
         var _loc1_:Class = SwordSkillEntity;
         if(this.userVo.charID == 429000003)
         {
            _loc1_ = SwordSkillEntity2;
         }
         else if(this.userVo.charID == 439000005)
         {
            _loc1_ = SwordSkillEntity3;
         }
         if(this.magicConfig && (this.magicConfig.classType == "Ling" || this.magicConfig.classType == "WuMing"))
         {
            _loc1_ = null;
         }
         _skillEntity = addSKillEntity("effect1_1",_skillConfigVo,_loc2_,true,this.userVo.campId,1,125,16,this.layerIndex,_loc1_);
      }
      
      override protected function canReleaseSkillParam() : Boolean
      {
         return true;
      }
      
      override public function destory() : void
      {
         super.destory();
         _master = null;
         if(jianYi)
         {
            jianYi.destory();
            jianYi = null;
         }
      }
      
      public function releaseSkcByJiYi(param1:UserVO, param2:SkillConfigVO, param3:Boolean = false, param4:Vector2D = null, param5:SkillParam = null) : void
      {
         var jiUid:String = jianYi && jianYi.userVo ? String(jianYi.userVo.entitieId) : "null";
         var uid:String = param1 ? String(param1.entitieId) : "null";
         var nextId:String = param2 ? String(param2.id) : "null";
         SimpleTextLog.getIns().log("SWORDYI_NEXT_TRY jianYi=" + Boolean(jianYi) + " jiUid=" + jiUid + " uid=" + uid + " next=" + nextId);
         if(jianYi && jianYi.userVo && param1 && jianYi.userVo.entitieId == param1.entitieId)
         {
            SimpleTextLog.getIns().log("SWORDYI_NEXT_RELEASE uid=" + uid + " next=" + nextId);
            jianYi.releaseSkc(param2,param3,param4,param5);
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         this.display.visible = false;
      }
      
      public function getCanReplace() : Boolean
      {
         return skillConfigVo.nowCD == 0;
      }
      
      public function setNowCd(param1:int) : void
      {
         if(skillConfigVo)
         {
            skillConfigVo.nowCD = param1;
            if(skillConfigVo.nowCD > 0)
            {
               this.display.visible = false;
            }
         }
         else
         {
            _magicNowCd = param1;
         }
         SimpleTextLog.getIns().log2("设置法宝cd=" + param1);
      }
      
      public function ToSkill(param1:uint, param2:PlayerEntity) : void
      {
      }
   }
}

