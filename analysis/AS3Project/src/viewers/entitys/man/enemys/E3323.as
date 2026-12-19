package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3323 extends MonsterEntity
   {
      
      private var _effect3_1:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect3_2:SkillEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _eff4:Boolean;
      
      public function E3323()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         if(_effect3_1 && _effect3_1.deleted)
         {
            _loc3_ = _skillConfigVo3.clone();
            _loc3_.shootTime = -1;
            _loc3_.x = _loc3_.y = 0;
            _loc3_.arrow = 0;
            addSKillEntity("effect3_2",_loc3_,_effect3_1.position,false,this.userVo.campId);
            _effect3_1 = null;
         }
         else if(_effect3_2 && _effect3_2.deleted)
         {
            _loc2_ = _effect3_2.position;
            if(_loc2_.x < this.screenRange.x + 100)
            {
               _loc2_.x = this.screenRange.x + 100;
            }
            else if(_loc2_.x > this.screenRange.x + this.screenRange.width - 100)
            {
               _loc2_.x = this.screenRange.x + this.screenRange.width - 100;
            }
            _loc2_.y -= 50;
            if(_loc2_.y < 50)
            {
               _loc2_.y = 50;
            }
            this.bodyPosition.setxy(_loc2_.x,_loc2_.y);
            toIdle();
            _effect3_2 = null;
            this.isUnbeatable = false;
         }
         if(currentActionState == 74)
         {
            if(nowAnimation && nowAnimation.currentFrame > 9)
            {
               addEff4();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         var _loc16_:Number = NaN;
         if(param1 == "effect3_1")
         {
            param2 = param2.clone();
            _loc17_ = this.userVo.getHatredEntity();
            if(_loc17_)
            {
               _loc15_ = _loc17_.position.subtract(this.position);
               _loc16_ = param2.shootSpeedX;
               param2.shootSpeedX = Math.abs(Math.cos(_loc15_.angle) * _loc16_);
               param2.shootSpeedY = Math.sin(_loc15_.angle) * _loc16_;
            }
            this.isUnbeatable = true;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect3_1")
         {
            _effect3_1 = _loc14_;
            _effect3_1.body.shapes.at(0).filter.collisionGroup = 128;
         }
         else if(param1 == "effect3_2")
         {
            _effect3_2 = _loc14_;
            _effect3_2.body.shapes.at(0).filter.collisionGroup = 128;
         }
         return _loc14_;
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         _eff4 = false;
         super.skill4();
      }
      
      private function addEff4() : void
      {
         var _loc7_:int = 0;
         var _loc6_:SkillConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(_eff4)
         {
            return;
         }
         _eff4 = true;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         var _loc2_:int = 8;
         var _loc3_:int = 45;
         var _loc8_:int = Math.random() * 90;
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc6_ = _skillConfigVo4.clone();
            _loc4_ = _loc6_.shootSpeedX;
            _loc5_ = _loc8_ * 3.141592653589793 / 180;
            _loc6_.shootSpeedX = Math.cos(_loc5_) * _loc4_;
            _loc6_.shootSpeedY = Math.sin(_loc5_) * _loc4_;
            _loc1_ = addSKillEntity(_loc6_.assetLink[0],_loc6_,this.position.clone(),true,this.userVo.campId);
            _loc8_ += _loc3_;
            _loc1_.updateDirection(1);
            _loc7_++;
         }
      }
   }
}

