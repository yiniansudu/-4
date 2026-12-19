package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3697 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect2_0:SkillEntity;
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_3:SkillEntity;
      
      private var skillConfigVo4:SkillConfigVO;
      
      private var _effect4BackGravyTime:int = 0;
      
      private var _backTime:int;
      
      public function E3697()
      {
         super();
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         super.setAssets(param1);
         if(this._armature)
         {
            this._armature.addEventListener("animationFrameEvent",this.onFrame);
         }
      }
      
      protected function onFrame(param1:FrameEvent) : void
      {
         if(param1.frameLabel == "back2")
         {
            maxVelocity.setxy(300,100);
            updateBodyVelocity(new Vec2(this.direction * -300,-40));
            this._backTime = 165;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(skillConfigVo.id == 2176500)
         {
            skillConfigVo.shootTime = 231;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!this._skillConfigVo1)
         {
            this._skillConfigVo1 = skillConfigVo;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo1.clone();
         _loc1_.shootSpeedX = 0;
         GameFrame.juggler.delayCall(addeff1_1,495,_loc1_);
         GameFrame.juggler.delayCall(addeff1_2,891,_loc1_);
         GameFrame.juggler.delayCall(addeff1_3,1320,_loc1_);
      }
      
      private function addeff1_3(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || currentActionState != 71)
         {
            return;
         }
         this.addSKillEntity("effect1_3",param1,this.position,false,this.userVo.campId);
      }
      
      private function addeff1_2(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || currentActionState != 71)
         {
            return;
         }
         this.addSKillEntity("effect1_2",param1,this.position,false,this.userVo.campId);
      }
      
      private function addeff1_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || currentActionState != 71)
         {
            return;
         }
         this.addSKillEntity("effect1_1",param1,this.position,false,this.userVo.campId);
      }
      
      override protected function shootEnd() : void
      {
         if(currentActionState == 71 || currentActionState == 72)
         {
            clearShoot();
            return;
         }
         super.shootEnd();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect2_0 && _effect2_0.deleted == false)
         {
            this.bodyPosition.x = _effect2_0.position.x;
            updateDisplay();
         }
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 25)
            {
               addeffect2_1();
            }
            if(_nowAnimation.currentFrame >= 40)
            {
               addeffect2_2();
            }
            if(_nowAnimation.currentFrame >= 53)
            {
               addeffect2_3();
            }
         }
         if(this._effect4BackGravyTime > 0)
         {
            this._effect4BackGravyTime -= param1;
            if(this._effect4BackGravyTime <= 0)
            {
               try
               {
                  if(this._body && this._body.gravMass != _gravity && _gravity != 0)
                  {
                     this._body.gravMass = _gravity;
                     maxVelocity.setxy(0,400);
                     this.updateBodyVelocity(new Vec2(0,400));
                  }
               }
               catch(error:Error)
               {
               }
            }
         }
         if(this._backTime > 0)
         {
            this._backTime -= param1;
            if(this._backTime <= 0)
            {
               maxVelocity.setxy(0,0);
               this.updateBodyVelocity(new Vec2(0,0));
            }
         }
      }
      
      private function addeffect2_1() : void
      {
         if(_effect2_1 || isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo2.subs[0];
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.shootSpeedX = 0;
         _effect2_1 = addSKillEntity("effect2_1",_loc1_,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addeffect2_2() : void
      {
         if(_effect2_2 || isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo2.subs[0];
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addeffect2_3() : void
      {
         if(_effect2_3 || isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo.subs[0];
         _effect2_3 = addSKillEntity("effect2_3",_loc1_,this.position.clone(),false,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2 && skillConfigVo)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _effect2_1 = null;
         _effect2_2 = null;
         _effect2_3 = null;
         if(_effect2_0)
         {
            _effect2_0.destory();
         }
         _effect2_0 = null;
         GameFrame.juggler.delayCall(this.addeff2_0,_skillConfigVo2.shootFrame * 33);
      }
      
      private function addeff2_0() : void
      {
         var _loc4_:SkillConfigVO = _skillConfigVo2;
         var _loc1_:Vector2D = this.position.clone();
         if(!_loc4_ || isDie || deleted)
         {
            return;
         }
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc3_)
         {
            _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         }
         if(!_loc3_)
         {
            return;
         }
         _loc1_ = _loc3_.position.clone();
         var _loc5_:Vector2D = this.position.clone();
         if(_loc5_.x < 100)
         {
            _loc5_.x = 100;
         }
         else if(_loc5_.x > this.screenRange.x + this.screenRange.width)
         {
            _loc5_.x = this.screenRange.x + this.screenRange.width - 100;
         }
         _loc1_.x += this.direction * -100;
         var _loc2_:Vector2D = _loc1_.subtract(_loc5_);
         _loc4_.shootSpeedX = Math.abs(_loc2_.x) / (_loc4_.shootTime / 1000) / 3;
         _effect2_0 = addSKillEntity("effect2_0",_loc4_,this.position.clone(),true,this.userVo.campId);
         _effect2_0.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!skillConfigVo4)
         {
            skillConfigVo4 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(this.addeff4_1,132);
         GameFrame.juggler.delayCall(this.trans,825);
         GameFrame.juggler.delayCall(this.addeff4_1,1000);
         GameFrame.juggler.delayCall(this.addeff4_2,1320);
         this._effect4BackGravyTime = 1155;
      }
      
      private function trans() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
            if(this.body)
            {
               _loc3_.y = this.position.y - 260;
               this.body.position = new Vec2(_loc3_.x,_loc3_.y);
               _body.gravMass = 0;
               _body.velocity.setxy(0,0);
            }
         }
      }
      
      private function addeff4_2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.addSKillEntity("effect4_2",this.skillConfigVo4,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addeff4_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.addSKillEntity("effect4_1",this.skillConfigVo4,this.position.clone(),false,this.userVo.campId);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
   }
}

