package modules.utils
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class LoadAction extends Sprite
   {
      
      private var container:Sprite;
      
      private var parent1:Sprite;
      
      private var seat:Point;
      
      private var icon:Bitmap;
      
      public function LoadAction(param1:Bitmap)
      {
         super();
         icon = param1;
         parent1 = param1.parent as Sprite;
         seat = new Point(param1.x,param1.y);
         container = new Sprite();
         container.addChild(param1);
         param1.x = -1 * param1.width / 2;
         param1.y = -1 * param1.height / 2;
         container.x = seat.x + param1.width / 2;
         container.y = seat.y + param1.height / 2;
         parent1.addChild(container);
         this.addEventListener("enterFrame",onLoop);
      }
      
      public function onLoop(param1:Event) : void
      {
         container.rotation += 20;
      }
      
      public function stop() : void
      {
         parent1.addChild(icon);
         this.removeEventListener("enterFrame",onLoop);
         container = null;
         parent1 = null;
         seat = null;
      }
   }
}

