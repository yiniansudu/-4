package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000500 extends PetEntity
   {
      
      private var shootSpeedX:int = 0;
      
      private var _effect1_2:SkillEntity;
      
      private var _effect1_1:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function P2000500()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 71)
         {
            this._buff_ba_ti = true;
            if(nowAnimation && nowAnimation.currentFrame >= 5)
            {
               addEff1_2();
            }
         }
         if(_effect1_2 && _effect1_2.deleted)
         {
            addEff1_1();
         }
         if(_effect1_1 && _effect1_1.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect1_1.position.x,_effect1_1.position.y - 40);
            }
            _effect1_2 = null;
            _effect1_1 = null;
            toIdle();
         }
         super.advanceTime(param1);
      }
      
      private function addEff1_1() : void
      {
         if(_effect1_1)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo1.clone();
         _loc1_.shootTime = -1;
         _effect1_1 = addSKillEntity("effect1_1",_loc1_,_effect1_2.position.clone(),false,this.userVo.campId);
      }
      
      private function addEff1_2() : void
      {
         if(_effect1_2)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo1.clone();
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 100;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(_loc3_.x > this.position.x)
            {
               _loc3_.x -= 50;
            }
            else
            {
               _loc3_.x += 50;
            }
         }
         var _loc1_:Vector2D = _loc3_.subtract(new Vector2D(this.position.x,this.position.y - 60));
         _loc4_.shootSpeedX = Math.abs(Math.cos(_loc1_.angle) * _skillConfigVo1.shootSpeedX);
         _loc4_.shootSpeedY = Math.sin(_loc1_.angle) * _skillConfigVo1.shootSpeedX;
         _loc4_.shootTime = Math.abs(_loc1_.x) / (_loc4_.shootSpeedX / 1000) / 3;
         if(_loc4_.shootTime < 33 || isNaN(_loc4_.shootTime))
         {
            _loc4_.shootTime = 33;
         }
         _effect1_2 = addSKillEntity("effect1_2",_loc4_,new Vector2D(this.position.x,this.position.y - 60),true,this.userVo.campId);
         _effect1_2.body.shapes.at(0).filter.collisionGroup = 128;
         _effect1_2.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
      }
      
      override protected function onBeginSkil() : void
      {
         _effect1_2 = null;
         _effect1_1 = null;
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect1_2")
         {
            param7 = 80;
            param8 = 70;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 71)
         {
            _buff_ba_ti = false;
         }
         super.onAnimationPlayComplete();
      }
   }
}

