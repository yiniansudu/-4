package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3080 extends MonsterEntity
   {
      
      private var _par:Entity;
      
      public function E3080()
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
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         _par = param1;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,12000);
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
         _nowAnimation.loop = true;
         skillConfigVo.back = true;
      }
   }
}

