package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.filters.ColorMatrixFilter;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3271 extends MonsterEntity
   {
      
      private var grayFilter:ColorMatrixFilter = new ColorMatrixFilter([0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0,0,0,1,0]);
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_2:SkillEntity;
      
      private var _effect3_1:SkillEntity;
      
      private var _skill3:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3271()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _skill3 = false;
         super.toAttack(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 72)
         {
            this.display.filters = [grayFilter];
         }
         super.onAnimationPlayComplete();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 74)
         {
            if(_nowAnimation.currentFrame >= 11)
            {
               addEffect4_1();
            }
         }
         else if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 24)
            {
               addeffect3_1();
            }
         }
         if(_effect4_1 && _effect4_1.deleted == false)
         {
            this.bodyPosition.x = _effect4_1.position.x;
            updateDisplay();
         }
         if(_effect4_2 && _effect4_2.deleted == false)
         {
            _effect4_2.position.x = this.bodyPosition.x;
         }
      }
      
      private function addeffect3_1() : void
      {
         if(_skill3)
         {
            return;
         }
         _skill3 = true;
         if(!_skillConfigVo3)
         {
            return;
         }
         var _loc1_:Vector2D = this.position.clone();
         _loc1_.x += this.direction * 226;
         _effect3_1 = addSKillEntity("effect3_1",_skillConfigVo3,_loc1_,true,this.userVo.campId);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 15)
         {
            if(this.display)
            {
               this.display.filters = null;
            }
         }
      }
      
      protected function addEffect4_1() : void
      {
         if(_effect4_1)
         {
            return;
         }
         if(_effect4_1)
         {
            _effect4_1.destory();
         }
         if(_effect4_2)
         {
            _effect4_2.destory();
         }
         _effect4_1 = null;
         _effect4_2 = null;
         var _loc4_:SkillConfigVO = skillConfigVo;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 100;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(_loc3_.x > this.position.x)
            {
               _loc3_.x -= 100;
            }
            else
            {
               _loc3_.x += 100;
            }
         }
         if(_loc3_.x > screenRange.x + screenRange.width - 50)
         {
            _loc3_.x = screenRange.x + screenRange.width - 50;
         }
         if(_loc3_.x < screenRange.x + 50)
         {
            _loc3_.x = screenRange.x + 50;
         }
         var _loc1_:Vector2D = _loc3_.subtract(this.position);
         _loc4_.shootSpeedX = Math.abs(_loc1_.x) / (_loc4_.shootTime / 1000) / 3;
         _effect4_1 = addSKillEntity("effect4_1",_loc4_,this.position.clone(),false,this.userVo.campId);
         _effect4_1.body.shapes.at(0).filter.collisionGroup = 128;
         _effect4_1.display.filters = this.display.filters;
         _loc4_ = _loc4_.clone();
         _loc4_.shootSpeedX = 0;
         _loc4_.shootSpeedY = 0;
         _loc4_.gravity = 0;
         _effect4_2 = addSKillEntity("effect4_2",_loc4_,this.position.clone(),false,0);
         _effect4_2.display.filters = this.display.filters;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         var _loc1_:SkillConfigVO = skillConfigVo;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _loc1_;
         }
      }
      
      override protected function skill4() : void
      {
         _effect4_1 = null;
         _effect4_2 = null;
         super.skill4();
      }
   }
}

