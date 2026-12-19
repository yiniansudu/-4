package viewers.entitys.others
{
   public class PlatformHurtEntity extends HurtEntity
   {
      
      private var _endY:Number = 0;
      
      public function PlatformHurtEntity()
      {
         super();
         isUnbeatable = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_endY != 0)
         {
            this.bodyPosition.y = _endY;
            this.position.y = _endY;
            position = this.position;
            return;
         }
         super.advanceTime(param1);
      }
      
      public function stopMove(param1:Number) : void
      {
         _endY = param1;
      }
      
      public function startMove() : void
      {
         _endY = 0;
      }
   }
}

