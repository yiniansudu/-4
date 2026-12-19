package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.ArrowSkill3;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3713 extends MonsterEntity
   {
      
      private var isAtk1Move:Boolean;
      
      private var effect3Pos:Array;
      
      private var dirs:Array;
      
      private var _check31:PlayerEntity;
      
      private var _check31Pos:Array = [359,311,263,215];
      
      private var _eff4Pos:Array;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVoa3:SkillConfigVO;
      
      private var isEff5:Boolean;
      
      private var eff5Buff:Boolean;
      
      private var buff_reduce_hpTotal:Number;
      
      private var isChangeReduce:Boolean;
      
      private var buff_reduce_hpPer:Number;
      
      private var eff1Buff:Boolean;
      
      public function E3713()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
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
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(currentActionState == 41 && _nowAnimation && _nowAnimation.currentFrame >= 13)
         {
            if(!this.isAtk1Move)
            {
               this.isAtk1Move = true;
               _loc4_ = this.getPlayer();
               if(_loc4_)
               {
                  _loc3_ = _loc4_.position.clone();
                  _loc3_.y -= 60;
                  if(this.body)
                  {
                     this.body.position = new Vec2(_loc3_.x,_loc3_.y);
                  }
               }
            }
         }
         if(_check31 && _nowAnimation && _nowAnimation.currentFrame >= 31)
         {
            if(_check31Pos.length > 0)
            {
               _check31Pos;
               if(_check31 && _check31.body)
               {
                  if(!eff1Buff)
                  {
                     eff1Buff = true;
                     BuffModelManager.getIns().createBuff([2013601],null,1,_check31.userVo);
                  }
                  _loc5_ = this.position.x + _check31Pos.shift() * this._direction;
                  if(this._direction == 1)
                  {
                     if(_check31.body.position.x >= _loc5_)
                     {
                        _check31.body.position.x = _loc5_;
                     }
                  }
                  else if(this._direction == -1)
                  {
                     if(_check31.body.position.x <= _loc5_)
                     {
                        _check31.body.position.x = _loc5_;
                     }
                  }
               }
            }
            else
            {
               _check31 = null;
            }
         }
         if(this.isEff5 && this.currentActionState == 75 && !eff5Buff)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 30)
            {
               BuffModelManager.getIns().createBuff([15001801],null,1,this.userVo);
               eff5Buff = true;
            }
         }
         if(this.isEff5 && this.currentActionState != 75)
         {
            this.isEff5 = false;
            isReadyCanAI = true;
         }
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
      
      override public function toAttack(param1:int) : void
      {
         _check31 = null;
         _check31Pos = [359,295,230,170];
         _eff4Pos = [75,250,425,600,775,950,1125];
         this.isAtk1Move = false;
         this.eff1Buff = false;
         effect3Pos = [this.screenRange.x,this.screenRange.x + this.screenRange.width];
         dirs = [1,-1];
         super.toAttack(param1);
      }
      
      override public function attack(param1:int = 41) : void
      {
         var _loc2_:int = 0;
         super.attack(param1);
         if(currentActionState == 43)
         {
            this._skillConfigVoa3 = skillConfigVo;
            _eff4Pos.reverse();
            _loc2_ = 0;
            while(_loc2_ < _eff4Pos.length)
            {
               GameFrame.juggler.delayCall(addatt341,(13 + _loc2_ * 9) * 33,_eff4Pos[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      private function addatt341(param1:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x = param1;
         _loc3_.y = 100;
         if(_loc3_.x < 0 || _loc3_.x > this.screenRange.x + this.screenRange.width)
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity(this._skillConfigVoa3.assetLink[0],this._skillConfigVoa3,_loc3_,true,this.userVo.campId,1,2,2,-1,SkillArrowGround,1,false);
         _loc2_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc2_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override protected function skill4() : void
      {
         var _loc1_:int = 0;
         super.skill4();
         this._skillConfigVo4 = skillConfigVo;
         _loc1_ = 0;
         while(_loc1_ < _eff4Pos.length)
         {
            GameFrame.juggler.delayCall(addeff41,(13 + _loc1_ * 9) * 33,_eff4Pos[_loc1_] * 1);
            _loc1_++;
         }
      }
      
      private function addeff41(param1:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x = param1;
         _loc3_.y = 100;
         if(_loc3_.x < 0 || _loc3_.x > this.screenRange.x + this.screenRange.width)
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity(this._skillConfigVo4.assetLink[0],this._skillConfigVo4,_loc3_,true,this.userVo.campId,1,2,2,-1,SkillArrowGround,1,false);
         _loc2_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc2_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            this.isEff5 = true;
            this.eff5Buff = false;
            toAttack(75);
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:SkillConfigVO = param2;
         if(param1 == "effect3_3")
         {
            param10 = ArrowSkill3;
            param11 = dirs.shift();
            param3.x = effect3Pos.shift();
            param2 = param2.clone();
            param2.shootSpeedX *= param11;
            param11 = 1;
            param4 = true;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect3_3")
         {
            if(effect3Pos.length > 0)
            {
               addSKillEntity(param1,_loc15_,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
            }
         }
         return _loc14_;
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         if(currentActionState == 71)
         {
            _check31 = param1;
         }
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 75)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
   }
}

