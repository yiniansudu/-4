package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3091 extends MonsterEntity
   {
      
      private var _effect4_1:SkillEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3091()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect4_1 && _effect4_1.deleted == false)
         {
            this.bodyPosition.x = _effect4_1.position.x;
            updateDisplay();
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(_actionState == 74)
         {
            if(!_skillConfigVo4)
            {
               _skillConfigVo4 = skillConfigVo.clone();
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(_effect4_1)
         {
            _effect4_1.destory();
         }
         _effect4_1 = null;
         GameFrame.juggler.delayCall(addEffect4_1,495);
      }
      
      private function addEffect4_1() : void
      {
         var _loc4_:SkillConfigVO = _skillConfigVo4;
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
         _effect4_1 = addSKillEntity("effect4_1",_loc4_,this.position.clone(),false,this.userVo.campId);
         _effect4_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
   }
}

