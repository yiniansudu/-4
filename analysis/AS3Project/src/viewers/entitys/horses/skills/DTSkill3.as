package viewers.entitys.horses.skills
{
   import com.game.utils.Vector2D;
   import flash.utils.setTimeout;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class DTSkill3 extends SkillEntity
   {
      
      private var _parentPos:Vector2D;
      
      public var parent:ManEntity;
      
      public function DTSkill3(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      public function get parentPos() : Vector2D
      {
         return _parentPos;
      }
      
      public function set parentPos(param1:Vector2D) : void
      {
         _parentPos = param1;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
      }
      
      override protected function clear() : void
      {
         super.clear();
      }
      
      private function tofly() : void
      {
         var _loc3_:SkillConfigVO = this.skillConfigVo.clone();
         _loc3_.shootSpeedX = 200;
         var _loc4_:Vector2D = this.position.clone();
         var _loc1_:Vector2D = parentPos;
         var _loc2_:Vector2D = _loc1_.subtract(_loc4_);
         _loc3_.shootTime = Math.abs(_loc2_.length) / _loc3_.shootSpeedX * 1000 / 3;
         _loc2_.normalize();
         _loc3_.shootSpeedY = Math.sin(_loc2_.angle) * _loc3_.shootSpeedX;
         _loc3_.shootSpeedX = Math.cos(_loc2_.angle) * _loc3_.shootSpeedX;
         updateDirection(1);
         addSKillEntity("effect3_3",_loc3_,this.position,true,0);
         if(parent)
         {
            setTimeout(parent.userVo.updateHP,_loc3_.shootTime,this.hasDamage,true);
         }
         trace("造成伤害=" + this.hasDamage);
      }
      
      override protected function shootEnd() : void
      {
         tofly();
         super.shootEnd();
      }
   }
}

