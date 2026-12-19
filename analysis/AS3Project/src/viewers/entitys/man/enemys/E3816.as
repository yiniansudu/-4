package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3816 extends MonsterEntity
   {
      
      private var roleDmgRatio:Number;
      
      private var horseRatio:Number;
      
      private var birthAddBuffId:Number;
      
      private var targetPos:Vector2D;
      
      private var targetFixedPos5:Array;
      
      private var addSkill5Buffs:Array;
      
      private var beginCheckBuff:Boolean;
      
      private var checkBuffId:Number;
      
      private var removeSkill5BuffIds:Array;
      
      private var removeSkill4BuffIds:Array;
      
      private var _isCheckMonster:Boolean;
      
      private var addAtkBuffId:Number;
      
      private var checkMonsterId:Number;
      
      private var sons4:Vector.<Object> = new Vector.<Object>();
      
      private var sonMoveTime:Number;
      
      private var sonMoveSpeed:Number;
      
      private var sonPosDistance:Number;
      
      private var moveTime:Number;
      
      private var moveSpeed:Vector2D;
      
      private var _moveSpeeds:Array = [];
      
      private var backTime:Number;
      
      private var lastMonsterNum:Object;
      
      private var sonPosOffset:Vector2D;
      
      private var _son4DeadTime:Number;
      
      public function E3816()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.targetFixedPos5 = [[100,500,1],[800,500,-1]];
         this.addSkill5Buffs = [];
         this.removeSkill4BuffIds = [];
         this.sonPosOffset = new Vector2D(0,0);
         if(this.userVo.configVo.param2)
         {
            this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
            this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
            this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            this.addAtkBuffId = this.userVo.configVo.param2.skill4.addAtkBuffId;
            this.checkMonsterId = this.userVo.configVo.param2.skill4.checkMonsterId;
            this.sonMoveTime = this.userVo.configVo.param2.skill4.sonMoveTime;
            this.sonMoveSpeed = this.userVo.configVo.param2.skill4.sonMoveSpeed;
            this.sonPosDistance = this.userVo.configVo.param2.skill4.sonPosDistance;
            if(this.userVo.configVo.param2.skill4.sonPosOffset)
            {
               this.sonPosOffset.x = this.userVo.configVo.param2.skill4.sonPosOffset[0];
               this.sonPosOffset.y = this.userVo.configVo.param2.skill4.sonPosOffset[1];
            }
            this.removeSkill4BuffIds = this.userVo.configVo.param2.skill4.removeBuffIds;
            this.targetFixedPos5 = this.userVo.configVo.param2.skill5.targetFixedPos;
            this.addSkill5Buffs = this.userVo.configVo.param2.skill5.addBuffIds;
            this.removeSkill5BuffIds = this.userVo.configVo.param2.skill5.removeBuffIds;
            this.checkBuffId = this.userVo.configVo.param2.skill5.checkBuffId;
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
         var _loc5_:int = 0;
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc2_:MonsterEntity = null;
         _loc5_ = 0;
         _loc2_ = null;
         _loc5_ = 0;
         _loc2_ = null;
         _loc5_ = 0;
         _loc2_ = null;
         super.advanceTime(param1);
         this.checkBuff();
         if(this._isCheckMonster)
         {
            this.checkMonster();
            if(sons4.length == 0)
            {
               _loc5_ = 0;
               while(_loc5_ < this.removeSkill4BuffIds.length)
               {
                  _loc3_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeSkill4BuffIds[_loc5_]);
                  if(_loc3_)
                  {
                     BuffModelManager.getIns().del(_loc3_);
                  }
                  _loc5_++;
               }
               this._isCheckMonster = false;
               this.lastMonsterNum = 0;
               this.toIdle();
            }
            _son4DeadTime -= param1;
            if(_son4DeadTime <= 0)
            {
               _loc4_ = 0;
               while(_loc4_ < sons4.length)
               {
                  if(this.sons4[_loc4_])
                  {
                     _loc2_ = this.sons4[_loc4_].man;
                     _loc2_.goToDie();
                  }
                  _loc4_++;
               }
               this.sons4.length = 0;
            }
         }
         if(this.moveTime > 0 && this.body)
         {
            _loc5_ = 0;
            while(_loc5_ < this.sons4.length)
            {
               if(this.sons4[_loc5_])
               {
                  _loc2_ = this.sons4[_loc5_].man;
                  if(!_loc2_.body)
                  {
                  }
               }
               _loc5_++;
            }
            this.moveTime -= param1;
            if(this.moveTime <= 0)
            {
               _loc5_ = 0;
               while(_loc5_ < this.sons4.length)
               {
                  if(this.sons4[_loc5_])
                  {
                     _loc2_ = this.sons4[_loc5_].man;
                     _loc2_.isUnbeatable = false;
                     if(_loc2_.body)
                     {
                        _loc2_.setVelocity(0,0);
                     }
                  }
                  _loc5_++;
               }
            }
         }
         else if(backTime > 0)
         {
            this.backTime -= param1;
            if(this.backTime <= 0)
            {
               _loc5_ = 0;
               while(_loc5_ < this.sons4.length)
               {
                  if(this.sons4[_loc5_])
                  {
                     _loc2_ = this.sons4[_loc5_].man;
                     if(_loc2_.body)
                     {
                        _loc2_.goToDie();
                     }
                  }
                  _loc5_++;
               }
               this.sons4.length = 0;
            }
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc7_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc3_:Vector.<ICollide> = undefined;
         _loc7_ = 0;
         var _loc2_:Entity = null;
         var _loc5_:UserVO = null;
         var _loc6_:int = 0;
         SimpleTextLog.getIns().log2("onFrameEvent" + param1.frameLabel);
         if(param1.frameLabel == "addbuff5")
         {
            BuffModelManager.getIns().createBuff(this.addSkill5Buffs,[],1,this.userVo);
            this.beginCheckBuff = true;
         }
         else if(param1.frameLabel == "endEffect5_2" || param1.frameLabel == "endEffect4_2")
         {
            this.isReadyCanAI = true;
            this.toIdle();
            if(this.body)
            {
               this.body.velocity = Vec2.weak(0,0);
            }
         }
         else if(param1.frameLabel == "effect4_addSon")
         {
            this.addeffect4son();
         }
         else if(param1.frameLabel == "checkMonster")
         {
            this._isCheckMonster = true;
            this._son4DeadTime = 20000;
         }
         else if(param1.frameLabel == "checkMonsterEnd")
         {
            this.checkMonster();
            this._isCheckMonster = false;
            this.lastMonsterNum = this.sons4.length;
            if(this.lastMonsterNum > 0)
            {
               this.armature.animation.gotoAndPlay("effect4_2");
               this.backSonMonster();
            }
            _loc7_ = 0;
            while(_loc7_ < this.removeSkill4BuffIds.length)
            {
               _loc4_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeSkill4BuffIds[_loc7_]);
               if(_loc4_)
               {
                  BuffModelManager.getIns().del(_loc4_);
               }
               _loc7_++;
            }
         }
         else if(param1.frameLabel == "addbuff4")
         {
            _loc3_ = BattleModelManager.getIns().getCamp1();
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc7_] as Entity;
               if(_loc2_)
               {
                  _loc5_ = _loc2_.userVo;
                  _loc6_ = 0;
                  while(_loc6_ < this.lastMonsterNum)
                  {
                     BuffModelManager.getIns().createBuff([this.addAtkBuffId],[],1,_loc5_);
                     _loc6_++;
                  }
               }
               _loc7_++;
            }
         }
         else if(param1.frameLabel == "effect5Move")
         {
            effect5Move();
         }
      }
      
      private function effect5Move() : void
      {
         var _loc1_:int = BattleModelManager.getIns().getRandom() * this.targetFixedPos5.length;
         this.targetPos = new Vector2D(this.targetFixedPos5[_loc1_][0],this.targetFixedPos5[_loc1_][1]);
         this.updateDirection(this.targetFixedPos5[_loc1_][2]);
         if(this.body)
         {
            this.body.position = new Vec2(this.targetPos.x,this.targetPos.y);
         }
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
               this.armature.animation.gotoAndPlay("effect5_2");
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
      
      override protected function skill4() : void
      {
         sons4.length = 0;
         super.skill4();
         if(nowAnimation)
         {
            nowAnimation.loop = true;
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         if(nowAnimation)
         {
            nowAnimation.loop = true;
         }
      }
      
      private function addeffect4son() : void
      {
         var _loc5_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc2_:Number = NaN;
         var _loc4_:Vector2D = null;
         var _loc1_:Number = 0;
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            _loc3_ = new SkillConfigVO();
            _loc3_.summonMonster = this.checkMonsterId;
            _loc3_.summonBuff = [];
            _loc3_.summonCoord = new Point();
            _loc2_ = 3.141592653589793 / 180 * _loc1_;
            _loc3_.summonCoord.x = this.sonPosDistance * Math.cos(_loc2_);
            _loc3_.summonCoord.y = this.sonPosDistance * Math.sin(_loc2_);
            _loc1_ += 60;
            this._moveSpeeds.push(new Vec2(Math.cos(_loc2_) * this.sonMoveSpeed,Math.sin(_loc2_) * this.sonMoveSpeed));
            _loc4_ = this.position.clone();
            _loc4_.x = _loc4_.x + this.sonPosOffset.x;
            _loc4_.y += this.sonPosOffset.y;
            _loc4_.x += _loc3_.summonCoord.x;
            _loc4_.y += _loc3_.summonCoord.y;
            this.createSonMonster(_loc3_,_loc4_);
            _loc5_++;
         }
         this.moveTime = this.sonMoveTime;
      }
      
      private function checkMonster() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Entity = null;
         _loc2_ = sons4.length - 1;
         while(_loc2_ >= 0)
         {
            if(sons4[_loc2_])
            {
               _loc1_ = sons4[_loc2_].man;
               if(_loc1_.isDie || _loc1_.deleted)
               {
                  sons4.splice(_loc2_,1);
               }
            }
            _loc2_--;
         }
      }
      
      private function backSonMonster() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MonsterEntity = null;
         var _loc2_:Vec2 = null;
         this.backTime = this.sonMoveTime;
         _loc3_ = sons4.length - 1;
         while(_loc3_ >= 0)
         {
            if(sons4[_loc3_])
            {
               _loc1_ = sons4[_loc3_].man;
               if(!(_loc1_.isDie || _loc1_.deleted))
               {
                  _loc2_ = sons4[_loc3_].moveSpeed;
                  _loc1_.setVelocity(-_loc2_.x / 3,-_loc2_.y / 3);
               }
            }
            _loc3_--;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:int = 0;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc3_:Vec2 = null;
         super.addSon(param1);
         if(param1.userVo.configVo.id == checkMonsterId)
         {
            MonsterEntity(param1).isUnbeatable = true;
            _loc3_ = this._moveSpeeds.shift();
            sons4.push({
               "man":param1,
               "moveSpeed":_loc3_
            });
            MonsterEntity(param1).setVelocity(_loc3_.x / 3,_loc3_.y / 3);
         }
      }
   }
}

