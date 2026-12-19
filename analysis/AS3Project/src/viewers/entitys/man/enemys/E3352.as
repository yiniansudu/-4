package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3352 extends MonsterEntity
   {
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect1_1:SkillEntity;
      
      public function E3352()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         if(_effect1_1 && _effect1_1.deleted)
         {
            _loc2_ = _effect1_1.position;
            if(_loc2_.x < 50)
            {
               _loc2_.x = 50;
            }
            else if(_loc2_.x > this.screenRange.x + this.screenRange.width - 100)
            {
               _loc2_.x = this.screenRange.x + this.screenRange.width - 100;
            }
            this.bodyPosition.setxy(_loc2_.x,_loc2_.y - 50);
            _effect1_1 = null;
            this.isUnbeatable = false;
            toIdle();
         }
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20 && _canZ1 == false)
            {
               _canZ1 = true;
               addEff21();
            }
            else if(nowAnimation && nowAnimation.currentFrame >= 37 && _canZ2 == false)
            {
               _canZ2 = true;
               addEff21();
            }
         }
         else if(currentActionState == 73)
         {
         }
      }
      
      private function addEff21() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         if(this.userVo.getHatredEntity())
         {
            _loc1_ = this.userVo.getHatredEntity().position.clone();
            if(_canZ2)
            {
               _loc1_.x += 200;
            }
            else
            {
               _loc1_.x -= 200;
            }
         }
         addSKillEntity("effect2_2",this._skillConfigVo2,_loc1_,true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         _canZ1 = false;
         _canZ2 = false;
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
         GameFrame.juggler.delayCall(addEff31,462);
         GameFrame.juggler.delayCall(addEff31,1353);
         GameFrame.juggler.delayCall(addEff31,2244);
      }
      
      private function addEff31() : void
      {
         var _loc3_:Vector2D = null;
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc1_:Vector2D = new Vector2D();
         if(this.userVo.getHatredEntity())
         {
            _loc1_ = this.userVo.getHatredEntity().position.clone();
            _loc3_ = _loc1_.subtract(_loc5_);
            _loc4_.shootSpeedY = Math.sin(_loc3_.angle) * _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.abs(Math.cos(_loc3_.angle) * _loc4_.shootSpeedX);
         }
         var _loc2_:SkillEntity = addSKillEntity("effect3_1",_loc4_,_loc5_,true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         var _loc16_:Number = NaN;
         if(param1 == "effect1_1")
         {
            param8 = param7 = 100;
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
         if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = 128;
            _effect1_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         }
         return _loc14_;
      }
   }
}

