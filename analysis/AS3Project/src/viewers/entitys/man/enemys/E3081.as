package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3081 extends MonsterEntity
   {
      
      private var _par:Entity;
      
      public function E3081()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this._isHide = true;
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
         if(_par)
         {
            if(_par.isDie || _par.deleted)
            {
               goToDie();
               _par = null;
            }
         }
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         if(param1.x == 0)
         {
            setVelocity(userVo.walkSpeed * direction,0);
         }
         super.onShootByVel(param1);
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         _par = param1;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,24000);
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
         _nowAnimation.loop = true;
         skillConfigVo.back = true;
      }
      
      override protected function removeAI() : void
      {
         if(_AI)
         {
            _AI.clear();
         }
         _AI = null;
      }
   }
}

