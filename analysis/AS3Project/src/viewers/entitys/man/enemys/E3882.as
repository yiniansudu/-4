package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.skills.SkillRangeBuff;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3882 extends MonsterEntity
   {
      
      private var bones:Array;
      
      private var frame:int;
      
      private var effTime:int;
      
      private var currBuffCd:int;
      
      private var _fire4:int = 0;
      
      private var noCatchMids:Array;
      
      private var _effect1_1:SkillEntity;
      
      private var _effect1_1_SkillRangeBuff:SkillRangeBuff;
      
      private var _effect1_1_time:int;
      
      private var _move:Boolean;
      
      private var eff1MoveSpeedX:int;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var summonNumMax:int;
      
      public function E3882()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.bones = [];
         this.noCatchMids = [];
         if(this.userVo.configVo.param2)
         {
            this.bones = this.userVo.configVo.param2.skill5.showLayer;
            this.frame = this.userVo.configVo.param2.skill5.frame;
            this.effTime = this.userVo.configVo.param2.skill5.effTime;
            this.eff1MoveSpeedX = this.userVo.configVo.param2.skill1.effect1_1Speex || 100;
            this.summonNumMax = this.userVo.configVo.param2.skill2.summonNumMax || 2;
         }
         if(this.eff1MoveSpeedX < 1)
         {
            this.eff1MoveSpeedX = 200;
         }
         showBone(false);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(param1)
         {
            param1.shapes.at(0).filter.collisionMask = 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
            param1.shapes.at(1).filter.collisionMask = 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc5_:SkillRangeBuff = null;
         var _loc4_:int = 0;
         var _loc3_:PlayerEntity = null;
         var _loc2_:int = 0;
         var _loc6_:* = undefined;
         super.advanceTime(param1);
         if(isDie || deleted)
         {
            return;
         }
         if(_fire4 > 0)
         {
            _fire4 -= param1;
            if(_fire4 <= 0)
            {
               showBone(true);
               this.currBuffCd = this.effTime;
            }
         }
         if(this.currBuffCd > 0)
         {
            this.currBuffCd -= param1;
            if(this.currBuffCd <= 0)
            {
               showBone(false);
            }
         }
         if(this._effect1_1 && !_effect1_1_SkillRangeBuff)
         {
            _loc7_ = 0;
            while(_loc7_ < this.skillControls.length)
            {
               _loc5_ = this.skillControls[_loc7_] as SkillRangeBuff;
               if(_loc5_)
               {
                  this._effect1_1_SkillRangeBuff = _loc5_;
                  _loc5_.rigid.body.type = BodyType.KINEMATIC;
                  this._effect1_1_time = 1000;
                  break;
               }
               _loc7_++;
            }
         }
         if(this._effect1_1_time > 0)
         {
            this._effect1_1_time -= param1;
            if(this._effect1_1_time <= 0)
            {
               this._move = true;
            }
         }
         if(this._move)
         {
            if(this._effect1_1.deleted && !this._effect1_1_SkillRangeBuff.rigid)
            {
               this._move = false;
               this._effect1_1_SkillRangeBuff = null;
               this._effect1_1 = null;
            }
            else
            {
               _loc4_ = 1;
               _loc3_ = getPlayer();
               if(!_loc3_)
               {
                  return;
               }
               _loc2_ = _loc3_.position.x - this._effect1_1.position.x;
               if(_loc2_ < 0)
               {
                  _loc4_ = -1;
               }
               if(Math.abs(_loc2_) < eff1MoveSpeedX / 30)
               {
                  _loc4_ = 0;
               }
               if(this._effect1_1.body)
               {
                  this._effect1_1.body.position.x += _loc4_ * (eff1MoveSpeedX / 30);
               }
               if(this._effect1_1_SkillRangeBuff.rigid)
               {
                  _loc6_ = this._effect1_1_SkillRangeBuff.rigid.position;
                  _loc6_.x = _loc6_.x + _loc4_ * (eff1MoveSpeedX / 30);
                  this._effect1_1_SkillRangeBuff.rigid.position = _loc6_;
               }
            }
         }
      }
      
      private function showBone(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         _loc3_ = 0;
         while(_loc3_ < this.bones.length)
         {
            _loc2_ = this._armature.getBone(this.bones[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = param1;
            }
            _loc3_++;
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            toAttack(75);
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 75)
         {
            this._fire4 = this.frame * 33.33;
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
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_1")
         {
            this._effect1_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:Entity = null;
         super.addSon(param1);
         if(param1 && param1.userVo && param1.userVo.charID == 3887)
         {
            if(_sons.length >= this.summonNumMax)
            {
               _loc2_ = _sons.shift();
               PlayerEntity(_loc2_).goToDie();
            }
            _sons.push(param1);
         }
      }
   }
}

