package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3820 extends MonsterEntity
   {
      
      private var sonPosOffsets:Array;
      
      private var sonIds:Array;
      
      private var sons4:Vector.<Entity> = new Vector.<Entity>();
      
      private var bleedBySonKill:Number;
      
      private var sonTotal:int = 5;
      
      private var checkBuffId:int;
      
      private var boneLayers:Array = [];
      
      private var currBoneLayers:Array;
      
      private var ef_hurtStandBone:Bone;
      
      private var _delay:DelayedCall;
      
      private var skill3_hudunSkillId:Number;
      
      private var skill3_checkBuffId:Number;
      
      private var skill3_hudunAddHp:Array;
      
      private var skill1_addHpArr:Array;
      
      private var beginCheckBuff:Boolean;
      
      private var currHuDunBuffTime:int;
      
      private var buff_reduce_hpTotal:Number;
      
      private var isChangeReduce:Boolean;
      
      private var buff_reduce_hpPer:Number;
      
      private var currBoneData:Array;
      
      private var skill4_removeBuffIds:Array;
      
      private var skill3_hudunAddBuffIds:Array;
      
      public function E3820()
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
         var _loc1_:Bone = null;
         var _loc2_:int = 0;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = this._armature.getBone("ef_hurtStand");
            if(_loc1_)
            {
               _loc1_.visible = false;
               ef_hurtStandBone = _loc1_;
            }
            _loc2_ = 0;
            while(_loc2_ < this.boneLayers.length)
            {
               this._armature.getBone(this.boneLayers[_loc2_][0]).visible = false;
               _loc2_++;
            }
         }
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         if(ef_hurtStandBone)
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
      
      override public function onCreateAfter() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.onCreateAfter();
         this.sonPosOffsets = [new Vector2D(0,0),new Vector2D(0,0)];
         this.sonIds = [3821,3822];
         this.bleedBySonKill = 0.1;
         this.boneLayers = [];
         this.skill4_removeBuffIds = [];
         this.skill3_hudunAddBuffIds = [];
         if(this.userVo.configVo.param2)
         {
            this.bleedBySonKill = this.userVo.configVo.param2.bleedBySonKill || this.bleedBySonKill;
            _loc1_ = this.userVo.configVo.param2.skill4.sonPosOffset;
            if(_loc1_)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc1_.length)
               {
                  this.sonPosOffsets[_loc3_].x = _loc1_[_loc3_][0];
                  this.sonPosOffsets[_loc3_].y = _loc1_[_loc3_][1];
                  _loc3_++;
               }
            }
            this.sonIds = this.userVo.configVo.param2.skill4.summonMonster;
            this.sonTotal = this.userVo.configVo.param2.skill4.summonMonsterNum;
            this.skill4_removeBuffIds = this.userVo.configVo.param2.skill4.removeBuffIds;
            this.checkBuffId = this.userVo.configVo.param2.checkBuffId;
            this.boneLayers = this.userVo.configVo.param2.skill1.boneLayers;
            this.skill1_addHpArr = this.userVo.configVo.param2.skill1.addHp;
            skill3_checkBuffId = this.userVo.configVo.param2.skill3.checkBuffId;
            skill3_hudunSkillId = this.userVo.configVo.param2.skill3.hudunSkillId;
            skill3_hudunAddHp = this.userVo.configVo.param2.skill3.hudunAddHp;
            skill3_hudunAddBuffIds = this.userVo.configVo.param2.skill3.hudunAddBuffIds;
         }
         this.currBoneLayers = this.boneLayers.concat();
         if(this._armature)
         {
            _loc2_ = 0;
            while(_loc2_ < this.boneLayers.length)
            {
               this._armature.getBone(this.boneLayers[_loc2_][0]).visible = false;
               _loc2_++;
            }
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function showBone(param1:String) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.boneLayers.length)
         {
            this._armature.getBone(this.boneLayers[_loc2_][0]).visible = false;
            _loc2_++;
         }
         this._armature.getBone(param1).visible = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         this.checkMonster();
         if(this.currHuDunBuffTime > 0)
         {
            this.currHuDunBuffTime -= param1;
         }
         this.checkHuDunBuff();
         if(this.buff_reduce_hpTotal <= -this.userVo.buff_reduce_hpTotal && !isChangeReduce)
         {
            isChangeReduce = true;
            this.userVo.buff_reduce_hpPer = buff_reduce_hpPer;
         }
         if(this.chengMoCount + this.yunXianCount >= 3)
         {
            _loc2_ = 27001301;
            BuffModelManager.getIns().createBuff([_loc2_],null,1,this.userVo);
            this.chengMoCount = this.yunXianCount = 0;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         SimpleTextLog.getIns().log2("onFrameEvent" + param1.frameLabel);
         if(param1.frameLabel == "addBuff3")
         {
            this.beginCheckBuff = true;
            this.currHuDunBuffTime = BuffModelManager.getIns().getBuffById(this.skill3_checkBuffId).time - 600;
            SimpleTextLog.getIns().log2("this.currHuDunBuffTime=" + this.currHuDunBuffTime);
            this.currHuDunBuffTime;
         }
         else if(param1.frameLabel == "effect4_addSon")
         {
            _loc3_ = 0;
            while(_loc3_ < this.sonIds.length)
            {
               _loc2_ = this.position.clone();
               _loc2_.x = this.screenRange.x + 100 + (this.screenRange.width - 200) * Math.random();
               _loc2_.y += this.sonPosOffsets[_loc3_].y;
               this.addeffect4son(this.sonIds[_loc3_],_loc2_);
               _loc3_++;
            }
         }
         else if(param1.frameLabel == "effect1_checkBuff")
         {
            this.effect1_checkBuff();
         }
      }
      
      private function effect1_checkBuff() : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         if(getPlayer1())
         {
            _loc4_ = getPlayer1().entitieId;
         }
         else if(getPlayer2())
         {
            _loc4_ = getPlayer2().entitieId;
         }
         var _loc3_:BuffVO = BuffModelManager.getIns().getManBuffById(_loc4_,this.checkBuffId);
         if(_loc3_)
         {
            _loc2_ = 1;
            if(_loc3_.children && _loc3_.children.length > 0)
            {
               _loc2_ += _loc3_.children.length;
            }
            _loc1_ = _loc2_ * (this.userVo.hpMax - this.userVo.hp) * this.skill1_addHpArr[0];
            this.userVo.updateHP(_loc1_,true);
            BuffModelManager.getIns().del(_loc3_);
         }
      }
      
      override protected function skill1() : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffVO = null;
         var _loc1_:Array = null;
         super.skill1();
         if(this.currBoneData)
         {
            _loc3_ = 0;
            while(_loc3_ < this.currBoneData[1].length)
            {
               _loc2_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.currBoneData[1][_loc3_]);
               if(_loc2_)
               {
                  BuffModelManager.getIns().del(_loc2_);
               }
               _loc3_++;
            }
         }
         if(this.currBoneLayers.length > 0)
         {
            _loc1_ = this.currBoneLayers.shift();
            this.showBone(_loc1_[0]);
            _loc1_;
            BuffModelManager.getIns().createBuff(_loc1_[1],[],1,this.userVo);
            this.currBoneData = _loc1_;
            if(this.currBoneLayers.length == 0)
            {
               this.currBoneLayers = this.boneLayers.concat();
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
         this.isReadyCanAI = false;
      }
      
      private function addeffect4son(param1:int, param2:Vector2D) : void
      {
         var _loc6_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < 1)
         {
            _loc5_ = new SkillConfigVO();
            _loc5_.summonMonster = param1;
            _loc5_.summonBuff = [];
            _loc5_.summonCoord = new Point();
            _loc4_ = 3.141592653589793 / 180 * _loc3_;
            _loc5_.summonCoord.x = 0;
            _loc5_.summonCoord.y = 0;
            _loc3_ += 60;
            this.createSonMonster(_loc5_,param2);
            _loc6_++;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         sons4.push(param1);
      }
      
      private function checkMonster() : void
      {
         var _loc6_:int = 0;
         var _loc1_:Entity = null;
         var _loc5_:Vector2D = null;
         _loc6_ = 0;
         var _loc3_:int = 0;
         var _loc2_:BuffVO = null;
         _loc6_ = sons4.length - 1;
         while(_loc6_ >= 0)
         {
            if(sons4[_loc6_])
            {
               _loc1_ = sons4[_loc6_];
               if(_loc1_.isDie || _loc1_.deleted)
               {
                  if(sons4.length < sonTotal)
                  {
                     _loc5_ = _loc1_.position.clone();
                     _loc5_.x = this.screenRange.x + 100 + (this.screenRange.width - 200) * Math.random();
                     addeffect4son(_loc1_.userVo.configVo.id,_loc5_);
                  }
                  else
                  {
                     this.toIdle();
                  }
                  sons4[_loc6_] = null;
                  this.userVo.updateHP(this.bleedBySonKill * this.userVo.allhpMax,false);
               }
            }
            _loc6_--;
         }
         var _loc4_:int = 0;
         _loc6_ = sons4.length - 1;
         while(_loc6_ >= 0)
         {
            if(!sons4[_loc6_])
            {
               _loc4_++;
            }
            _loc6_--;
         }
         if(_loc4_ == sonTotal)
         {
            this.isReadyCanAI = true;
            this.toIdle();
            _loc3_ = 0;
            while(_loc3_ < this.skill4_removeBuffIds.length)
            {
               _loc2_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.skill4_removeBuffIds[0]);
               if(_loc2_)
               {
                  BuffModelManager.getIns().del(_loc2_);
               }
               _loc3_++;
            }
            this.sons4.length = 0;
         }
      }
      
      private function checkHuDunBuff() : void
      {
         var _loc4_:BuffVO = null;
         var _loc1_:Number = NaN;
         var _loc6_:SkillConfigVO = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Entity = null;
         var _loc3_:UserVO = null;
         if(this.beginCheckBuff)
         {
            _loc4_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.skill3_checkBuffId);
            if(_loc4_)
            {
               SimpleTextLog.getIns().log2(_loc4_.time,_loc4_.totalTime,this.currHuDunBuffTime);
            }
            if(this.currHuDunBuffTime <= 0)
            {
               this.beginCheckBuff = false;
               _loc1_ = 0;
               if(_loc4_)
               {
                  _loc6_ = SkillModelManager.getIns().getSkillConfigVOByID(this.skill3_hudunSkillId).clone();
                  this.releaseSkc(_loc6_);
                  _loc1_ = _loc4_.hudun[0] / _loc4_.hudun[1] * this.skill3_hudunAddHp[0];
                  _loc5_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_.length)
                  {
                     _loc2_ = _loc5_[_loc7_];
                     if(!(!_loc2_ || _loc2_.isDie))
                     {
                        _loc3_ = _loc2_.userVo;
                        BuffModelManager.getIns().createBuff(skill3_hudunAddBuffIds,[],1,_loc3_);
                     }
                     _loc7_++;
                  }
               }
               _loc1_ += this.skill3_hudunAddHp[1];
               this.userVo.updateHP(_loc1_,true);
            }
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
   }
}

