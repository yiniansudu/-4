package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3336 extends MonsterEntity
   {
      
      private var _eff1:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      public function E3336()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff1 = false;
         super.toAttack(param1);
      }
      
      override public function canCollide() : Boolean
      {
         if(isReadyCanAI == false)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(currentActionState == 71)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 14)
            {
               addeff1();
            }
         }
         else if(currentActionState == 74)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 25)
            {
               this.display.visible = false;
            }
         }
         if(_sons.length > 0)
         {
            _loc2_ = 0;
            _loc3_ = 0;
            while(_loc3_ < _sons.length)
            {
               if(_sons[_loc3_].isDie)
               {
                  _loc2_++;
               }
               _loc3_++;
            }
            if(_loc2_ == _sons.length)
            {
               _sons.length = 0;
               toIdle();
               this.display.visible = true;
               this.isReadyCanAI = true;
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeff1() : void
      {
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(_eff1)
         {
            return;
         }
         _eff1 = true;
         var _loc6_:Number = 160;
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            _loc4_ = skillConfigVo.clone();
            _loc2_ = _loc4_.shootSpeedX;
            _loc3_ = _loc6_ * 3.141592653589793 / 180;
            _loc4_.shootSpeedX = Math.cos(_loc3_) * _loc2_;
            _loc4_.shootSpeedY = Math.sin(_loc3_) * _loc2_;
            _loc1_ = addSKillEntity(_loc4_.assetLink[0],_loc4_,this.position.clone(),true,this.userVo.campId,1,2,2,-1);
            _loc6_ += 44;
            _loc1_.updateDirection(1);
            _loc5_++;
         }
      }
      
      override protected function skill2() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 334;
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         var _loc2_:int = 334;
         GameFrame.juggler.delayCall(addeff2,_loc2_);
         _loc2_ += 334;
         GameFrame.juggler.delayCall(addeff2,_loc2_);
         _loc2_ += 334;
         GameFrame.juggler.delayCall(addeff2,_loc2_);
         _loc2_ += 334;
         GameFrame.juggler.delayCall(addeff2,_loc2_);
         _loc2_ += 334;
         GameFrame.juggler.delayCall(addeff2,_loc2_);
         _loc2_ += 334;
         GameFrame.juggler.delayCall(addeff2,_loc2_);
      }
      
      private function addeff2() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc1_:SkillEntity = addSKillEntity(_skillConfigVo2.assetLink[0],_skillConfigVo2,this.position.clone(),true,this.userVo.campId);
         var _loc2_:int = BattleModelManager.getIns().getRandom() > 0.5 ? 1 : -1;
         _loc1_.updateDirection(_loc2_);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         this.isReadyCanAI = false;
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _sons.push(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:int = this.position.x;
         if(_loc2_ + 250 > this.screenRange.x + this.screenRange.width - 50)
         {
            _loc2_ = this.screenRange.x + this.screenRange.width - 50 - 250;
         }
         else if(_loc2_ - 250 < this.screenRange.x + 50)
         {
            _loc2_ = this.screenRange.x + 50 + 250;
         }
         var _loc3_:int = this.position.x - _loc2_;
         if(param1.summonCoord)
         {
            param1.summonCoord.x = -160 - _loc3_;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = -80 - _loc3_;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = -_loc3_;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 80 - _loc3_;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 160 - _loc3_;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 220 - _loc3_;
         }
         super.checkZhaoHuan(param1);
      }
   }
}

