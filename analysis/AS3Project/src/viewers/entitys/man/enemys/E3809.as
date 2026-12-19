package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3809 extends MonsterEntity
   {
      
      private var targetPos:Vector2D;
      
      private var moveSpeed:Vector2D;
      
      private var targetFixedPos5:Array;
      
      private var targetFixedPos2:Array;
      
      private var moveTime:Number;
      
      private var addSkill5Buffs:Array;
      
      private var removeSkill5BuffIds:Array;
      
      private var roleDmgRatio:Number;
      
      private var horseRatio:Number;
      
      private var checkBuffId:int;
      
      private var beginCheckBuff:Boolean;
      
      private var addSkill2Buffs:Array;
      
      private var moveEndName:String;
      
      private var speed2:Number;
      
      private var speed5:Number;
      
      private var targetFixedPos4:Array;
      
      private var moveInd:int;
      
      private var effect4MoveTimes:Array;
      
      private var birthAddBuffId:int;
      
      public function E3809()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.roleDmgRatio = 1;
         this.horseRatio = 1;
         this.targetFixedPos5 = [[100,500],[800,500]];
         this.targetFixedPos2 = [[100,500],[800,500]];
         this.moveSpeed;
         this.addSkill2Buffs = [];
         this.targetFixedPos4 = [];
         this.effect4MoveTimes = [2000];
         if(this.userVo.configVo.param2)
         {
            this.addSkill5Buffs = this.userVo.configVo.param2.skill5.addBuffIds;
            this.removeSkill5BuffIds = this.userVo.configVo.param2.skill5.removeBuffIds;
            this.targetFixedPos5 = this.userVo.configVo.param2.skill5.targetFixedPos;
            this.checkBuffId = this.userVo.configVo.param2.skill5.checkBuffId;
            this.speed5 = this.userVo.configVo.param2.skill5.moveSpeed;
            this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
            this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
            this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            this.addSkill2Buffs = this.userVo.configVo.param2.skill2.addBuffIds;
            this.targetFixedPos2 = this.userVo.configVo.param2.skill2.targetFixedPos;
            this.speed2 = this.userVo.configVo.param2.skill2.moveSpeed;
            this.targetFixedPos4 = this.userVo.configVo.param2.skill4.targetFixedPos;
            this.effect4MoveTimes = this.userVo.configVo.param2.skill4.moveTimes;
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
         this.userVo.buff_reduce_hpPer = 1;
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.roleDmgRatio;
         }
         else if(_attackUserVo && _attackUserVo.type == ManType.HORSE)
         {
            _loc4_ *= this.horseRatio;
         }
         return _loc4_;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         super.advanceTime(param1);
         if(this.moveTime > 0 && this.body)
         {
            _loc2_ = this.body.velocity;
            _loc2_.x = this.moveSpeed.x;
            _loc2_.y = this.moveSpeed.y;
            this.body.velocity = _loc2_;
            this.moveTime -= param1;
            if(this.currentActionState == 74)
            {
               if(this.moveTime <= 0)
               {
                  this.body.velocity.setxy(0,0);
                  this.body.position.setxy(this.targetPos.x,this.targetPos.y);
               }
            }
            else if(this.moveTime <= 0)
            {
               this.body.velocity.setxy(0,0);
               this.body.position.setxy(this.targetPos.x,this.targetPos.y);
               this.armature.animation.gotoAndPlay(moveEndName);
               if(targetPos.x < 940 / 2)
               {
                  this.updateDirection(-1);
               }
               else
               {
                  this.updateDirection(1);
               }
            }
         }
         this.checkBuff();
      }
      
      private function checkBuff() : void
      {
         var _loc2_:BuffVO = null;
         var _loc3_:int = 0;
         var _loc1_:BuffVO = null;
         if(this.beginCheckBuff)
         {
            _loc2_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.checkBuffId);
            if(!_loc2_)
            {
               this.beginCheckBuff = false;
               this.armature.animation.gotoAndPlay("effect5_3");
               _loc3_ = 0;
               while(_loc3_ < this.removeSkill5BuffIds.length)
               {
                  _loc1_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeSkill5BuffIds[_loc3_]);
                  if(_loc1_)
                  {
                     BuffModelManager.getIns().del(_loc1_);
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         if(this.armature && (this.armature.animation.movementID == "effect5_2" || this.armature.animation.movementID == "effect2_1"))
         {
            param1 = 1;
         }
         return super.getHBTextureByActionState(param1);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         this.moveInd = 0;
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         isReadyCanAI = false;
         if(_nowAnimation)
         {
            _nowAnimation.loop = true;
         }
         var _loc3_:Number = BattleModelManager.getIns().getRandom();
         if(_loc3_ >= 0.5)
         {
            this.targetPos = new Vector2D(this.targetFixedPos5[1][0],this.targetFixedPos5[1][1]);
         }
         else
         {
            this.targetPos = new Vector2D(this.targetFixedPos5[0][0],this.targetFixedPos5[0][1]);
         }
         var _loc2_:Vector2D = this.targetPos.clone();
         var _loc1_:Vector2D = _loc2_.subtract(this.position);
         if(_loc1_.x < 0)
         {
            this.updateDirection(-1);
         }
         else
         {
            this.updateDirection(1);
         }
         this.moveTime = _loc1_.length / this.speed5 * 1000;
         _loc1_.normalize();
         this.moveSpeed = new Vector2D(_loc1_.x * this.speed5 / 3,_loc1_.y * this.speed5 / 3);
         this.moveEndName = "effect5_1";
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         isReadyCanAI = false;
         if(_nowAnimation)
         {
            _nowAnimation.loop = true;
         }
         var _loc3_:Number = BattleModelManager.getIns().getRandom();
         if(_loc3_ >= 0.5)
         {
            this.targetPos = new Vector2D(this.targetFixedPos2[1][0],this.targetFixedPos2[1][1]);
         }
         else
         {
            this.targetPos = new Vector2D(this.targetFixedPos2[0][0],this.targetFixedPos2[0][1]);
         }
         var _loc2_:Vector2D = this.targetPos.clone();
         var _loc1_:Vector2D = _loc2_.subtract(this.position);
         if(_loc1_.x < 0)
         {
            this.updateDirection(-1);
         }
         else
         {
            this.updateDirection(1);
         }
         this.moveTime = _loc1_.length / this.speed2 * 1000;
         _loc1_.normalize();
         this.moveSpeed = new Vector2D(_loc1_.x * this.speed2 / 3,_loc1_.y * this.speed2 / 3);
         this.moveEndName = "effect2_1";
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         if(param1.frameLabel == "addbuff5")
         {
            BuffModelManager.getIns().createBuff(this.addSkill5Buffs,[],1,this.userVo);
            this.beginCheckBuff = true;
         }
         else if(param1.frameLabel == "endEffect5_3" || param1.frameLabel == "endEffect2_1")
         {
            this.isReadyCanAI = true;
            this.toIdle();
            if(this.body)
            {
               this.body.velocity = Vec2.weak(0,0);
            }
         }
         else if(param1.frameLabel == "addbuff2")
         {
            BuffModelManager.getIns().createBuff(this.addSkill2Buffs,[],1,this.userVo);
         }
         else if(param1.frameLabel == "effect4Move")
         {
            effect4Move();
         }
      }
      
      private function effect4Move() : void
      {
         this.targetPos = new Vector2D(this.targetFixedPos4[this.moveInd][0],this.targetFixedPos4[this.moveInd][1]);
         var _loc3_:Vector2D = this.targetPos.clone();
         var _loc2_:Vector2D = _loc3_.subtract(this.position);
         if(_loc2_.x < 0)
         {
            this.updateDirection(-1);
         }
         else
         {
            this.updateDirection(1);
         }
         this.moveTime = effect4MoveTimes[this.moveInd];
         var _loc1_:Number = _loc2_.length / (moveTime / 1000);
         _loc2_.normalize();
         this.moveSpeed = new Vector2D(_loc2_.x * _loc1_ / 3,_loc2_.y * _loc1_ / 3);
         this.moveInd++;
      }
   }
}

