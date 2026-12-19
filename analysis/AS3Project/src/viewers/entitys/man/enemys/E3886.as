package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.skills.SkillMove;
   import models.skills.SkillParam;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.skywars.RigidBody;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.enemys.skills.HandCollide;
   
   public class E3886 extends MonsterEntity
   {
      
      private var rigid:RigidBody;
      
      private var eff3_canBreak:Boolean;
      
      private var _totalDamage:int = 0;
      
      private var skill3_BreakDamage:int;
      
      private var skill3_addbuffs:Array;
      
      private var passive:Object;
      
      private var keys:Array = [];
      
      private var currHpKey:int = -1;
      
      private var skill3_add2Mebuffs:Array;
      
      private var skill2_to_swoon:Boolean;
      
      private var skillConfigVo2:SkillConfigVO;
      
      private var _hasReleaseskill3Buff:Boolean;
      
      public function E3886()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:int = 0;
         super.onCreateAfter();
         this.skill3_BreakDamage = this.userVo.configVo.param2.skill3.breakDamage;
         this.skill3_addbuffs = this.userVo.configVo.param2.skill3.addBuff;
         this.skill3_add2Mebuffs = this.userVo.configVo.param2.skill3.add2Mebuffs;
         this.passive = this.userVo.configVo.param2.passive;
         for(var _loc2_:String in this.passive)
         {
            this.keys.push(_loc2_);
         }
         _loc1_ = 0;
         while(_loc1_ < this.keys.length)
         {
            this.keys[_loc1_] = int(this.keys[_loc1_]);
            _loc1_++;
         }
         this.keys.sort(16);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         super.advanceTime(param1);
         var _loc4_:Number = this.userVo.hp / this.userVo.allhpMax;
         var _loc3_:int = -1;
         if(_loc4_ <= 0.75)
         {
            _loc6_ = 0;
            while(_loc6_ < this.keys.length)
            {
               if(_loc4_ * 100 < this.keys[_loc6_])
               {
                  _loc3_ = int(this.keys[_loc6_]);
                  break;
               }
               _loc6_++;
            }
         }
         if(this.currHpKey != _loc3_)
         {
            if(this.currHpKey != -1)
            {
               _loc2_ = this.passive[this.currHpKey];
               _loc5_ = 0;
               while(_loc5_ < _loc2_.length)
               {
                  BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc2_[_loc5_]);
                  _loc5_++;
               }
            }
            this.currHpKey = _loc3_;
            if(this.currHpKey != -1)
            {
               _loc2_ = this.passive[this.currHpKey];
               BuffModelManager.getIns().createBuff(_loc2_,[],1,this.userVo);
               if(_AI)
               {
                  _AI.destroyByStop();
               }
               clearStiff();
               toIdle();
               isReadyCanAI = false;
               toAttack(44);
            }
         }
         if(rigid)
         {
            resetRigidPos();
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:UserVO = null;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "effect3_break_start")
         {
            eff3_canBreak = true;
            this._totalDamage = 0;
         }
         else if(param1.frameLabel == "effect3_break_end")
         {
            this.eff3_canBreak = false;
         }
         else if(param1.frameLabel == "effect3_add_buff")
         {
            _loc3_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = Entity(_loc3_[_loc4_]).userVo;
               if(_loc2_)
               {
                  BuffModelManager.getIns().createBuff(this.skill3_addbuffs,[],1,_loc2_,this.userVo);
               }
               _loc4_++;
            }
         }
         else if(param1.frameLabel != "skill2_dash1")
         {
            if(param1.frameLabel == "skill2_dash2")
            {
               this.updateDirection(this.direction * -1);
               createRigid();
               new SkillMove(this,new SkillParam({
                  "shootTime":1000,
                  "shootSpeedX":230,
                  "shootSpeedY":0,
                  "toClearShoot":1
               }),skillConfigVo2);
            }
            else if(param1.frameLabel == "skill2_dash3")
            {
               this.updateDirection(this.direction * -1);
               this.skillControls.push(new SkillMove(this,new SkillParam({
                  "shootTime":1500,
                  "shootSpeedX":250,
                  "shootSpeedY":0,
                  "toClearShoot":1
               }),skillConfigVo2));
               this.skill2_to_swoon = true;
               createRigid();
            }
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
         }
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         return super.onHurtCalDamageAfter(param1,param2);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(this.eff3_canBreak)
         {
            this._totalDamage += param1;
            if(this._totalDamage >= this.skill3_BreakDamage)
            {
               if(_AI)
               {
                  _AI.destroyByStop();
               }
               clearStiff();
               toIdle();
            }
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         this.skill2_to_swoon = false;
         if(!skillConfigVo2)
         {
            skillConfigVo2 = skillConfigVo;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _hasReleaseskill3Buff = false;
      }
      
      private function createRigid() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         if(rigid)
         {
            rigid.Destroy();
            rigid = null;
         }
         rigid = new RigidBody("dy",_loc1_);
         rigid.addCircleCollider(50,0,0);
         rigid.gravMass = 0;
         rigid.allowRotation = false;
         rigid.collisionGroup = 128;
         rigid.collisionMask = 0x0400 | 0x2000 | 0x0800 | 0x040000;
         rigid.Awake();
         rigid.active = true;
         resetRigidPos();
         var _loc2_:BodyUserData = rigid.body.userData.data;
         _loc2_.group = "monster";
         _loc2_.entity = new HandCollide(this.c1,this.c2);
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         try
         {
            if(param3.id == getSkillConfigVo(73).id)
            {
               BuffModelManager.getIns().createBuff(this.skill3_add2Mebuffs,[],1,this.userVo);
               _hasReleaseskill3Buff = true;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(isReadyCanAI == false)
         {
            if(_AI && _AI.isPause)
            {
               _AI.start();
            }
            isReadyCanAI = true;
         }
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
         isReadyCanAI = true;
      }
      
      override protected function idle() : void
      {
         super.idle();
         isReadyCanAI = true;
      }
      
      private function resetRigidPos() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         _loc1_.x += this.direction * 60;
         _loc1_.y -= 100;
         rigid.position = _loc1_;
      }
      
      private function c2(param1:BodyUserData) : void
      {
      }
      
      private function c1(param1:BodyUserData) : void
      {
         var _loc2_:int = 0;
         if(rigid)
         {
            rigid.Destroy();
            rigid = null;
         }
         if(this.skill2_to_swoon)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            this.toSkill(721);
            this.skill2_to_swoon = false;
            _loc2_ = 0;
            while(_loc2_ < this.skillControls.length)
            {
               if(this.skillControls[_loc2_] is SkillMove)
               {
                  this.skillControls[_loc2_].flagDel();
               }
               _loc2_++;
            }
         }
      }
      
      override public function getIsBaTi() : Boolean
      {
         if(this._armature && this._armature.animation.movementID == "effect21")
         {
            return true;
         }
         return super.getIsBaTi();
      }
   }
}

