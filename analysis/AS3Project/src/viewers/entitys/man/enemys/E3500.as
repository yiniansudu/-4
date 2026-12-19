package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3500 extends MonsterEntity
   {
      
      public function E3500()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(toAttack1,5000);
      }
      
      private function toAttack1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = this.manConfigVo.skills["attack1"];
         _loc4_ = _loc4_.clone();
         var _loc3_:PlayerEntity = this.getHatredEntity();
         var _loc5_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc3_)
         {
            _loc5_ = _loc3_.position.clone();
         }
         var _loc2_:Vector2D = _loc5_.subtract(new Vector2D(this.position.x - this.direction * _loc4_.x,this.position.y + _loc4_.y));
         _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         var _loc1_:SkillEntity = addSKillEntity(_loc4_.assetLink[0],_loc4_,this.position,true,this.userVo.campId);
         if(!_loc1_)
         {
            return;
         }
         _loc1_.updateDirection(1);
         goToDie();
      }
   }
}

