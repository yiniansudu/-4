package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3480 extends MonsterEntity
   {
      
      private var speed:Number;
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _lifeTime:int = 10000;
      
      public function E3480()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         startDie();
      }
      
      private function startDie() : void
      {
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(currentActionState == 72)
         {
            if(_effect2_1)
            {
               if(_effect2_1.deleted)
               {
                  try
                  {
                     if(bodyPosition)
                     {
                        this.bodyPosition.setxy(_effect2_1.position.x,_effect2_1.position.y - 40);
                     }
                  }
                  catch(error:Error)
                  {
                  }
                  _loc2_ = this._skillConfigVo2.clone();
                  _loc2_.shootTime = -1;
                  _loc2_.shootFrame = -1;
                  _loc2_.assetLink = null;
                  _loc2_.x = 0;
                  _loc2_.y = 0;
                  _loc2_.arrow = 0;
                  addSKillEntity("effect2_2",_loc2_,_effect2_1.position,false,this.userVo.campId);
                  _effect2_1 = null;
               }
            }
            else if(_effect2_2)
            {
               if(_effect2_2.deleted)
               {
                  if(bodyPosition)
                  {
                     this.bodyPosition.setxy(_effect2_2.position.x,_effect2_2.position.y - 40);
                  }
                  toIdle();
                  _effect2_2 = null;
               }
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc2_.x = _loc3_.position.x - this.direction * 50;
            _loc2_.y = _loc3_.position.y - 50;
         }
         var _loc1_:Vector2D = _loc2_.subtract(this.position);
         if(isNaN(speed))
         {
            speed = skillConfigVo.shootSpeedX;
         }
         skillConfigVo.shootSpeedX = Math.abs(speed * Math.cos(_loc1_.angle));
         skillConfigVo.shootSpeedY = speed * Math.sin(_loc1_.angle);
         skillConfigVo.shootTime = _loc1_.length / speed * 1000 / 3;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:Vector2D = null;
         var _loc18_:PlayerEntity = null;
         var _loc15_:Number = NaN;
         var _loc16_:Vector2D = null;
         if(param1 == "effect3_1")
         {
            _loc17_ = this.position.clone();
            _loc18_ = this.userVo.getHatredEntity();
            if(_loc18_)
            {
               _loc17_.x = _loc18_.position.x;
               _loc17_.y = _loc18_.position.y;
            }
            param2 = param2.clone();
            param2.arrow = 1;
            _loc15_ = param2.shootSpeedX;
            _loc16_ = _loc17_.subtract(this.position);
            param2.shootSpeedY = _loc15_ * Math.sin(_loc16_.angle);
            param2.shootSpeedX = Math.abs(_loc15_ * Math.cos(_loc16_.angle));
            param2.shootTime = _loc16_.length / _loc15_ * 1000 / 3;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
            _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
            _effect2_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         }
         else if(param1 == "effect2_2")
         {
            _effect2_2 = _loc14_;
         }
         else if(param1 == "effect3_1")
         {
         }
         return _loc14_;
      }
   }
}

