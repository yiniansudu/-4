package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import flash.utils.Dictionary;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3783 extends MonsterEntity
   {
      
      private var skill4Sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var skill5Sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var skill4Time:Number;
      
      private var skill5Time:Number;
      
      private var skill4BuffCount:int;
      
      private var skill5BuffCount:int;
      
      private var speed4:Vec2;
      
      private var flyFrame:int;
      
      private var ef_hurtStandBone:Bone;
      
      private var _delay:DelayedCall;
      
      private var buff_reduce_hpTotal:Number;
      
      private var isChangeReduce:Boolean;
      
      private var buff_reduce_hpPer:Number;
      
      public function E3783()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         GameFrame.juggler.delayCall(addBuff1,33);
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
         super.onNormalTextureReady();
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
      
      override public function canCollide() : Boolean
      {
         if(currentActionState == 74 || currentActionState == 75)
         {
         }
         return super.canCollide();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         this.checkSkill4(param1,this.skill4Sons);
         this.checkSkill5(param1,this.skill5Sons);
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
      
      private function checkSkill4(param1:Number, param2:Vector.<MonsterEntity>) : void
      {
         var _loc6_:Boolean = false;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Entity = null;
         _loc8_ = 0;
         _loc4_ = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         if(param2.length > 0)
         {
            if(isNaN(this.skill4Time))
            {
               this.skill4Time = 0;
            }
            this.skill4Time += param1;
            if(this.skill4Time >= 1000)
            {
               this.skill4Time -= 1000;
               if(this.skill4BuffCount < this.userVo.configVo.param2.skill4.buff1Count)
               {
                  _loc5_ = 0;
                  while(_loc5_ < param2.length)
                  {
                     param2[_loc5_].toAttack(71);
                     _loc5_++;
                  }
                  BuffModelManager.getIns().createBuff(this.userVo.configVo.param2.skill4.buff1Ids,[],1,this.userVo);
                  this.skill4BuffCount++;
               }
               else
               {
                  _loc6_ = true;
               }
            }
            _loc8_ = param2.length - 1;
            while(_loc8_ >= 0)
            {
               _loc4_ = param2[_loc8_];
               if(_loc4_.isDie || _loc4_.deleted)
               {
                  param2.splice(_loc8_,1);
               }
               _loc8_--;
            }
            _loc8_ = param2.length - 1;
            while(_loc8_ >= 0)
            {
               _loc4_ = param2[_loc8_];
               if(_loc4_.userVo.otherData.flayFrame > 0)
               {
                  _loc6_ = true;
               }
               _loc8_--;
            }
            if(_loc6_)
            {
               this.flyChild(param2,this.userVo.configVo.param2.skill4.buff2Ids);
            }
            if(param2.length == 0 && this.currentActionState == 74)
            {
               this.toIdle();
               _loc3_ = this.userVo.configVo.param2.skill4.removeBuffIds || [];
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc3_[_loc7_]);
                  _loc7_++;
               }
               this.skill4Time = NaN;
               this.skill4BuffCount = 0;
            }
         }
      }
      
      private function checkSkill5(param1:Number, param2:Vector.<MonsterEntity>) : void
      {
         var _loc6_:Boolean = false;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Entity = null;
         _loc8_ = 0;
         _loc4_ = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         if(param2.length > 0)
         {
            if(isNaN(this.skill5Time))
            {
               this.skill5Time = 0;
            }
            this.skill5Time += param1;
            if(this.skill5Time >= 1000)
            {
               this.skill5Time -= 1000;
               if(this.skill5BuffCount < this.userVo.configVo.param2.skill5.buff1Count)
               {
                  _loc5_ = 0;
                  while(_loc5_ < param2.length)
                  {
                     param2[_loc5_].toAttack(71);
                     _loc5_++;
                  }
                  BuffModelManager.getIns().createBuff(this.userVo.configVo.param2.skill5.buff1Ids,[],1,this.userVo);
                  this.skill5BuffCount++;
               }
               else
               {
                  _loc6_ = true;
               }
            }
            _loc8_ = param2.length - 1;
            while(_loc8_ >= 0)
            {
               _loc4_ = param2[_loc8_];
               if(_loc4_.isDie || _loc4_.deleted)
               {
                  param2.splice(_loc8_,1);
               }
               _loc8_--;
            }
            _loc8_ = param2.length - 1;
            while(_loc8_ >= 0)
            {
               _loc4_ = param2[_loc8_];
               if(_loc4_.userVo.otherData.flayFrame > 0)
               {
                  _loc6_ = true;
               }
               _loc8_--;
            }
            if(_loc6_)
            {
               this.flyChild(param2,this.userVo.configVo.param2.skill5.buff2Ids);
            }
            if(param2.length == 0 && this.currentActionState == 75)
            {
               this.toIdle();
               this.skill5Time = NaN;
               this.skill5BuffCount = 0;
               _loc3_ = this.userVo.configVo.param2.skill5.removeBuffIds || [];
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc3_[_loc7_]);
                  _loc7_++;
               }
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
      
      override public function setAssets(param1:Dictionary) : void
      {
         super.setAssets(param1);
         this.flyFrame = this.userVo.configVo.param2.skill4.flyFrame || 10;
         this.flyFrame++;
      }
      
      private function flyChild(param1:Vector.<MonsterEntity>, param2:Array) : void
      {
         var _loc10_:int = 0;
         var _loc8_:MonsterEntity = null;
         var _loc7_:Vector2D = null;
         var _loc5_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc3_:Vector2D = null;
         var _loc9_:Vec2 = null;
         _loc10_ = param1.length - 1;
         while(_loc10_ >= 0)
         {
            _loc8_ = param1[_loc10_];
            _loc8_.toAttack(72);
            _loc8_.isUnbeatable = true;
            _loc8_.Enabled = false;
            if(!_loc8_.userVo.otherData.velo)
            {
               _loc7_ = this.position.clone();
               _loc5_ = _loc8_.position;
               _loc7_.y -= 100;
               _loc6_ = _loc7_.subtract(_loc5_);
               _loc4_ = _loc6_.length / ((this.flyFrame - 1) * 0.033);
               _loc6_.normalize();
               _loc3_ = _loc6_.multiply(_loc4_);
               _loc9_ = new Vec2(_loc3_.x / 3,_loc3_.y / 3);
               _loc8_.userVo.otherData.velo = _loc9_.copy();
               _loc8_.setMaxVelx(Math.abs(_loc9_.x));
               _loc8_.userVo.otherData.flayFrame = 10;
               _loc8_.updateBodyVelocityNow(_loc8_.userVo.otherData.velo.copy());
            }
            if(_loc8_.userVo.otherData.flayFrame > 0)
            {
               _loc8_.userVo.otherData.flayFrame--;
               if(_loc8_.userVo.otherData.flayFrame <= 0)
               {
                  _loc8_.updateBodyVelocityNow(Vec2.get());
                  BuffModelManager.getIns().createBuff(param2,[],1,this.userVo);
                  _loc8_.goToDie();
               }
            }
            _loc10_--;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         param1.userVo.otherData = {"flayFrame":0};
         if(this.userVo.configVo.param2.skill4.mid == param1.userVo.charID)
         {
            this.skill4Sons.push(param1);
         }
         if(this.userVo.configVo.param2.skill5.mid == param1.userVo.charID)
         {
            this.skill5Sons.push(param1);
         }
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         super.onCreateUVOAtZhaoHuan(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.checkZhaoHuan(param1);
         if(param1.summonMonster > 0)
         {
            _loc2_ = param1.clone();
            _loc2_.summonCoord = param1.summonCoord.clone();
            if(_loc2_.summonMonster == this.userVo.configVo.param2.skill4.mid)
            {
               _loc2_.summonCoord.setTo(491,-84);
               super.checkZhaoHuan(_loc2_);
            }
            else if(_loc2_.summonMonster == this.userVo.configVo.param2.skill5.mid)
            {
               _loc2_.summonCoord.setTo(491,-34);
               super.checkZhaoHuan(_loc2_);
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

