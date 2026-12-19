package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.managers.BuffModelManager;
   import models.skills.SkillJump;
   import models.skills.SkillMove;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.enemys.skills.HandCollide;
   
   public class E3880 extends MonsterEntity
   {
      
      private var bones:Array;
      
      private var buffId:int;
      
      private var buffCd:int;
      
      private var currBuffCd:int;
      
      private var rigid:RigidBody;
      
      private var _attackedMans:Object = {};
      
      private var bvo:BuffVO;
      
      private var skill2_lockPos:Array;
      
      private var reduceBuffCd:int;
      
      private var attackedStiff:Object;
      
      private var _fire4:int;
      
      private var noCatchMids:Array;
      
      public function E3880()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.bones = [];
         this.skill2_lockPos = [];
         this.noCatchMids = [];
         if(this.userVo.configVo.param2)
         {
            this.bones = this.userVo.configVo.param2.boneLayers;
            this.buffId = this.userVo.configVo.param2.buffId;
            this.buffCd = this.userVo.configVo.param2.buffCd;
            this.skill2_lockPos = this.userVo.configVo.param2.skill2.lockPos;
            this.noCatchMids = this.userVo.configVo.param2.skill2.noCatchMids;
            this.reduceBuffCd = this.userVo.configVo.param2.skill5.reduceBuffCd;
            this.attackedStiff = this.userVo.configVo.param2.skill5.attackedStiff;
         }
         if(buffId > 0)
         {
            BuffModelManager.getIns().createBuff([this.buffId],[],1,this.userVo);
            bvo = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.buffId);
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc8_:Vector2D = null;
         var _loc10_:BodyUserData = null;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:PlayerEntity = null;
         var _loc5_:Number = NaN;
         _loc4_ = null;
         _loc4_ = null;
         super.advanceTime(param1);
         if(isDie || deleted)
         {
            return;
         }
         this.checkHuDun(param1);
         if(currentActionState == 74)
         {
            if(this._fire4 > 0)
            {
               this._fire4--;
               if(this._fire4 <= 0)
               {
                  _loc8_ = this.position.clone();
                  if(rigid)
                  {
                     rigid.destroy();
                     rigid = null;
                  }
                  rigid = new RigidBody("dy",_loc8_);
                  rigid.addCircleCollider(50,0,0);
                  rigid.gravMass = 0;
                  rigid.allowRotation = false;
                  rigid.collisionGroup = 128;
                  rigid.collisionMask = 0x0400 | 0x2000 | 0x0800 | 0x040000;
                  rigid.Awake();
                  rigid.active = true;
                  resetRigidPos();
                  _loc10_ = rigid.body.userData.data;
                  _loc10_.group = "monster";
                  _loc10_.entity = new HandCollide(this.c1,this.c2);
               }
            }
            if(rigid)
            {
               resetRigidPos();
            }
         }
         else if(currentActionState == 72)
         {
            _loc2_ = this.getAnimationCurrentFrame();
            if(_loc2_ < 63)
            {
               _loc7_ = 0;
               _loc6_ = 0;
               _loc11_ = 0;
               while(_loc11_ < this.skill2_lockPos.length)
               {
                  _loc3_ = this.skill2_lockPos[_loc11_];
                  if(_loc3_[0] == _loc2_)
                  {
                     _loc7_ = int(_loc3_[1]);
                     _loc6_ = int(_loc3_[2]);
                  }
                  _loc11_++;
               }
               for each(var _loc9_:Object in this._attackedMans)
               {
                  _loc4_ = _loc9_.man;
                  if(_loc4_.body)
                  {
                     _loc5_ = _loc7_ * this.direction + this.position.x;
                     if(_loc5_ < 100)
                     {
                        _loc5_ = 100;
                     }
                     else if(_loc5_ > this.screenRange.x + this.screenRange.width - 100)
                     {
                        _loc5_ = this.screenRange.x + this.screenRange.width - 100;
                     }
                     _loc4_.body.position.setxy(_loc5_,_loc6_ + this.position.y);
                  }
               }
            }
            else
            {
               for each(_loc9_ in this._attackedMans)
               {
                  _loc4_ = _loc9_.man;
                  resetHurtman(_loc4_);
               }
               _attackedMans = {};
            }
         }
         else
         {
            for each(_loc9_ in this._attackedMans)
            {
               _loc4_ = _loc9_.man;
               resetHurtman(_loc4_);
            }
            _attackedMans = {};
         }
      }
      
      private function resetRigidPos() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         _loc1_.x += this.direction * 60;
         _loc1_.y -= 100;
         rigid.position = _loc1_;
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(param1 && param1.manConfigVo && this.noCatchMids && this.noCatchMids.indexOf(param1.manConfigVo.id) > -1)
         {
            return;
         }
         if(!this._attackedMans.hasOwnProperty(param1.entitieId))
         {
            if(currentActionState == 72)
            {
               this._attackedMans[param1.entitieId] = {
                  "man":param1,
                  "addBuffTime":0
               };
               if(param1.AI)
               {
                  param1.AI.destroyByStop();
               }
               param1.clearStiff();
               param1.toIdle();
               param1.isReadyCanAI = false;
               param1.setYun(true);
            }
         }
      }
      
      private function resetHurtmanVel(param1:PlayerEntity) : void
      {
         param1.additionalOtherVelocity.setxy(0,0);
      }
      
      private function resetHurtman(param1:PlayerEntity) : void
      {
         resetHurtmanVel(param1);
         param1.setYun(false);
         param1.setInDu(false);
         param1.isReadyCanAI = true;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _fire4 = 24;
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         if(this.currBuffCd > 0)
         {
            this.currBuffCd -= this.reduceBuffCd;
         }
      }
      
      private function c2(param1:BodyUserData) : void
      {
      }
      
      private function c1(param1:BodyUserData) : void
      {
         if(rigid)
         {
            rigid.Destroy();
            rigid = null;
         }
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         toIdle();
         isReadyCanAI = false;
         toAttack(44);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:PlayerEntity = null;
         if(currentActionState == 42 || currentActionState == 43 || currentActionState == 44)
         {
            isReadyCanAI = true;
         }
         if(currentActionState == 72)
         {
            for each(var _loc2_:Object in this._attackedMans)
            {
               _loc1_ = _loc2_.man;
               resetHurtman(_loc1_);
            }
            _attackedMans = {};
         }
         else if(currentActionState == 74)
         {
            if(rigid)
            {
               rigid.Destroy();
               rigid = null;
            }
         }
         super.onAnimationPlayComplete();
      }
      
      private function checkHuDun(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(!bvo)
         {
         }
         if(bvo && bvo.deleted)
         {
            this.currBuffCd = this.buffCd;
            this.toWear(2);
            bvo = null;
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            _loc2_ = 0;
            while(_loc2_ < this.skillControls.length)
            {
               if(this.skillControls[_loc2_] is SkillMove || this.skillControls[_loc2_] is SkillJump)
               {
                  this.skillControls[_loc2_].flagDel();
               }
               _loc2_++;
            }
            toAttack(42);
         }
         else if(this.currBuffCd > 0)
         {
            this.currBuffCd -= param1;
            if(this.currBuffCd <= 0)
            {
               this.toWear(1);
               BuffModelManager.getIns().createBuff([9901901,this.buffId],[],1,this.userVo);
               bvo = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.buffId);
            }
         }
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(this.currentActionState == 75)
         {
            if(attackMan)
            {
               attackMan.stiff(this.skillConfigVo);
            }
         }
      }
      
      private function toWear(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Bone = null;
         var _loc3_:Vector.<Bone> = this._armature.getBones();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.childArmature && this.bones.indexOf(_loc2_.name) > -1)
            {
               if(_loc2_.childArmature.animation.hasAnimation(param1 + ""))
               {
                  _loc2_.childArmature.animation.gotoAndStop(param1 + "",0);
                  _loc2_.childArmature.advanceTime(0);
               }
            }
            _loc4_++;
         }
      }
      
      override public function destory() : void
      {
         var _loc1_:PlayerEntity = null;
         for each(var _loc2_:Object in this._attackedMans)
         {
            _loc1_ = _loc2_.man;
            resetHurtman(_loc1_);
         }
         _attackedMans = {};
         super.destory();
      }
   }
}

