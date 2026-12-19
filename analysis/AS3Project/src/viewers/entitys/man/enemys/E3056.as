package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3056 extends MonsterEntity
   {
      
      public function E3056()
      {
         super();
      }
      
      override protected function checkInput() : void
      {
         var _loc1_:Vec2 = null;
         if(_body)
         {
            _loc1_ = _body.velocity.copy();
            if(isDie == false)
            {
               _loc1_.x = maxVelocity.x;
            }
            updateKeyVelocity(_loc1_);
            updateBodyVelocity(_loc1_);
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,72000);
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
         _nowAnimation.loop = true;
         skillConfigVo.back = true;
      }
   }
}

