package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3429 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _dieNum:int = 0;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff1_1:Boolean;
      
      private var _eff1_2:Boolean;
      
      private var _eff1_3:Boolean;
      
      private var _eff3:Boolean;
      
      private var _effect1_2:SkillEntity;
      
      public function E3429()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff1_1 = _eff1_2 = _eff1_3 = false;
         _eff3 = false;
         super.toAttack(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(this.userVo.campId == 1)
         {
            GameFrame.juggler.delayCall(goToDie,120000);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.advanceTime(param1);
         if(currentActionState == 71)
         {
            if(_nowAnimation)
            {
               if(nowAnimation.currentFrame >= 34)
               {
                  addeff1();
               }
               if(nowAnimation.currentFrame >= 56)
               {
                  addeff2();
               }
               if(nowAnimation.currentFrame >= 77)
               {
                  addeff3();
               }
            }
            if(_effect1_2 && _effect1_2.deleted)
            {
               this.bodyPosition.x = _effect1_2.position.x;
               _loc2_ = _skillConfigVo1.subs[1].clone();
               _loc2_.shootTime = -1;
               addSKillEntity("effect1_4",_loc2_,_effect1_2.position,false,this.userVo.campId);
               _effect1_2 = null;
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff11,825);
      }
      
      override protected function checkMyBuff() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 73)
         {
            if(_nowAnimation && nowAnimation.currentFrame < 40)
            {
               return;
            }
         }
         super.createMyBuff();
         if(currentActionState == 73)
         {
            _eff3 = true;
         }
      }
      
      private function addeff11() : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Number = NaN;
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:Entity = BattleModelManager.getIns().getManInNearView(this,[]);
         if(_loc1_)
         {
            if(this.body)
            {
               _loc3_ = _loc1_.position.subtract(this.position);
               this.updateDirection(_loc3_.x > 0 ? 1 : -1);
               _loc2_ = _loc1_.position.x - this.direction * 50;
               if(!(this.userVo.campId == 1 && this._parent))
               {
                  if(_loc2_ < 50)
                  {
                     _loc2_ = 50;
                  }
                  else if(_loc2_ >= this.screenRange.x + this.screenRange.width - 50)
                  {
                     _loc2_ = this.screenRange.x + this.screenRange.width - 50;
                  }
               }
               this.bodyPosition.x = _loc2_;
            }
         }
      }
      
      private function addeff1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_eff1_1)
         {
            return;
         }
         _eff1_1 = true;
         addSKillEntity("effect1_3",_skillConfigVo1,this.position,false,this.userVo.campId);
      }
      
      private function addeff2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_eff1_2)
         {
            return;
         }
         _eff1_2 = true;
         addSKillEntity("effect1_1",_skillConfigVo1.subs[0],this.position,false,this.userVo.campId);
      }
      
      private function addeff3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_eff1_3)
         {
            return;
         }
         _eff1_3 = true;
         _effect1_2 = addSKillEntity("effect1_2",_skillConfigVo1.subs[1],this.position,false,this.userVo.campId);
         _effect1_2.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addEff2,330);
      }
      
      private function addEff2() : void
      {
         var _loc5_:int = 0;
         var _loc3_:RoleEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         var _loc2_:Vector.<ICollide> = BattleModelManager.getIns().getCamp3();
         if(this.userVo.campId == 2)
         {
            _loc1_ = BattleModelManager.getIns().getCamp1();
         }
         var _loc4_:Vector.<ICollide> = new Vector.<ICollide>();
         _loc4_ = _loc4_.concat(_loc1_);
         _loc4_ = _loc4_.concat(_loc2_);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_] as RoleEntity;
            if(_loc3_ && _loc3_.userVo && _loc3_.isDie == false)
            {
               if(this.direction == 1)
               {
                  if(_loc3_.position.x > this.position.x && _loc3_.direction == -1 || _loc3_.position.x < this.position.x && _loc3_.direction == 1)
                  {
                     BuffModelManager.getIns().createOtherBuf(this.userVo,_loc3_.userVo,this._skillConfigVo2);
                  }
               }
               else if(this.direction == -1)
               {
                  if(_loc3_.position.x < this.position.x && _loc3_.direction == 1 || _loc3_.position.x > this.position.x && _loc3_.direction == -1)
                  {
                     BuffModelManager.getIns().createOtherBuf(this.userVo,_loc3_.userVo,this._skillConfigVo2);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(currentActionState == 74 && _attackUserVo.entitieId != this.userVo.entitieId)
         {
            if(this._attackPosition.x > this.position.x && this._direction == -1)
            {
               return true;
            }
            if(this._attackPosition.x < this.position.x && this._direction == 1)
            {
               return true;
            }
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         GameFrame.juggler.delayCall(checkMyBuff,1584);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function setToDie() : void
      {
         var _loc1_:Boolean = false;
         if(this.dieSkillConfigVo)
         {
            _dieNum = _dieNum + 1;
            _loc1_ = false;
            if(_dieNum != 1)
            {
               if(_dieNum == 2)
               {
                  _loc1_ = BattleModelManager.getIns().getRandom() <= 0.5;
               }
               else if(_dieNum == 3)
               {
                  _loc1_ = BattleModelManager.getIns().getRandom() <= 0.25;
               }
               else
               {
                  _loc1_ = true;
               }
            }
            if(_loc1_)
            {
               super.setToDie();
            }
            else
            {
               this.userVo.isCanNotSubtractHp = false;
               this.userVo.canAddHp = true;
               this.userVo.isDie = false;
               this.userVo.setHP(this.userVo.hpMax * 1);
               clearStiff();
               isReadyCanAI = false;
               _actionState = 0;
               _isAttack = false;
               manConfigVo.skills["effect5"] = dieSkillConfigVo;
               toAttack(75);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
               if(this.userVo.propertyVo)
               {
                  this.userVo.propertyVo.resetBuff();
               }
            }
         }
         else
         {
            super.setToDie();
         }
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 75)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 75)
         {
            isReadyCanAI = true;
         }
         super.onAnimationPlayComplete();
      }
   }
}

