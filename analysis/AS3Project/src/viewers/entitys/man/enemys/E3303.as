package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BehaviorManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3303 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _eff3:Boolean;
      
      private var _totalDamage:int = 0;
      
      private var effect4_2:SkillEntity;
      
      private var _son:MonsterEntity;
      
      private var _speed4:int = -1000;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _allDie:Boolean;
      
      private var effect4:Boolean;
      
      private var _skillConfigVo4Time:int;
      
      public function E3303()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff3 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_son)
         {
            _skillConfigVo4Time -= param1;
            if(_allDie == false && _skillConfigVo4Time <= 0)
            {
               _allDie = true;
               setToDie();
            }
            return;
         }
         super.advanceTime(param1);
         if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame > 10)
            {
               addeff3();
            }
         }
         else if(currentActionState == 74)
         {
            clearShoot();
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
      }
      
      private function addeff3() : void
      {
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         var _loc3_:Array = [-45,0,45,135,180,225];
         var _loc6_:Vector2D = this.position.clone();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _skillConfigVo3.clone();
            _loc2_ = _loc4_.shootSpeedX;
            _loc1_ = _loc3_[_loc5_] / 180 * 3.141592653589793;
            _loc4_.shootSpeedX = Math.cos(_loc1_) * _loc2_;
            _loc4_.shootSpeedY = Math.sin(_loc1_) * _loc2_;
            addSKillEntity("effect3_1",_loc4_,_loc6_,true,this.userVo.campId);
            _loc5_++;
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2);
         _totalDamage += param2;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         _skillConfigVo4Time = 3000 + _totalDamage * 0.5;
      }
      
      private function shoot4() : void
      {
         if(_son)
         {
            return;
         }
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Vector2D = this.position.clone();
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
         }
         var _loc3_:Vector2D = _loc1_.subtract(new Vector2D(this.position.x + _skillConfigVo.x * this.direction,this.position.y + _skillConfigVo.y));
         var _loc2_:Number = _speed4;
         _skillConfigVo4.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
         _skillConfigVo4.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
         checkZhaoHuan(_skillConfigVo4);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(!effect4)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _son = param1 as MonsterEntity;
      }
      
      override public function setToDie() : void
      {
         isUnbeatable = true;
         if(_allDie == false)
         {
            if(!effect4)
            {
               BehaviorManager.getIns().removeAIByEntity(this.userVo.entitieId);
               this._isAttack = false;
               this._actionState = 0;
               this.setVelocity(0,0);
               toAttack(74);
               effect4 = true;
            }
            return;
         }
         if(_son)
         {
            _son.goToDie();
         }
         super.setToDie();
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 74)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(deleted || !GameFrame.juggler)
         {
            return;
         }
         var _loc2_:int = currentActionState;
         if(_skillConfigVo4 && _loc2_ != 100)
         {
            _actionState = 74;
            return;
         }
         super.updateAnimation(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 74)
         {
            this._actionState = 0;
            shoot4();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect4_2")
         {
            param7 = 2;
            param8 = 2;
            param3.y -= 30;
            param10 = Skill3277_4;
            if(param3.x + param2.x * this.direction < 100)
            {
               param3.x = 100 - param2.x * this.direction;
            }
            else if(param3.x + param2.x * this.direction > this.screenRange.x + this.screenRange.width - 100)
            {
               param3.x = this.screenRange.x + this.screenRange.width - 100 - param2.x * this.direction;
            }
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect4_2")
         {
            effect4_2 = _loc14_;
            _loc15_ = Physics.Ins.createCircle2(new Rectangle(_loc14_.position.x,_loc14_.position.y,220,220),new Vec2());
            _loc17_ = new BodyUserData();
            _loc17_.entity = null;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX,param2.shootSpeedY);
            _loc16_ = new Material(1,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            _loc15_.shapes.at(0).filter.fluidGroup = 0;
            _loc15_.shapes.at(0).filter.fluidMask = 0;
            _loc15_.gravMass = 0;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
   }
}

