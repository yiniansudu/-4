package viewers.entitys.man
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.FightAttributeVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.enemys.E3373;
   import viewers.entitys.man.skills.zwj2.Z2e1;
   import viewers.entitys.man.skills.zwj2.Z2e2;
   
   public class ZWJ2Entity extends RoleEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect1_1:Z2e1;
      
      private var _effect2_1:Z2e2;
      
      private var _effect4Pos:Array = [1,1];
      
      private var _tempEffect4Pos:Array;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _sonTargetPos:Vector.<Vector2D> = new Vector.<Vector2D>();
      
      private var _skillConfigVo2c:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skill2Awake1:Boolean = false;
      
      private var _skill2Awake2:Boolean = false;
      
      private var _skill5Awake1:Boolean = false;
      
      private var _skill5Awake2:Boolean = false;
      
      private var _eff5links:Array = ["effect5_1","effect5_2","effect5_3"];
      
      private var _tempeff5links:Array = [];
      
      private var _effect5_1:SkillEntity;
      
      private var _skill4Awake2:Boolean;
      
      private var _addedSpeed:Number = 0;
      
      public function ZWJ2Entity()
      {
         super();
         _maxAttak = 43;
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc5_:int = userVo.keyBoard.getActionByKey(param1);
         var _loc4_:Boolean = false;
         if(_loc5_ == 71 && getAttacking() == false)
         {
         }
         super.onKeyDown(param1);
      }
      
      override protected function onAttacking() : void
      {
         var _loc1_:int = 0;
         if(currentActionState == 71)
         {
            if(!_skillConfigVo1)
            {
               _skillConfigVo1 = skillConfigVo.clone();
            }
            else
            {
               skillConfigVo.shootSpeedX = _skillConfigVo1.shootSpeedX;
            }
         }
         else if(currentActionState == 74)
         {
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               if(_sons[_loc1_].deleted == false)
               {
                  E3373(_sons[_loc1_]).goToDie();
               }
               _loc1_++;
            }
            _sons.length = 0;
            if(!_skillConfigVo4)
            {
               _skillConfigVo4 = skillConfigVo;
            }
            _skill4Awake2 = true;
         }
         else if(currentActionState == 75)
         {
            if(!_skillConfigVo5)
            {
               _skillConfigVo5 = skillConfigVo;
            }
         }
         super.onAttacking();
      }
      
      override protected function onBeginSkil() : void
      {
         clearEff2();
         _addedSpeed = 0;
         super.onBeginSkil();
      }
      
      private function clearEff2() : void
      {
         var _loc1_:FightAttributeVO = null;
         if(_effect2_1)
         {
            this.body.gravMass = _gravity;
            _buff_ba_ti = false;
            this.updateDirection(_effect2_1.direction);
            _effect2_1.destory();
            _effect2_1 = null;
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,19007401);
            if(_nowAnimation)
            {
               _nowAnimation.visible = true;
            }
            _loc1_ = RoleConfigVO(manConfigVo).fightConfig;
            _walkX_accelerationMax -= _addedSpeed;
            _walkY_accelerationMax = _loc1_.yMove;
            _run_accelerationMax -= _addedSpeed;
            _skill2Awake1 = false;
            _skill2Awake2 = false;
         }
      }
      
      override public function skill(param1:int) : void
      {
         if(param1 == 74)
         {
            _sonTargetPos.length = 0;
            _sonTargetPos.push(new Vector2D(BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 200 - 200));
            _sonTargetPos.push(new Vector2D(BattleModelManager.getIns().viewPort.x + 200 + 200));
         }
         super.skill(param1);
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(_effect2_1 && _effect2_1.eff2 && _skill2Awake1 == false && _skill2Awake2 == false)
         {
            return false;
         }
         if(_skill2Awake1)
         {
            return false;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override public function get canJump() : Boolean
      {
         if(_effect2_1 && _effect2_1.eff2 && _skill2Awake1 == false && _skill2Awake2 == false)
         {
            return false;
         }
         if(_skill2Awake1)
         {
            return false;
         }
         return super.canJump;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_effect2_1)
         {
            if(_effect2_1.deleted)
            {
               clearEff2();
               addEffect2_2();
            }
            else
            {
               _buff_ba_ti = true;
               if(_effect2_1 && _effect2_1.body && this.body)
               {
                  if(_skill2Awake1 == false)
                  {
                     _effect2_1.bodyPosition.setxy(this.bodyPosition.x,this.bodyPosition.y);
                  }
                  else
                  {
                     this.bodyPosition.setxy(_effect2_1.bodyPosition.x,_effect2_1.bodyPosition.y);
                     if(_effect2_1 && _effect2_1.eff2 && _effect1_1.chuiZi && _effect1_1.chuiZi.deleted == false)
                     {
                        _effect1_1.chuiZi.destory();
                     }
                  }
               }
            }
         }
         if(_effect5_1)
         {
            if(_effect5_1.deleted)
            {
               createEff5();
            }
            else if(this._effect5_1 && this._effect5_1.body)
            {
               _loc2_ = this._effect5_1.body.position;
               _loc2_.x = this.position.x;
               _loc2_.y = this.position.y;
               this._effect5_1.body.position = _loc2_;
               this._effect5_1.updateDirection(this.direction);
               if(this.isDie || this.deleted)
               {
                  this._effect5_1.destory();
                  this._effect5_1 = null;
               }
            }
         }
      }
      
      private function addEffect2_2() : void
      {
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc3_:Vector2D = null;
         _skillConfigVo2c = skillConfigVo.clone();
         _skillConfigVo2c.shootTime = 5000;
         var _loc1_:FightAttributeVO = RoleConfigVO(manConfigVo).fightConfig;
         _skill2Awake1 = _skill2Awake2 = false;
         if(_skillConfigVo2c.id == 1106120)
         {
            _skill2Awake1 = true;
         }
         else if(_skillConfigVo2c.id == 1106220)
         {
            _skill2Awake2 = true;
         }
         var _loc5_:Vector2D = this.position.clone();
         var _loc2_:int = this.direction;
         if(_skill2Awake1)
         {
            _loc5_.y -= 30;
            if(_effect1_1 && _effect1_1.chuiZi && _effect1_1.chuiZi.deleted == false)
            {
               _skillConfigVo2c.shootSpeedX = _loc1_.xRun * 5;
               _loc3_ = new Vector2D(_effect1_1.chuiZi.position.x,_effect1_1.chuiZi.position.y - 10).subtract(this.position);
               _skillConfigVo2c.shootTime = Math.abs(_loc3_.length) / _skillConfigVo2c.shootSpeedX * 1000 / 3;
               _loc3_.normalize();
               _skillConfigVo2c.shootSpeedY = Math.sin(_loc3_.angle) * _skillConfigVo2c.shootSpeedX;
               _skillConfigVo2c.shootSpeedX = Math.cos(_loc3_.angle) * _skillConfigVo2c.shootSpeedX;
               _loc2_ = 1;
            }
            else
            {
               _skill2Awake1 = false;
            }
         }
         _effect2_1 = addSKillEntity("effect2_1",_skillConfigVo2c,_loc5_,true,this.userVo.campId,1,2,2,-1,Z2e2,_loc2_) as Z2e2;
         Z2e2(_effect2_1).setRealSkill(skillConfigVo);
         Z2e2(_effect2_1).setParent(this);
         var _loc4_:int = 0;
         if(_skill2Awake1)
         {
            _loc4_ = 1;
         }
         else if(_skill2Awake2)
         {
            _loc4_ = 2;
         }
         Z2e2(_effect2_1).setAwake(_loc4_);
         if(!_skill2Awake1)
         {
            if(_skill2Awake2)
            {
               _addedSpeed = _loc1_.xRun * 3 - _loc1_.xMove;
               _run_accelerationMax += _addedSpeed;
               _walkX_accelerationMax += _addedSpeed;
            }
            else
            {
               _addedSpeed = _loc1_.xRun * 1.5 - _loc1_.xMove;
               _run_accelerationMax += _addedSpeed;
               _walkX_accelerationMax += _addedSpeed;
            }
         }
         super.skill2();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         super.updateAnimation(param1);
         if(_nowAnimation && _effect2_1)
         {
            _nowAnimation.visible = false;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         _tempeff5links.length = 0;
         _tempeff5links = _eff5links.concat();
         super.skill5();
         _skillConfigVo5 = skillConfigVo;
         _skill5Awake1 = _skill5Awake2 = false;
         if(_skillConfigVo5.id == 1106150)
         {
            _skill5Awake1 = true;
         }
         else if(_skillConfigVo5.id == 1106250)
         {
            _skill5Awake2 = true;
         }
         createEff5();
      }
      
      private function createEff5() : void
      {
         if(_tempeff5links.length > 0)
         {
            if(_skill5Awake1)
            {
               if(_tempeff5links.length < 3)
               {
                  _skillConfigVo5.subs[_eff5links.length - _tempeff5links.length].hitRangeType = 21;
               }
            }
            else if(_tempeff5links.length < 3)
            {
               _skillConfigVo5.subs[_eff5links.length - _tempeff5links.length].hitRangeType = 0;
            }
            _effect5_1 = addSKillEntity(_tempeff5links[0],_skillConfigVo5.subs[_eff5links.length - _tempeff5links.length],this.position,false,this.userVo.campId);
            _tempeff5links.shift();
            _effect5_1.createMyBuff();
            _effect5_1.setReleaseBuff(true);
         }
         else
         {
            _effect5_1 = null;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect1_1" && param10 == null)
         {
            param10 = Z2e1;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param10 == Z2e1)
         {
            _effect1_1 = _loc14_ as Z2e1;
         }
         return _loc14_;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1 && _skillConfigVo4 && param1.id == _skillConfigVo4.id)
         {
            _tempEffect4Pos = _effect4Pos.concat();
            super.checkZhaoHuan(param1);
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         super.onCreateUVOAtZhaoHuan(param1);
         param1.campId = this.userVo.campId;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(param2 && _skillConfigVo4 && param2.id == _skillConfigVo4.id)
         {
            param1.y = this.position.y - 400;
            if(_tempEffect4Pos.length == 2)
            {
               param1.x = BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 100;
               param3.scaleX = -1;
            }
            else if(_tempEffect4Pos.length == 1)
            {
               param3.scaleX = 2;
               param1.x = BattleModelManager.getIns().viewPort.x + 100;
            }
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
         if(param2 && _skillConfigVo4 && param2.id == _skillConfigVo4.id)
         {
            _tempEffect4Pos.shift();
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:RoleConfigVO = null;
         if(param1 is E3373)
         {
            _sons.push(param1);
            _loc2_ = param1.userVo.configVo;
            param1.userVo.hp = _skillConfigVo4.skillCountAdd[_skillConfigVo4.getRealLevel - 1];
            param1.userVo.hpMax = param1.userVo.hp;
            param1.userVo.atk = param1.userVo.hp;
            param1.userVo.protectedData.build(param1.userVo.cloneToObject());
            param1.setLayerIndex(9);
            E3373(param1).setEndPos(this._sonTargetPos[_sons.length - 1]);
            E3373(param1).setAwake2(_skill4Awake2);
            param1.userVo.isLuoHan_ChenShi = this.userVo.isLuoHan_ChenShi;
            param1.userVo.oldAtk = param1.userVo.atk;
         }
         super.addSon(param1);
      }
      
      override public function isNotSkill() : Boolean
      {
         if(_effect2_1)
         {
            return false;
         }
         return super.isNotSkill();
      }
      
      override public function getIsBaTi() : Boolean
      {
         if(_buff_ba_tins && _buff_ba_tins.length > 0)
         {
            return true;
         }
         return super.getIsBaTi();
      }
   }
}

