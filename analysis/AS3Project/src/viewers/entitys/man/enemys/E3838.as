package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3838 extends MonsterEntity
   {
      
      private var roleDmgRatio:Number;
      
      private var horseRatio:Number;
      
      private var birthAddBuffId:Number;
      
      private var targetPos:Vector2D;
      
      private var targetFixedPos5:Array;
      
      private var beginCheckBuff:Boolean;
      
      private var checkBuffId:Number;
      
      private var _isCheckMonster:Boolean;
      
      private var addSkill1Buffs:Array;
      
      private var addSkill1BuffIdsRo:Array;
      
      private var checkMonsterId:Number;
      
      private var sons1:Vector.<Object> = new Vector.<Object>();
      
      private var sonMoveTime:Number;
      
      private var sonMoveSpeed:Number;
      
      private var sonPosDistance:Number;
      
      private var moveTime:Number;
      
      private var moveSpeed:Vector2D;
      
      private var _startPos:Array = [];
      
      private var _moveSpeeds:Array = [];
      
      private var backTime:Number;
      
      private var lastMonsterNum:Object;
      
      private var sonPosOffset:Vector2D;
      
      private var _son4DeadTime:Number;
      
      private var rotationTime:Number = 0;
      
      private var currTotalRoTime:Number = 0;
      
      private var rotationCount:int;
      
      private var _sonRadius:Number;
      
      private var currRoTime:Number;
      
      private var paths:Object = {};
      
      private var currPathName:Object;
      
      private var _effect4_1:SkillEntity;
      
      private var currPath:Array;
      
      private var currPathInd:int = 0;
      
      private var addBuffIdsBack:Array;
      
      private var removeBuffIdsBack:Array;
      
      private var skill2HideLayer:Array;
      
      private var skill2DelayShowLayer:Number;
      
      private var delayShowLayer:Number;
      
      private var skill2MonsterId:int;
      
      private var ef_hurtStandBone:Bone;
      
      private var _delay:DelayedCall;
      
      private var buff_reduce_hpTotal:Number;
      
      private var isChangeReduce:Boolean;
      
      private var buff_reduce_hpPer:Number;
      
      private var _son2:PlayerEntity;
      
      private var currNoDieTotal:int = 0;
      
      public function E3838()
      {
         super();
      }
      
      private function addBuff1() : void
      {
         var _loc1_:int = 48000101;
         BuffModelManager.getIns().createBuff([_loc1_],null,1,this.userVo);
         this.userVo.buff_reduce_hpPer = 1;
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.type == 48)
         {
            if(this.userVo)
            {
               buff_reduce_hpTotal = param1.config.attributeV1 * this.userVo.allhpMax;
               buff_reduce_hpPer = param1.config.attributeV2;
               SimpleTextLog.getIns().log2("thisbuff_reduce_hpTotal",buff_reduce_hpTotal,"buff_reduce_hpPer=" + buff_reduce_hpPer);
            }
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc4_:Array = null;
         var _loc3_:String = null;
         var _loc1_:Bone = null;
         super.onNormalTextureReady();
         getRes();
         var _loc5_:Array = resourceVo.jsonCfgs.split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc6_];
            _loc4_ = _loc2_.split("/");
            _loc3_ = _loc4_[1];
            if(!this.paths)
            {
               this.paths = {};
            }
            checkpath(_loc3_,_loc2_);
            _loc6_++;
         }
         if(this._armature)
         {
            _loc1_ = this._armature.getBone("ef_hurtStand");
            if(_loc1_)
            {
               _loc1_.visible = false;
               ef_hurtStandBone = _loc1_;
            }
         }
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         if(ef_hurtStandBone && GameFrame.juggler)
         {
            ef_hurtStandBone.visible = true;
            if(_delay)
            {
               GameFrame.juggler.remove(_delay);
            }
            this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
         }
      }
      
      private function hideef_hurtStandBone() : void
      {
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = false;
         }
      }
      
      private function checkpath(param1:String, param2:String) : void
      {
         this.currPathName = param2;
         var _loc3_:String = currPathName + ".json";
         _loc3_ = AssetsURL.getAssetsUrl("man/" + _loc3_);
         AssetManager.getIns().loadAsset(_loc3_,"bytes",ont1);
      }
      
      private function ont1(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:Object = JSON.parse(_loc2_.data);
         this.paths[_loc3_.name] = _loc3_.pos;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.targetFixedPos5 = [[100,500,1],[800,500,-1]];
         this.checkMonsterId = 3840;
         this.sonPosOffset = new Vector2D(0,0);
         this.sonMoveTime = 500;
         this.sonPosDistance = 110;
         this.sonMoveSpeed = 100;
         this.sonPosOffset = new Vector2D(0,-150);
         this.rotationTime = 1000;
         this.currTotalRoTime = 0;
         this.rotationCount = 10;
         this.removeBuffIdsBack = [];
         if(this.userVo.configVo.param2)
         {
            this.checkMonsterId = this.userVo.configVo.param2.skill1.checkMonsterId;
            this.sonMoveTime = this.userVo.configVo.param2.skill1.sonMoveTime;
            this.sonMoveSpeed = this.userVo.configVo.param2.skill1.sonMoveSpeed;
            this.sonPosDistance = this.userVo.configVo.param2.skill1.sonPosDistance;
            if(this.userVo.configVo.param2.skill1.sonPosOffset)
            {
               this.sonPosOffset.x = this.userVo.configVo.param2.skill1.sonPosOffset[0];
               this.sonPosOffset.y = this.userVo.configVo.param2.skill1.sonPosOffset[1];
            }
            this.rotationTime = this.userVo.configVo.param2.skill1.rotationTime;
            this.rotationCount = this.userVo.configVo.param2.skill1.rotationCount;
            this.addSkill1BuffIdsRo = this.userVo.configVo.param2.skill1.addBuffIds;
            this.addBuffIdsBack = this.userVo.configVo.param2.skill1.addBuffIdsBack;
            this.removeBuffIdsBack = this.userVo.configVo.param2.skill1.removeBuffIdsBack;
            this.skill2MonsterId = this.userVo.configVo.param2.skill2.monsterId;
            this.skill2HideLayer = this.userVo.configVo.param2.skill2.hideLayer;
            this.skill2DelayShowLayer = this.userVo.configVo.param2.skill2.delayShowLayer;
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         SimpleTextLog.getIns().log2("onFrameEvent" + param1.frameLabel);
         if(param1.frameLabel == "effect1_addSon")
         {
            this.addeffect1son();
         }
         else if(param1.frameLabel == "effect2_addSon")
         {
            this.addeffect2son();
         }
         else if(param1.frameLabel == "effect2_hideLayer")
         {
            if(this.skill2HideLayer)
            {
               _loc3_ = 0;
               while(_loc3_ < this.skill2HideLayer.length)
               {
                  _loc2_ = this._armature.getBone(this.skill2HideLayer[_loc3_]);
                  if(_loc2_)
                  {
                     _loc2_.visible = false;
                  }
                  _loc3_++;
               }
               this.delayShowLayer = this.skill2DelayShowLayer;
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:MonsterEntity = null;
         _loc10_ = 0;
         _loc2_ = null;
         var _loc6_:Number = NaN;
         var _loc5_:int = 0;
         _loc10_ = 0;
         _loc2_ = null;
         var _loc8_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc9_:Vector2D = null;
         _loc10_ = 0;
         _loc2_ = null;
         _loc10_ = 0;
         var _loc7_:Bone = null;
         super.advanceTime(param1);
         if(this.buff_reduce_hpTotal <= -this.userVo.buff_reduce_hpTotal && !isChangeReduce)
         {
            isChangeReduce = true;
            this.userVo.buff_reduce_hpPer = buff_reduce_hpPer;
         }
         if(this.chengMoCount + this.yunXianCount >= 3)
         {
            _loc3_ = 27001301;
            BuffModelManager.getIns().createBuff([_loc3_],null,1,this.userVo);
            this.chengMoCount = this.yunXianCount = 0;
         }
         if(this.moveTime > 0 && this.body)
         {
            _loc10_ = 0;
            while(_loc10_ < this.sons1.length)
            {
               if(this.sons1[_loc10_])
               {
                  _loc2_ = this.sons1[_loc10_].man;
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
               while(_loc10_ < this.sons1.length)
               {
                  if(this.sons1[_loc10_])
                  {
                     _loc2_ = this.sons1[_loc10_].man;
                     _loc2_.isUnbeatable = false;
                     if(_loc2_.body)
                     {
                        _loc2_.setVelocity(0,0);
                     }
                  }
                  _loc10_++;
               }
               this.currTotalRoTime = this.rotationTime * this.rotationCount;
               this.currRoTime = this.rotationTime;
            }
         }
         else if(this.currTotalRoTime > 0)
         {
            _loc6_ = 360 / this.rotationTime * 33;
            _loc5_ = 0;
            _loc10_ = 0;
            while(_loc10_ < this.sons1.length)
            {
               _loc2_ = this.sons1[_loc10_].man;
               _loc8_ = this.sons1[_loc10_].startPos[0];
               if(isNaN(this._sonRadius))
               {
                  this._sonRadius = _loc2_.position.subtract(_loc8_).length;
                  SimpleTextLog.getIns().log2("this._sonRadius=" + this._sonRadius);
               }
               _loc4_ = Number(this.sons1[_loc10_].startPos[1]);
               _loc4_ = _loc4_ + _loc6_;
               this.sons1[_loc10_].startPos[1] = _loc4_;
               _loc9_ = _loc8_.clone();
               _loc9_.x = _loc9_.x + this._sonRadius * Math.cos(3.141592653589793 / 180 * _loc4_);
               _loc9_.y += this._sonRadius * Math.sin(3.141592653589793 / 180 * _loc4_);
               _loc2_.body.position.setxy(_loc9_.x,_loc9_.y);
               if(_loc2_.userVo.isDie)
               {
                  _loc5_++;
               }
               _loc10_++;
            }
            this.currRoTime -= param1;
            if(this.currRoTime <= 0)
            {
               currRoTime += this.rotationTime;
               if(this.addSkill1BuffIdsRo)
               {
                  BuffModelManager.getIns().createBuff(this.addSkill1BuffIdsRo,[],1,this.userVo);
               }
            }
            this.currTotalRoTime -= param1;
            if(_loc5_ >= sons1.length)
            {
               currTotalRoTime = 0;
            }
            if(this.currTotalRoTime <= 0)
            {
               this.currNoDieTotal = this.sons1.length - _loc5_;
               this.backSonMonster();
            }
         }
         else if(backTime > 0)
         {
            this.backTime -= param1;
            if(this.backTime <= 0)
            {
               if(this.addBuffIdsBack && this.currNoDieTotal > 0)
               {
                  BuffModelManager.getIns().createBuff(this.addBuffIdsBack,[],1,this.userVo);
               }
               _loc10_ = 0;
               while(_loc10_ < this.sons1.length)
               {
                  if(this.sons1[_loc10_])
                  {
                     _loc2_ = this.sons1[_loc10_].man;
                     if(_loc2_.body)
                     {
                        _loc2_.destory();
                     }
                  }
                  _loc10_++;
               }
               this.sons1.length = 0;
            }
         }
         if(this._effect4_1)
         {
            this.flyEffect4_1();
         }
         if(this.delayShowLayer > 0)
         {
            this.delayShowLayer -= param1;
            if(this.delayShowLayer <= 0)
            {
               _loc10_ = 0;
               while(_loc10_ < this.skill2HideLayer.length)
               {
                  _loc7_ = this._armature.getBone(this.skill2HideLayer[_loc10_]);
                  if(_loc7_)
                  {
                     _loc7_.visible = true;
                  }
                  _loc10_++;
               }
            }
         }
      }
      
      private function flyEffect4_1() : void
      {
         var _loc1_:Array = null;
         var _loc4_:Vec2 = null;
         var _loc2_:Vec2 = null;
         var _loc3_:Number = NaN;
         if(this._effect4_1)
         {
            if(this.currPathInd < this.currPath.length)
            {
               _loc1_ = this.currPath[currPathInd];
               _loc4_ = new Vec2(_loc1_[0] + position.x,_loc1_[1] + position.y);
               _loc2_ = this.body.position;
               _loc3_ = Number(_loc1_[2]);
               this._effect4_1.body.position = _loc4_;
               this._effect4_1.body.rotation = _loc3_;
               currPathInd += 1;
            }
            else
            {
               SimpleTextLog.getIns().log2("到路径尾巴了");
               this._effect4_1.destory();
               this._effect4_1 = null;
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      private function addeffect1son() : void
      {
         var _loc6_:int = 0;
         var _loc1_:MonsterEntity = null;
         _loc6_ = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc3_:Number = NaN;
         var _loc5_:Vector2D = null;
         _loc6_ = 0;
         while(_loc6_ < this.sons1.length)
         {
            if(this.sons1[_loc6_])
            {
               _loc1_ = this.sons1[_loc6_].man;
               _loc1_.destory();
            }
            _loc6_++;
         }
         this.sons1.length = 0;
         this._moveSpeeds.length = 0;
         var _loc2_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            _loc4_ = new SkillConfigVO();
            _loc4_.summonMonster = this.checkMonsterId;
            _loc4_.summonBuff = [];
            _loc4_.summonCoord = new Point();
            _loc3_ = 3.141592653589793 / 180 * _loc2_;
            _loc4_.summonCoord.x = this.sonPosDistance * Math.cos(_loc3_);
            _loc4_.summonCoord.y = this.sonPosDistance * Math.sin(_loc3_);
            _loc2_ += 45;
            this._moveSpeeds.push(new Vec2(Math.cos(_loc3_) * this.sonMoveSpeed,Math.sin(_loc3_) * this.sonMoveSpeed));
            _loc5_ = this.position.clone();
            _loc5_.x = _loc5_.x + this.sonPosOffset.x;
            _loc5_.y += this.sonPosOffset.y;
            this._startPos.push([_loc5_.clone(),_loc2_]);
            _loc5_.x += _loc4_.summonCoord.x;
            _loc5_.y += _loc4_.summonCoord.y;
            this.createSonMonster(_loc4_,_loc5_);
            _loc6_++;
         }
         this.moveTime = this.sonMoveTime;
      }
      
      private function addeffect2son() : void
      {
         var _loc3_:int = 0;
         var _loc1_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         _loc3_ = 0;
         while(_loc3_ < 1)
         {
            _loc1_ = new SkillConfigVO();
            _loc1_.summonMonster = this.skill2MonsterId;
            _loc1_.summonBuff = [];
            _loc1_.summonCoord = new Point();
            _loc1_.summonCoord.x = 0;
            _loc1_.summonCoord.y = 0;
            _loc2_ = this.position.clone();
            _loc2_.x += _loc1_.summonCoord.x;
            _loc2_.y += _loc1_.summonCoord.y;
            this.createSonMonster(_loc1_,_loc2_);
            _loc3_++;
         }
      }
      
      private function backSonMonster() : void
      {
         var _loc7_:int = 0;
         var _loc6_:E3840 = null;
         var _loc2_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc1_:Vec2 = null;
         var _loc5_:int = 0;
         var _loc3_:BuffVO = null;
         this.backTime = this.sonMoveTime;
         var _loc8_:Vector2D = this.position.clone();
         _loc8_.x = _loc8_.x + this.sonPosOffset.x;
         _loc8_.y += this.sonPosOffset.y;
         _loc7_ = sons1.length - 1;
         while(_loc7_ >= 0)
         {
            _loc6_ = this.sons1[_loc7_].man;
            _loc6_.isUnbeatable = true;
            _loc2_ = _loc8_.subtract(_loc6_.position);
            _loc4_ = _loc2_.angle;
            _loc1_ = new Vec2(Math.cos(_loc4_) * this.sonMoveSpeed,Math.sin(_loc4_) * this.sonMoveSpeed);
            _loc6_.playAni(71);
            _loc6_.setVelocity(_loc1_.x / 3,_loc1_.y / 3);
            _loc7_--;
         }
         _loc5_ = 0;
         while(_loc5_ < this.removeBuffIdsBack.length)
         {
            _loc3_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeBuffIdsBack[0]);
            if(_loc3_)
            {
               BuffModelManager.getIns().del(_loc3_);
            }
            _loc5_++;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:int = 0;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc3_:Vec2 = null;
         super.addSon(param1);
         param1.isHide = true;
         if(param1.userVo.configVo.id == checkMonsterId)
         {
            MonsterEntity(param1).isUnbeatable = true;
            _loc3_ = this._moveSpeeds.shift();
            sons1.push({
               "man":param1,
               "moveSpeed":_loc3_,
               "startPos":this._startPos.shift()
            });
            MonsterEntity(param1).setVelocity(_loc3_.x / 3,_loc3_.y / 3);
         }
         else if(param1.userVo.configVo.id == this.skill2MonsterId)
         {
            _son2 = param1 as PlayerEntity;
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect4_1")
         {
            this._effect4_1 = _loc14_;
            this.currPath = this.paths[param1];
            this.currPathInd = 0;
         }
         return _loc14_;
      }
      
      override public function destory() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MonsterEntity = null;
         super.destory();
         _loc2_ = 0;
         while(_loc2_ < this.sons1.length)
         {
            if(this.sons1[_loc2_])
            {
               _loc1_ = this.sons1[_loc2_].man;
               _loc1_.destory();
            }
            _loc2_++;
         }
         this.sons1.length = 0;
         if(_son2)
         {
            _son2.goToDie();
            _son2 = null;
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
   }
}

