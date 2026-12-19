package viewers.entitys.others
{
   import nape.callbacks.InteractionCallback;
   import nape.phys.Body;
   
   public class WaterIceEntity extends BattleItemEntity
   {
      
      public function WaterIceEntity()
      {
         _useMan = true;
         super();
      }
      
      override public function canCollide() : Boolean
      {
         return super.canCollide();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         onfDie();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         onfDie();
      }
      
      public function reHp() : void
      {
         _isDie = false;
         reSetHurtNum();
         toIdle();
         _body.shapes.at(0).filter.collisionGroup = 256;
         this.display.visible = true;
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
      }
      
      private function onfDie() : void
      {
         if(!_assetDict || !_body)
         {
            return;
         }
         onDie();
         this.display.visible = false;
      }
      
      override protected function onDie() : void
      {
         if(!_assetDict || !_body)
         {
            return;
         }
         _isDie = true;
         _actionState = 100;
         updateAnimation();
         _body.shapes.at(0).filter.collisionGroup = 0;
      }
   }
}

