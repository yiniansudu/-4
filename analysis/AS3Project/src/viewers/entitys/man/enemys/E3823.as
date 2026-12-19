package viewers.entitys.man.enemys
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import dragonBones.objects.AnimationData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ResourceManager;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3823 extends MonsterEntity
   {
      
      private var roleDmgRatio:Number;
      
      private var horseRatio:Number;
      
      private var birthAddBuffId:Number;
      
      private var targetPos:Vector2D;
      
      private var skill5_addHp:Number;
      
      private var skill5_buffIds:Array;
      
      private var skill5_addHpMaxCount:Number;
      
      private var skill5_removeBuffIds:Array;
      
      private var skill5_sonSurvivalTime:Number;
      
      private var skill5_sonId:Number;
      
      private var beginCheckBuff:Boolean;
      
      private var removeSkill4BuffIds:Array;
      
      private var _isCheck4Monster:Boolean;
      
      private var addAtkBuffId:Number;
      
      private var checkMonsterId:Number;
      
      private var sons4:Vector.<Object> = new Vector.<Object>();
      
      private var sons5:Vector.<Object> = new Vector.<Object>();
      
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
      
      private var _son5DeadTime:Number;
      
      private var _son5Temp1Time:Number;
      
      private var url:String;
      
      private var lines:Array = [];
      
      private var skill5_pathCount:Object;
      
      private var effect2Time:int;
      
      private var currEffect2Time:int;
      
      private var attack3MoveTime:int;
      
      private var targetFixedPos3:Array;
      
      private var attack4MoveTime:int;
      
      private var targetFixedPos4:Array;
      
      private var attack34PosY:int;
      
      private var moveSelfTime:int;
      
      public function E3823()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.skill5_buffIds = [];
         this.removeSkill4BuffIds = [];
         this.sonPosOffset = new Vector2D(0,0);
         this.skill5_pathCount = 4;
         this.skill5_sonId = 3824;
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
            this.skill5_addHp = this.userVo.configVo.param2.skill5.addHp;
            this.skill5_buffIds = this.userVo.configVo.param2.skill5.buffIds;
            this.skill5_removeBuffIds = this.userVo.configVo.param2.skill5.removeBuffIds;
            this.skill5_addHpMaxCount = this.userVo.configVo.param2.skill5.addHpMaxCount;
            this.skill5_sonId = this.userVo.configVo.param2.skill5.sonId || this.skill5_sonId;
            this.skill5_sonSurvivalTime = this.userVo.configVo.param2.skill5.sonSurvivalTime;
            this.skill5_pathCount = this.userVo.configVo.param2.skill5.pathCount || skill5_pathCount;
            this.attack34PosY = this.userVo.configVo.param2.attack34PosY;
            attack3MoveTime = this.userVo.configVo.param2.attack3.moveTime || 1000;
            targetFixedPos3 = this.userVo.configVo.param2.attack3.targetFixedPos || [100,100];
            attack4MoveTime = this.userVo.configVo.param2.attack4.moveTime || 1000;
            targetFixedPos4 = this.userVo.configVo.param2.attack4.targetFixedPos || [100,100];
         }
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         this.url = _loc2_.getManNormalURL();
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
         var _loc10_:int = 0;
         var _loc5_:BuffVO = null;
         var _loc8_:int = 0;
         var _loc2_:MonsterEntity = null;
         _loc10_ = 0;
         _loc2_ = null;
         _loc10_ = 0;
         _loc2_ = null;
         _loc10_ = 0;
         _loc2_ = null;
         var _loc4_:Class = null;
         var _loc6_:MovieClip = null;
         var _loc7_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:Vec2 = null;
         super.advanceTime(param1);
         this.checkSon5(param1);
         if(this._isCheck4Monster)
         {
            this.check4Monster();
            if(sons4.length == 0)
            {
               _loc10_ = 0;
               while(_loc10_ < this.removeSkill4BuffIds.length)
               {
                  _loc5_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeSkill4BuffIds[_loc10_]);
                  if(_loc5_)
                  {
                     BuffModelManager.getIns().del(_loc5_);
                  }
                  _loc10_++;
               }
               this._isCheck4Monster = false;
               this.lastMonsterNum = 0;
               this.toIdle();
            }
            _son4DeadTime -= param1;
            if(_son4DeadTime <= 0)
            {
               _loc8_ = 0;
               while(_loc8_ < sons4.length)
               {
                  if(this.sons4[_loc8_])
                  {
                     _loc2_ = this.sons4[_loc8_].man;
                     _loc2_.goToDie();
                  }
                  _loc8_++;
               }
               this.sons4.length = 0;
            }
         }
         if(this.moveTime > 0 && this.body)
         {
            _loc10_ = 0;
            while(_loc10_ < this.sons4.length)
            {
               if(this.sons4[_loc10_])
               {
                  _loc2_ = this.sons4[_loc10_].man;
                  if(!_loc2_.body)
                  {
                  }
               }
               _loc10_++;
            }
            this.moveTime -= param1;
            if(this.moveTime <= 0)
            {
               _loc10_ = 0;
               while(_loc10_ < this.sons4.length)
               {
                  if(this.sons4[_loc10_])
                  {
                     _loc2_ = this.sons4[_loc10_].man;
                     _loc2_.isUnbeatable = false;
                     if(_loc2_.body)
                     {
                        _loc2_.setVelocity(0,0);
                     }
                  }
                  _loc10_++;
               }
            }
         }
         else if(backTime > 0)
         {
            this.backTime -= param1;
            if(this.backTime <= 0)
            {
               _loc10_ = 0;
               while(_loc10_ < this.sons4.length)
               {
                  if(this.sons4[_loc10_])
                  {
                     _loc2_ = this.sons4[_loc10_].man;
                     if(_loc2_.body)
                     {
                        _loc2_.goToDie();
                     }
                  }
                  _loc10_++;
               }
               this.sons4.length = 0;
            }
         }
         if(this.lines.length < 4)
         {
            _loc4_ = AssetManager.getIns().getClass(url,"mc_line" + (this.lines.length + 1));
            _loc6_ = new _loc4_();
            _loc7_ = [];
            this.lines[this.lines.length] = _loc7_;
            _loc9_ = 0;
            while(_loc9_ < _loc6_.totalFrames)
            {
               _loc6_.gotoAndStop(_loc9_ + 1);
               _loc7_.push([_loc6_.mc.x,_loc6_.mc.y,_loc6_.mc.rotation / 180 * 3.141592653589793]);
               _loc9_++;
            }
         }
         if(moveSelfTime > 0 && this.body)
         {
            moveSelfTime -= param1;
            _loc3_ = this.body.velocity;
            _loc3_.x = this.moveSpeed.x;
            _loc3_.y = this.moveSpeed.y;
            this.body.velocity = _loc3_;
            if(this.moveSelfTime <= 0)
            {
               this.body.velocity.setxy(0,0);
               this.body.position.setxy(this.targetPos.x,this.targetPos.y);
            }
         }
      }
      
      override public function gotoAttack(param1:int, param2:INode) : void
      {
         if(isDie)
         {
            return;
         }
         if(param1 == 43 || param1 == 44)
         {
            if(this.position.y > this.attack34PosY)
            {
               param1 = 43;
            }
            else
            {
               param1 = 44;
            }
         }
         super.gotoAttack(param1,param2);
      }
      
      private function checkSon5(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Entity = null;
         var _loc7_:Array = null;
         var _loc5_:Vector2D = null;
         var _loc10_:Vec2 = null;
         var _loc6_:Array = null;
         var _loc8_:Number = NaN;
         _loc11_ = 0;
         _loc2_ = null;
         var _loc4_:Vector.<AnimationData> = undefined;
         var _loc9_:int = 0;
         _loc11_ = 0;
         _loc2_ = null;
         if(_son5DeadTime > 0)
         {
            _son5Temp1Time += param1;
            _son5DeadTime -= param1;
            _loc3_ = 0;
            _loc11_ = 0;
            while(_loc11_ < this.sons5.length)
            {
               _loc2_ = this.sons5[_loc11_].man;
               if(!(!_loc2_ || _loc2_.isDie || _loc2_.deleted))
               {
                  _loc3_++;
                  if(_loc2_.body)
                  {
                     _loc7_ = this.sons5[_loc11_].path;
                     _loc5_ = this.sons5[_loc11_].startPos;
                     if(_loc7_.length > 0)
                     {
                        _loc10_ = _loc2_.body.position;
                        _loc6_ = _loc7_.shift();
                        _loc10_.x = _loc5_.x + _loc6_[0];
                        _loc10_.y = _loc5_.y + _loc6_[1];
                        _loc2_.body.position = _loc10_;
                        _loc2_.body.allowRotation = true;
                        _loc2_.body.rotation = _loc6_[2];
                     }
                     else
                     {
                        MonsterEntity(_loc2_).isUnbeatable = false;
                        if(_loc2_.armature && _loc2_.armature.animation.movementID != "effect1")
                        {
                           _loc2_.playAni(71,true);
                        }
                     }
                  }
               }
               _loc11_++;
            }
            if(_loc3_ == 0)
            {
               this.sons5.length = 0;
               this.to_effect5_2();
               return;
            }
            if(_son5Temp1Time >= 1000)
            {
               _son5Temp1Time -= 1000;
               _loc8_ = this.skill5_addHp * this.userVo.hpMax * _loc3_;
               this.userVo.updateHP(_loc8_,true);
            }
            if(_son5DeadTime <= 0)
            {
               this.to_effect5_2();
               _loc11_ = 0;
               while(_loc11_ < this.sons5.length)
               {
                  _loc2_ = this.sons5[_loc11_].man;
                  if(!(!_loc2_ || _loc2_.isDie || _loc2_.deleted))
                  {
                     _loc2_.playAni(72,false);
                     if(effect2Time == 0)
                     {
                        _loc4_ = _loc2_.armature.animation.animationDataList;
                        _loc9_ = 0;
                        while(_loc9_ < _loc4_.length)
                        {
                           if(_loc4_[_loc9_].name == "effect2")
                           {
                              this.effect2Time = _loc4_[_loc9_].duration;
                              break;
                           }
                           _loc9_++;
                        }
                     }
                  }
                  _loc11_++;
               }
               this.currEffect2Time = this.effect2Time;
               while(_loc3_ > 0)
               {
                  _loc3_--;
                  BuffModelManager.getIns().createBuff(this.skill5_buffIds,[],1,this.userVo);
               }
            }
         }
         if(currEffect2Time > 0)
         {
            currEffect2Time -= param1;
            if(currEffect2Time <= 0)
            {
               _loc11_ = 0;
               while(_loc11_ < this.sons5.length)
               {
                  _loc2_ = this.sons5[_loc11_].man;
                  if(!(!_loc2_ || _loc2_.isDie || _loc2_.deleted))
                  {
                     _loc2_.destory();
                  }
                  _loc11_++;
               }
               this.sons5.length = 0;
            }
         }
      }
      
      private function to_effect5_2() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffVO = null;
         this.currEffect2Time = 0;
         this._son5DeadTime = 0;
         this._son5Temp1Time = 0;
         this._armature.animation.gotoAndPlay("effect5_2");
         _loc2_ = 0;
         while(_loc2_ < this.skill5_removeBuffIds.length)
         {
            _loc1_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.skill5_removeBuffIds[_loc2_]);
            if(_loc1_)
            {
               BuffModelManager.getIns().del(_loc1_);
            }
            _loc2_++;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc7_:int = 0;
         var _loc4_:BuffVO = null;
         _loc7_ = 0;
         _loc4_ = null;
         var _loc3_:Vector.<ICollide> = undefined;
         _loc7_ = 0;
         var _loc2_:Entity = null;
         var _loc5_:UserVO = null;
         var _loc6_:int = 0;
         SimpleTextLog.getIns().log2("onFrameEvent" + param1.frameLabel);
         if(param1.frameLabel != "addbuff5")
         {
            if(param1.frameLabel == "end_effect5_2")
            {
               this.isReadyCanAI = true;
               this.toIdle();
               if(this.body)
               {
                  this.body.velocity = Vec2.weak(0,0);
               }
               _loc7_ = 0;
               while(_loc7_ < this.skill5_removeBuffIds.length)
               {
                  _loc4_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.skill5_removeBuffIds[_loc7_]);
                  if(_loc4_)
                  {
                     BuffModelManager.getIns().del(_loc4_);
                  }
                  _loc7_++;
               }
            }
            else if(param1.frameLabel == "effect5_addSon")
            {
               this.addeffect5son();
               this._son5DeadTime = this.skill5_sonSurvivalTime;
               this._son5Temp1Time = 0;
            }
            else if(param1.frameLabel == "effect4_addSon")
            {
               this.addeffect4son();
            }
            else if(param1.frameLabel == "checkMonster")
            {
               this._isCheck4Monster = true;
               this._son4DeadTime = 20000;
            }
            else if(param1.frameLabel == "checkMonsterEnd")
            {
               this.check4Monster();
               this._isCheck4Monster = false;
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
            else if(param1.frameLabel == "endEffect4_2")
            {
               this.toIdle();
               if(this.body)
               {
                  this.body.velocity = Vec2.weak(0,0);
               }
            }
            else if(param1.frameLabel == "attack3Move")
            {
               attack3Move();
            }
            else if(param1.frameLabel == "attack4Move")
            {
               attack4Move();
            }
         }
      }
      
      private function attack3Move() : void
      {
         this.targetPos = new Vector2D(this.targetFixedPos3[0],this.targetFixedPos3[1]);
         var _loc3_:Vector2D = this.targetPos.clone();
         var _loc2_:Vector2D = _loc3_.subtract(this.position);
         this.moveSelfTime = attack3MoveTime;
         var _loc1_:Number = _loc2_.length / (moveSelfTime / 1000);
         _loc2_.normalize();
         this.moveSpeed = new Vector2D(_loc2_.x * _loc1_ / 3,_loc2_.y * _loc1_ / 3);
      }
      
      private function attack4Move() : void
      {
         this.targetPos = new Vector2D(this.targetFixedPos4[0],this.targetFixedPos4[1]);
         var _loc3_:Vector2D = this.targetPos.clone();
         var _loc2_:Vector2D = _loc3_.subtract(this.position);
         this.moveSelfTime = attack4MoveTime;
         var _loc1_:Number = _loc2_.length / (moveSelfTime / 1000);
         _loc2_.normalize();
         this.moveSpeed = new Vector2D(_loc2_.x * _loc1_ / 3,_loc2_.y * _loc1_ / 3);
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
         this.currEffect2Time = 0;
         this._son5DeadTime = 0;
         this._son5Temp1Time = 0;
         super.skill5();
         this.isReadyCanAI = false;
         if(nowAnimation)
         {
            nowAnimation.loop = true;
         }
      }
      
      private function addeffect5son() : void
      {
         var _loc4_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < this.skill5_pathCount)
         {
            _loc2_ = new SkillConfigVO();
            _loc2_.summonMonster = this.skill5_sonId;
            _loc2_.summonBuff = [];
            _loc2_.summonCoord = new Point();
            _loc2_.summonCoord.x = 0;
            _loc2_.summonCoord.y = 0;
            _loc3_ = this.position.clone();
            _loc3_.x += _loc2_.summonCoord.x;
            _loc3_.y += _loc2_.summonCoord.y;
            this.createSonMonster(_loc2_,_loc3_);
            _loc4_++;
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
      
      private function check4Monster() : void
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
            param1.setLayerIndex(82);
         }
         else if(param1.userVo.configVo.id == this.skill5_sonId)
         {
            MonsterEntity(param1).toWalk();
            MonsterEntity(param1).isUnbeatable = true;
            sons5.push({
               "man":param1,
               "path":this.lines[this.sons5.length].concat(),
               "startPos":param1.position.clone()
            });
            param1.setLayerIndex(this.layerIndex - sons5.length);
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         if(this.armature && this.armature.animation.movementID == "effect5_1")
         {
            param1 = 1;
         }
         return super.getHBTextureByActionState(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         param9 = 82;
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
   }
}

