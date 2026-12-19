package viewers.entitys.others
{
   import flash.display.BitmapData;
   import viewers.entitys.Entity;
   
   public class BEntity extends Entity
   {
      
      private var bd:BitmapData;
      
      private var assetLink:String;
      
      public function BEntity()
      {
         super();
      }
      
      override public function updateDisplay() : void
      {
         super.updateDisplay();
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
         display.rotation = _body.rotation * 180 / 3.141592653589793 % 360;
      }
   }
}

