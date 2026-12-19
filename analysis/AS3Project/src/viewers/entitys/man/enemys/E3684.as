package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3684_1;
   
   public class E3684 extends MonsterEntity
   {
      
      private var effect1_1:SkillEntity;
      
      private var effect1_1Scale:Number;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var devLocal__skillConfigVo5:SkillConfigVO;
      
      private var child3686:Entity;
      
      private var attack2StayTime:Number;
      
      private var child3678s:Array = [];
      
      private var attack1Frame:int;
      
      private var paopaos:Array = [];
      
      private var paopaotime:Number;
      
      public function E3684()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc14_:SkillConfigVO = null;
         var _loc5_:Vector2D = null;
         var _loc8_:Vector2D = null;
         var _loc12_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc10_:Skill3684_1 = null;
         var _loc2_:Number = NaN;
         var _loc4_:int = 0;
         var _loc11_:Number = NaN;
         var _loc6_:int = 0;
         var _loc13_:Array = null;
         var _loc9_:RoleEntity = null;
         var _loc7_:Vector2D = null;
         super.advanceTime(param1);
         if(effect1_1 && effect1_1Scale != 1)
         {
            effect1_1Scale += 0.05;
            effect1_1.display.scaleX = effect1_1Scale;
            effect1_1.display.scaleY = effect1_1Scale;
            if(effect1_1Scale >= 1)
            {
               effect1_1Scale = 1;
               effect1_1.destory();
               _loc14_ = this._skillConfigVo1.clone();
               _loc5_ = this.position.clone();
               _loc8_ = this.devLocal_getTargetPos();
               _loc12_ = _loc8_.subtract(new Vector2D(_loc5_.x + _loc14_.x * this.direction,_loc5_.y + _loc14_.y));
               _loc3_ = _loc14_.shootSpeedX;
               _loc14_.shootSpeedX = Math.abs(Math.cos(_loc12_.angle) * _loc3_);
               _loc14_.shootSpeedY = Math.sin(_loc12_.angle) * _loc3_;
               _loc10_ = this.addSKillEntity("effect1_1",_loc14_,this.position,true,this.userVo.campId,1,2,2,-1,Skill3684_1) as Skill3684_1;
               _loc10_.parentCb = this.onPaoPaoHit;
            }
         }
         if(this.child3686)
         {
            attack2StayTime -= param1;
            if(this.child3686.isDie || this.child3686.deleted)
            {
               this.child3686 = null;
               if(_AI && _AI.isPause)
               {
                  _AI.start();
               }
               isReadyCanAI = true;
               this.toIdle();
               BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,8016101);
               BuffModelManager.getIns().createBuff([8015901],null,1,this.userVo);
            }
            else
            {
               _loc2_ = 1 - this.child3686.userVo.hp / this.child3686.userVo.hpMax;
               _loc4_ = 0;
               _loc11_ = 0.25;
               while(_loc2_ >= _loc11_)
               {
                  _loc11_ += 0.25;
                  _loc4_++;
                  this.child3686.armature.getBone("g" + _loc4_).visible = false;
               }
            }
            if(this.attack2StayTime <= 0)
            {
               if(this.child3686)
               {
                  BuffModelManager.getIns().createBuff([8016001],null,1,this.userVo);
                  RoleEntity(this.child3686).isKillByDeadEntity = true;
                  this.child3686.userVo.updateHP(-this.child3686.userVo.hpMax * 100,false);
                  RoleEntity(this.child3686).setToDie();
               }
            }
         }
         if(this.currentActionState == 41)
         {
            if(isNaN(this.attack1Frame) == false)
            {
               this.attack1Frame++;
               if(this.attack1Frame >= 8)
               {
                  this.attack1Frame = NaN;
                  if(this.body)
                  {
                     this.body.position.setxy(581,592);
                  }
               }
            }
         }
         if(isNaN(paopaotime) == false)
         {
            paopaotime -= param1;
         }
         _loc6_ = 0;
         while(_loc6_ < this.paopaos.length)
         {
            _loc13_ = this.paopaos[_loc6_];
            _loc9_ = _loc13_[0];
            _loc7_ = _loc13_[1];
            this.calv(_loc9_,_loc7_);
            if(paopaotime <= 0)
            {
               _loc9_.setYun(false);
            }
            _loc6_++;
         }
         if(paopaotime <= 0)
         {
            paopaotime = NaN;
            this.paopaos.length = 0;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(this.currentActionState == 41)
         {
            this.attack1Frame = 0;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 41)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            this.toAttack(42);
            if(_nowAnimation)
            {
               _nowAnimation.loop = true;
            }
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = this.skillConfigVo;
         }
         var _loc1_:SkillConfigVO = this.skillConfigVo.clone();
         _loc1_.shootSpeedX = 0;
         _loc1_.shootSpeedY = 0;
         _loc1_.shootThrough = 1;
         effect1_1 = this.addSKillEntity("effect1_1",_loc1_,this.position,true,0);
         effect1_1.display.scaleX = effect1_1.display.scaleY = 0.5;
         effect1_1Scale = 0.5;
      }
      
      override protected function skill2() : void
      {
         var _loc2_:int = 0;
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = this.skillConfigVo;
         }
         var _loc3_:Number = this.screenRange.x;
         var _loc1_:Array = [[10,_loc3_ + 220,400,20],[14,_loc3_ + 980,160,24],[18,_loc3_ + 980,640,28]];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addSkill2,_loc1_[_loc2_][0] * 33,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addSkill2(param1:Array) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillConfigVO = this._skillConfigVo2.clone();
         _loc2_.summonMonster = -1;
         addSKillEntity("effect2_1",_loc2_,new Vector2D(param1[1],param1[2]),false,this.userVo.campId);
         GameFrame.juggler.delayCall(addSkill2Summon,(param1[3] - param1[0]) * 33,param1);
      }
      
      private function addSkill2Summon(param1:*) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillConfigVO = this._skillConfigVo2.clone();
         _loc2_.summonMonster = 3685;
         this.createSonMonster(_loc2_,new Vector2D(param1[1],param1[2]));
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = this.skillConfigVo;
         }
         GameFrame.juggler.delayCall(addSkill4,990,0);
         GameFrame.juggler.delayCall(addSkill4,1320,22.5);
      }
      
      private function addSkill4(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc2_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Number = param1 / 180 * 3.141592653589793;
         var _loc4_:Number = 0.7853981633974483;
         var _loc7_:Vector2D = this.position.clone();
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            _loc5_ = _skillConfigVo4.clone();
            _loc5_.x = -21 * this.direction;
            _loc5_.y = -212;
            _loc5_.shootSpeedX = Math.cos(_loc3_) * _skillConfigVo4.shootSpeedX;
            _loc5_.shootSpeedY = Math.sin(_loc3_) * _skillConfigVo4.shootSpeedX;
            _loc2_ = addSKillEntity("effect4_1",_loc5_,_loc7_,false,this.userVo.campId,1,2,2,-1,null,1);
            _loc3_ += _loc4_;
            _loc6_++;
         }
      }
      
      override protected function skill5() : void
      {
         var _loc2_:int = 0;
         super.skill5();
         if(!devLocal__skillConfigVo5)
         {
            devLocal__skillConfigVo5 = this.skillConfigVo;
         }
         var _loc1_:Array = [[18,231,0],[24,531,0],[30,831,0],[36,1131,0]];
         GameFrame.juggler.delayCall(addSkill51,_loc1_[0][0] * 33);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addSkill5,_loc1_[_loc2_][0] * 33,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addSkill51() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.devLocal__skillConfigVo5.clone();
         addSKillEntity("effect5_1",_loc1_,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addSkill5(param1:Array) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:SkillConfigVO = this.devLocal__skillConfigVo5.clone();
         _loc3_.x = param1[1];
         _loc3_.y = param1[2];
         var _loc2_:SkillEntity = addSKillEntity("effect5_2",_loc3_,this.position.clone(),false,this.userVo.campId);
         _loc2_.display.scaleX = 1.78;
         _loc2_.display.scaleY = 1.49;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Vector2D = null;
         if(param1 == "effect3_3")
         {
            _loc15_ = devLocal_getTargetPos();
            param3.x = _loc15_.x;
            param3.y = _loc15_.y;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
         if(param2.summonMonster == 3686)
         {
            param1.x = 600;
            param1.y = 536;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:MonsterEntity = null;
         super.addSon(param1);
         if(param1 && param1.userVo.charID == 3686)
         {
            this.child3686 = param1;
            this.attack2StayTime = 10000;
            param1.setLayerIndex(this.layerIndex + 50);
         }
         else if(param1 && param1 is E3678)
         {
            this.child3678s.push(param1);
            if(this.child3678s.length > 3)
            {
               _loc2_ = this.child3678s.shift();
               _loc2_.goToDie();
            }
            param1.setLayerIndex(this.layerIndex + 100);
         }
      }
      
      private function devLocal_getTargetPos() : Vector2D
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
               _loc3_.y -= 10;
            }
         }
         return _loc3_;
      }
      
      private function onPaoPaoHit(param1:ICollide, param2:Vector2D) : void
      {
         var _loc3_:RoleEntity = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         if(param1 is RoleEntity)
         {
            _loc3_ = param1 as RoleEntity;
            _loc3_.setYun(true);
            _loc4_ = false;
            _loc5_ = 0;
            while(_loc5_ < this.paopaos.length)
            {
               if(this.paopaos[_loc5_][0] == param1)
               {
                  _loc4_ = true;
                  break;
               }
               _loc5_++;
            }
            if(!_loc4_)
            {
               this.paopaos.push([_loc3_,param2]);
            }
            this.paopaotime = 2000;
         }
      }
      
      private function calv(param1:RoleEntity, param2:Vector2D) : void
      {
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Vector2D = new Vector2D(param2.x,param2.y + 60).subtract(param1.position);
         if(param1.body)
         {
            _loc6_ = param1.body.position.x;
            _loc5_ = param1.body.position.y;
            _loc3_ = 1;
            if(_loc4_.length < 20)
            {
               _loc3_ = _loc4_.length / 20;
            }
            _loc4_ = _loc4_.normalize();
            _loc6_ += _loc4_.x * 20 * _loc3_;
            _loc5_ += _loc4_.y * 20 * _loc3_;
            param1.body.position.setxy(_loc6_,_loc5_);
         }
      }
      
      override public function destory() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc1_:RoleEntity = null;
         super.destory();
         _loc3_ = 0;
         while(_loc3_ < this.paopaos.length)
         {
            _loc2_ = this.paopaos[_loc3_];
            _loc1_ = _loc2_[0];
            _loc1_.setYun(false);
            _loc3_++;
         }
         this.paopaos.length = 0;
      }
   }
}

