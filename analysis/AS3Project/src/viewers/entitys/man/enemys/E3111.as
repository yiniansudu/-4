package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3111 extends MonsterEntity
   {
      
      public function E3111()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,7000);
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc3_:Vector2D = null;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc6_:SkillConfigVO = null;
         var _loc7_:Number = NaN;
         var _loc4_:SkillEntity = null;
         if(isKillBySelf)
         {
            _loc5_ = new Array(6);
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               _loc2_ = this.position.clone();
               _loc6_ = param1.clone();
               _loc7_ = 180 + 36 * _loc8_;
               _loc7_ = _loc7_ / 180 * 3.141592653589793;
               _loc3_ = _loc2_;
               _loc3_.x += Math.cos(_loc7_) * 50;
               _loc3_.y += Math.sin(_loc7_) * 50;
               _loc6_.shootSpeedX = this.direction * param1.shootSpeedX * Math.cos(_loc7_);
               _loc6_.shootSpeedY = param1.shootSpeedX * Math.sin(_loc7_);
               _loc4_ = this.addSKillEntity("arrow1",_loc6_,_loc3_,true,this.userVo.campId);
               _loc8_++;
            }
         }
      }
   }
}

