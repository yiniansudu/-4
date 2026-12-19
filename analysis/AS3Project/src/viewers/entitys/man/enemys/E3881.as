package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.skills.SkillParam;
   import models.skills.SkillSummon;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3881 extends MonsterEntity
   {
      
      private var fixed_pos:Array;
      
      private var currPos:Array;
      
      private var sonMoveSpeed:Number;
      
      private var _skill2s:Array = [];
      
      private var rotationTime:int = 1000;
      
      private var _skill2Radius:Number = 300;
      
      private var _startPos:Array = [];
      
      private var _skill2PosOffset:Point = new Point(0,-100);
      
      private var currHurtDamage:int;
      
      private var hurtDamager:Boolean;
      
      private var _skill4Time:Number = 0;
      
      private var effect4_1Interval:Number = 3000;
      
      private var effect4_1Y:Number = 500;
      
      private var _skill42:SkillEntity;
      
      public function E3881()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2.attack2)
         {
            this.fixed_pos = this.userVo.configVo.param2.attack2.fixed_pos;
         }
         else
         {
            this.fixed_pos = [[200,250],[1000,250]];
         }
         if(this.userVo.configVo.param2.skill2)
         {
            this._skill2PosOffset.setTo(this.userVo.configVo.param2.skill2.skill2PosOffset[0],this.userVo.configVo.param2.skill2.skill2PosOffset[1]);
            this._skill2Radius = this.userVo.configVo.param2.skill2.skill2Radius || 300;
            this.rotationTime = this.userVo.configVo.param2.skill2.rotationTime || 1000;
         }
         if(this.userVo.configVo.param2.skill4)
         {
            this.effect4_1Y = this.userVo.configVo.param2.skill4.effect4_1Y;
            this.effect4_1Interval = this.userVo.configVo.param2.skill4.effect4_1Interval || 3000;
         }
         hurtDamager == this.userVo.configVo.param2.hurtDamager || 1;
         try
         {
         }
         catch(error:Error)
         {
         }
         this.setLayerIndex(80);
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         super.toAttack(param1);
         if(currentActionState == 42)
         {
            this.currPos = null;
            _loc2_ = 0;
            _loc5_ = 0;
            while(_loc5_ < this.fixed_pos.length)
            {
               _loc4_ = int(this.fixed_pos[_loc5_][0]);
               if(Math.abs(this.position.x - _loc4_) > _loc2_)
               {
                  _loc2_ = this.position.x - _loc4_;
                  this.currPos = this.fixed_pos[_loc5_];
               }
               _loc5_++;
            }
            _loc3_ = 1;
            if(this.currPos[0] < this.position.x)
            {
               _loc3_ = -1;
            }
            this.updateDirection(_loc3_);
         }
      }
      
      override public function getLocateTargetPosition() : Vector2D
      {
         return new Vector2D(this.currPos[0],this.currPos[1]);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         addSkill2();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Number = NaN;
         _loc7_ = 0;
         var _loc2_:SkillEntity = null;
         _loc3_ = NaN;
         var _loc6_:Vector2D = null;
         super.advanceTime(param1);
         if(isDie || deleted)
         {
            return;
         }
         var _loc5_:Number = 360 / this.rotationTime * 33;
         var _loc4_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < this._startPos.length)
         {
            _loc3_ = Number(this._startPos[_loc7_][0]);
            _loc3_ -= _loc5_;
            if(_loc3_ < -360)
            {
               _loc3_ += 360;
            }
            this._startPos[_loc7_][0] = _loc3_;
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < this._skill2s.length)
         {
            _loc2_ = this._skill2s[_loc7_];
            _loc3_ = Number(this._startPos[_loc7_][0]);
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + this._skill2PosOffset.x;
            _loc6_.y += this._skill2PosOffset.y;
            _loc6_.x += this._skill2Radius * Math.cos(3.141592653589793 / 180 * _loc3_);
            _loc6_.y += this._skill2Radius * Math.sin(3.141592653589793 / 180 * _loc3_);
            _loc2_.body.position.setxy(_loc6_.x,_loc6_.y);
            _loc7_++;
         }
         _skill4Time += param1;
         if(_skill4Time >= effect4_1Interval)
         {
            addSkill4_1();
            _skill4Time -= effect4_1Interval;
         }
      }
      
      private function addSkill4_1() : void
      {
         var _loc1_:SkillConfigVO = getSkillConfigVo(74).clone();
         _loc1_.assetLink = ["effect4_1"];
         _loc1_.shootThrough = 0;
         var _loc2_:Vector2D = new Vector2D(100 + (this.screenRange.width - 100) * BattleModelManager.getIns().getRandom(),effect4_1Y);
         addSKillEntity(_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
      }
      
      private function addSkill4_2(param1:Vector2D) : void
      {
         var _loc2_:SkillConfigVO = getSkillConfigVo(74).clone();
         _loc2_.assetLink = ["effect4_2"];
         _loc2_.shootThrough = 1;
         addSKillEntity(_loc2_.assetLink[0],_loc2_,param1,false,this.userVo.campId);
      }
      
      private function addSkill2() : void
      {
         var _loc2_:Number = NaN;
         var _loc6_:int = 0;
         if(_startPos.length == 0)
         {
            _loc2_ = 0;
            _loc6_ = 0;
            while(_loc6_ < 3)
            {
               _loc2_ -= 120;
               this._startPos.push([_loc2_]);
               _loc6_++;
            }
         }
         if(this._skill2s.length >= 3)
         {
            this.currHurtDamage = 0;
            return;
         }
         var _loc4_:SkillConfigVO = skillConfigVo.clone();
         _loc4_.assetLink = ["effect2_1"];
         _loc4_.shootTime = 2147483647;
         var _loc1_:SkillEntity = this.addSKillEntity(_loc4_.assetLink[0],_loc4_,this.position,true,this.userVo.campId);
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.x = _loc5_.x + this._skill2PosOffset.x;
         _loc5_.y += this._skill2PosOffset.y;
         _loc1_.setLayerIndex(this.layerIndex + 1);
         var _loc3_:Number = this._startPos[this._skill2s.length] / 180 * 3.141592653589793;
         _loc5_.x += this._skill2Radius * Math.cos(_loc3_);
         _loc5_.y += this._skill2Radius * Math.cos(_loc3_);
         _loc1_.body.position.setxy(_loc5_.x,_loc5_.y);
         this._skill2s.push(_loc1_);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         this.currHurtDamage += param1;
         if(this.currHurtDamage >= hurtDamager)
         {
            this.currHurtDamage = 0;
            clearSkill2();
         }
      }
      
      private function clearSkill2() : void
      {
         var _loc1_:SkillEntity = null;
         if(this._skill2s.length > 0)
         {
            _loc1_ = this._skill2s.shift();
            _loc1_.destory();
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
      }
      
      override public function attacked3(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null, param4:PlayerEntity = null) : void
      {
         super.attacked3(param1,param2,param3,param4);
         if(param3.assetLink && param3.assetLink[0] == "effect4_1")
         {
            addSkill4_2(param4.position);
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect4_2" && _loc14_.getSkillArmature("effect4_2"))
         {
            _loc14_.getSkillArmature("effect4_2").addEventListener("animationFrameEvent",this.onEffect42FrameEvent);
            _loc14_.getSkillArmature("effect4_2").userData = _loc14_;
         }
         return _loc14_;
      }
      
      protected function onEffect42FrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:SkillEntity = null;
         var _loc3_:Object = null;
         if(param1.frameLabel == "summon")
         {
            _loc2_ = param1.armature.userData as SkillEntity;
            if(_loc2_)
            {
               _loc3_ = {
                  "type":"summon",
                  "locateTarget":0,
                  "summonOffsetDir":0,
                  "x":_loc2_.position.x,
                  "y":_loc2_.position.y,
                  "mids":[3892,1],
                  "shootFrame":1
               };
            }
            new SkillSummon(this,new SkillParam(_loc3_),getSkillConfigVo(74).clone());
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
            toAttack(42);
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
      
      override public function destory() : void
      {
         var _loc1_:Vector.<ICollide> = undefined;
         var _loc2_:RoleEntity = null;
         var _loc3_:int = 0;
         super.destory();
         try
         {
            _loc1_ = this.getMeSameCamp().concat();
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_] as RoleEntity;
               if(_loc2_)
               {
                  _loc2_.goToDie();
               }
               _loc3_++;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      private function getMeSameCamp() : Vector.<ICollide>
      {
         var _loc1_:Vector.<ICollide> = undefined;
         var _loc2_:* = null;
         if(this.userVo.campId == 1)
         {
            _loc1_ = BattleModelManager.getIns().getCamp1();
         }
         else if(this.userVo.campId == 2)
         {
            _loc1_ = BattleModelManager.getIns().getCamp2();
         }
         return _loc1_;
      }
   }
}

