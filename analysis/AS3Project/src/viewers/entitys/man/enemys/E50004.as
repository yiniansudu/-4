package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E50004 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E50004()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect2_1 && _effect2_1.deleted == false)
         {
            this.bodyPosition.x = _effect2_1.position.x;
            updateDisplay();
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(_actionState == 72)
         {
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = skillConfigVo.clone();
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         GameFrame.juggler.delayCall(addEffect2_1,495);
      }
      
      private function addEffect2_1() : void
      {
         if(this.isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo2;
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
         var _loc1_:Vector2D = _loc3_.subtract(this.position);
         _loc4_.shootSpeedX = Math.abs(_loc1_.x) / (_loc4_.shootTime / 1000) / 3;
         _effect2_1 = addSKillEntity("effect2_1",_loc4_,this.position.clone(),false,this.userVo.campId);
         _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
   }
}

