package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3389 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect1_1:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect1_2:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect3_3:SkillEntity;
      
      private var _effect3_2:SkillEntity;
      
      private var _skillConfigVo3_1:SkillConfigVO;
      
      public function E3389()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,8000);
      }
      
      override public function goToDie() : void
      {
         super.goToDie();
         this.display.visible = false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:SkillConfigVO = null;
         if(_effect2_1)
         {
            this.bodyPosition.x = _effect2_1.position.x;
            this.bodyPosition.y = _effect2_1.position.y - 50;
            updateDisplay();
            if(_effect2_1.hited)
            {
               _loc3_ = _skillConfigVo2.clone();
               _loc3_.shootTime = -1;
               _effect2_2 = addSKillEntity("effect2_2",_loc3_,this.position,false,this.userVo.campId);
               _effect2_1 = null;
            }
            if(_effect2_1 && _effect2_1.deleted)
            {
               _effect2_1 = null;
               toIdle();
            }
         }
         if(_effect2_2 && _effect2_2.deleted)
         {
            _effect2_2 = null;
            toIdle();
         }
         if(_effect1_1)
         {
            if(_effect1_1.deleted)
            {
               _effect1_1 = null;
               _loc2_ = _skillConfigVo1.clone();
               _loc2_.shootTime = -1;
               _effect1_2 = addSKillEntity("effect1_2",_loc2_,this.position,false,this.userVo.campId);
            }
            else
            {
               this.bodyPosition.x = _effect1_1.position.x;
               this.bodyPosition.y = _effect1_1.position.y - 50;
               updateDisplay();
            }
         }
         else if(_effect1_2)
         {
            if(_effect1_2.deleted)
            {
               _effect1_2 = null;
            }
         }
         if(_actionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 18)
            {
               addeff3_3();
            }
            if(_effect3_3 && _effect3_3.deleted == false)
            {
               if(bodyPosition)
               {
                  this.bodyPosition.x = _effect3_3.position.x;
                  this.bodyPosition.y = _effect3_3.position.y - 50;
                  updateDisplay();
               }
            }
            if(_effect3_3 && _effect3_3.deleted)
            {
               _effect3_3 = null;
               addeff3_2();
            }
            if(_effect3_2 && _effect3_2.deleted)
            {
               _effect3_2 = null;
               toIdle();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeff3_2() : void
      {
         _effect3_2 = addSKillEntity("effect3_2",_skillConfigVo3_1,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addeff3_3() : void
      {
         if(_effect3_3 || _effect3_2)
         {
            return;
         }
         addSKillEntity("effect3_3",_skillConfigVo3,this.position.clone(),true,this.userVo.campId);
         addeff3_1();
      }
      
      private function addeff3_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_effect3_3)
         {
            if(!_skillConfigVo3_1)
            {
               _skillConfigVo3_1 = _skillConfigVo3.clone();
               _skillConfigVo3_1.shootSpeedX = 0;
               _skillConfigVo3_1.shootTime = -1;
            }
            addSKillEntity("effect3_1",_skillConfigVo3_1,this.position.clone(),false,this.userVo.campId);
            GameFrame.juggler.delayCall(addeff3_1,166.66666666666666);
         }
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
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
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect2_1")
         {
            param3 = param3.clone();
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
            _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
         }
         else if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = 128;
         }
         else if(param1 == "effect3_3")
         {
            _effect3_3 = _loc14_;
            _effect3_3.body.shapes.at(0).filter.collisionGroup = 128;
         }
         return _loc14_;
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         if(param1)
         {
            this.userVo.level = param1.userVo.level;
            this.userVo.hp = param1.userVo.hpMax;
            this.userVo.hpMax = param1.userVo.hpMax;
            this.userVo.atk = param1.userVo.atk;
            this.userVo.walkSpeed = param1.userVo.walkSpeed;
            this.userVo.magRes = param1.userVo.magRes;
            this.userVo.critical = param1.userVo.critical;
            this.userVo.dodge = param1.userVo.dodge;
            this.userVo.guardian = param1.userVo.guardian;
            this.userVo.lucky = param1.userVo.lucky;
            this.userVo.reduceMagDef = param1.userVo.reduceMagDef;
            this.userVo.toughness = param1.userVo.toughness;
            this.userVo.hit = param1.userVo.hit;
            this.userVo.protectedData.build(this.userVo.cloneToObject());
         }
      }
   }
}

