package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.AttackInfoVO;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3628_4;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3628 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _sk4:Skill3628_4;
      
      private var _skillConfigVo3Pos:Array;
      
      private var _speed:Number;
      
      private var _buffaccelerationMax:int = 0;
      
      public function E3628()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this._sk4 && _sk4.deleted)
         {
            this._sk4 = null;
            this.toIdle();
            this._buffaccelerationMax = 0;
         }
         if(this._sk4 && this.currentActionState != 74)
         {
            this._sk4.destory();
            this._sk4 = null;
            this._buffaccelerationMax = 0;
         }
         if(this._sk4 && this.body)
         {
            _sk4;
            this.body.position = this._sk4.body.position.copy();
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addSkill2_1,660);
         GameFrame.juggler.delayCall(addSkill2_1,825);
         GameFrame.juggler.delayCall(addSkill2_1,1122);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         _skillConfigVo3Pos = [];
         var _loc1_:Array = MathUtil.randNum(2,11);
         _skillConfigVo3Pos.push(_loc1_.shift() * 100);
         _skillConfigVo3Pos.push(_loc1_.shift() * 100);
         _skillConfigVo3Pos.push(_loc1_.shift() * 100);
         GameFrame.juggler.delayCall(addSkill3_1,660);
      }
      
      private function addSkill3_1() : void
      {
         this.checkZhaoHuan3();
         this.checkZhaoHuan3();
         this.checkZhaoHuan3();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function checkZhaoHuan3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVo3);
      }
      
      private function addSkill2_1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(currentActionState != 72)
         {
            return;
         }
         var _loc1_:Vector2D = this.getPlayerPos();
         _loc1_.y -= 60;
         var _loc3_:Vector2D = _loc1_.subtract(this.position);
         var _loc2_:Number = _skillConfigVo.shootSpeedX;
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         _loc4_.shootTime = Math.abs(_loc3_.x) / _loc2_ * 1000 / 3;
         if(_loc4_.shootTime < 300)
         {
            _loc4_.shootTime = 300;
         }
         _loc4_.shootSpeedX = Math.abs(Math.cos(_loc3_.angle) * _loc2_);
         _loc4_.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
         addSKillEntity(_loc4_.assetLink[0],_loc4_,this.position.clone(),true,this.userVo.campId);
      }
      
      private function getPlayerPos() : Vector2D
      {
         var _loc1_:PlayerEntity = null;
         if(_loc1_)
         {
         }
         if(!_loc1_)
         {
            _loc1_ = this.getHatredEntity();
         }
         if(_loc1_)
         {
            return _loc1_.position.clone();
         }
         return this.position.add(Vector2D.weak(this.direction * 200,this.position.y));
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect4_1")
         {
            param10 = Skill3628_4;
            param7 = param8 = 60;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect4_1")
         {
            this._sk4 = _loc14_ as Skill3628_4;
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 1024;
            this._sk4.init_walkX_accelerationMax(this._buffaccelerationMax);
         }
         return _loc14_;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(param2 == _skillConfigVo3)
         {
            param1.x = _skillConfigVo3Pos.shift();
            param1.y = 0;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      public function EatBan() : void
      {
         trace("EatBan");
         BuffModelManager.getIns().createBuff([8013101],[],1,this.userVo);
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.type == 21)
         {
            _speed = 1 + param1.config.attributeV1;
            this._buffaccelerationMax = 60;
            if(this._sk4)
            {
               this._sk4.update_walkX_accelerationMax(_buffaccelerationMax);
            }
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 21)
         {
            _speed = 1;
         }
      }
      
      override protected function onSetAttackInfo(param1:AttackInfoVO) : void
      {
         super.onSetAttackInfo(param1);
         if(param1 && param1.attSkill)
         {
            if(param1.attSkill.id == 4001000 || param1.attSkill.id == 4001700)
            {
               if(this._buffaccelerationMax > 0)
               {
                  GameFrame.juggler.delayCall(delBuffaccelerationMax,param1.attSkill.shootTime);
               }
               this._buffaccelerationMax = 60;
               if(this._sk4)
               {
                  this._sk4.update_walkX_accelerationMax(_buffaccelerationMax);
               }
            }
         }
      }
      
      private function delBuffaccelerationMax() : void
      {
         if(this._buffaccelerationMax > 0)
         {
            this._buffaccelerationMax = 0;
         }
      }
   }
}

