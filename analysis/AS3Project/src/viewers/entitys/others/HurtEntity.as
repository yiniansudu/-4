package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   
   public class HurtEntity extends BattleItemEntity
   {
      
      private var _hbTs:Vector.<Texture>;
      
      private var speedX:Number = 0;
      
      private var speedY:Number = 0;
      
      private var atkRandPos:Array;
      
      private var _lastAttTime:int = -100000;
      
      public function HurtEntity()
      {
         _useMan = true;
         super();
      }
      
      override protected function getBattleUrl() : String
      {
         return rvo.getSeedURL();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(_body)
         {
            if(properties.properties.hasOwnProperty("triggerID") == false || properties.properties.hasOwnProperty("triggerAttack"))
            {
               attack();
               GameFrame.juggler.add(this);
            }
         }
         if((_deleted || isDie) && _body && _body.space)
         {
            _body.velocity.setxy(0,0);
            _body.space.bodies.remove(_body);
            _body = null;
         }
      }
      
      override public function toWalk() : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         if(_body)
         {
            param1.space.bodies.remove(param1);
            return;
         }
         if(isDie || deleted)
         {
            return;
         }
         super.setPhysicsBody(param1);
         if(_assetDict)
         {
            if(properties.properties.hasOwnProperty("triggerID") == false || properties.properties.hasOwnProperty("triggerAttack"))
            {
               attack();
               GameFrame.juggler.add(this);
            }
         }
      }
      
      override public function draw() : void
      {
         super.draw();
         if(this.userVo && this.userVo.campId != 0)
         {
            this.userVo.atk = properties.properties.atk;
            if(properties.properties.hasOwnProperty("hit"))
            {
               this.userVo.hit = properties.properties.hit;
            }
            this.userVo.type = ManType.SKILL;
            this.userVo.protectedData.build(this.userVo.cloneToObject());
         }
         if(properties.properties.hasOwnProperty("speedX"))
         {
            speedX = properties.properties.speedX;
            speedY = properties.properties.speedY;
            _walkX_accelerationMax = Math.abs(speedX);
            _walkY_accelerationMax = Math.abs(speedY);
            if(speedX == 0)
            {
               speedX = 1;
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(properties.properties.hasOwnProperty("aniLoop"))
         {
            if(properties.properties.aniLoop == "0" || properties.properties.aniLoop == 0)
            {
               if(properties.properties.hasOwnProperty("useAtkCd"))
               {
                  if(properties.properties.useAtkCd == 1)
                  {
                     this.toIdle();
                     GameFrame.juggler.delayCall(attack,skillConfigVo.cd);
                  }
               }
               return;
            }
            if(properties.properties.aniLoop == "2" || properties.properties.aniLoop == 2)
            {
               this.toIdle();
               return;
            }
         }
         _actionState = 0;
         attack();
      }
      
      override public function attack(param1:int = 41) : void
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Vec2 = null;
         if((_deleted || isDie) && _body && _body.space)
         {
            _body.velocity.setxy(0,0);
            _body.space.bodies.remove(_body);
            _body = null;
         }
         if(deleted || isDie)
         {
            return;
         }
         if(properties && properties.properties.hasOwnProperty("screenV") && BattleModelManager.getIns().nowScreen > properties.properties.screenV)
         {
            return;
         }
         param1 = 41;
         super.attack(param1);
         try
         {
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2("eeeeeeeeeeee",error);
         }
         if(this.properties.properties.hasOwnProperty("groupType"))
         {
            if(this.properties.properties.groupType != "ground")
            {
               _material.dynamicFriction = 0;
               _material.staticFriction = 0;
            }
         }
         else
         {
            _material.dynamicFriction = 0;
            _material.staticFriction = 0;
         }
         setVelocity(speedX,speedY);
         if(properties.properties.hasOwnProperty("atkRandPos"))
         {
            if(!this.atkRandPos)
            {
               this.atkRandPos = [];
               _loc4_ = properties.properties.atkRandPos;
               _loc5_ = _loc4_.split("|");
               _loc8_ = 0;
               while(_loc8_ < _loc5_.length)
               {
                  _loc3_ = _loc5_[_loc8_];
                  _loc6_ = _loc3_.split(",");
                  this.atkRandPos.push(_loc6_);
                  _loc8_++;
               }
            }
            _loc7_ = BattleModelManager.getIns().getRandom() * this.atkRandPos.length;
            if(this.body)
            {
               _loc2_ = new Vec2(this.atkRandPos[_loc7_][0],this.atkRandPos[_loc7_][1]);
               SimpleTextLog.getIns().log2("hurtentity,randpos=" + _loc2_);
               this.position = new Vector2D(_loc2_.x,_loc2_.y);
               this.body.position = _loc2_;
            }
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         if(!_skillConfigVo)
         {
            _skillConfigVo = SkillModelManager.getIns().getSkillConfigVOByID(properties.properties.skillId).clone();
         }
         return _skillConfigVo;
      }
      
      override public function trigger(param1:Entity) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(properties.properties.hasOwnProperty("waitCd"))
         {
            if(GameFrame.time - _lastAttTime < skillConfigVo.cd)
            {
               return;
            }
         }
         attack();
         GameFrame.juggler.add(this);
         if(properties.properties.hasOwnProperty("deletedAtTriggerAfter") && properties.properties.deletedAtTriggerAfter == 0)
         {
            delete properties.properties.triggerIDArr;
         }
         if(properties.properties.hasOwnProperty("waitCd"))
         {
            _lastAttTime = GameFrame.time;
         }
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(getMoveType() == 2)
         {
            return true;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override public function getMoveType() : int
      {
         if(properties.properties.hasOwnProperty("moveType"))
         {
            return properties.properties.moveType;
         }
         return 2;
      }
   }
}

