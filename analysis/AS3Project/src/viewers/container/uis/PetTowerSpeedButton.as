package viewers.container.uis
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.events.MyEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class PetTowerSpeedButton extends Sprite
   {
      
      private var b1:MovieButton;
      
      private var b2:MovieButton;
      
      public var speed:Number;
      
      private var isPvp:Boolean;
      
      public function PetTowerSpeedButton(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:MovieClip, param5:MovieClip, param6:Number, param7:Boolean = false)
      {
         super();
         x = param2;
         y = param3;
         if(param1)
         {
            param1.addChild(this);
         }
         this.isPvp = param7;
         this.speed = param6;
         b1 = new MovieButton(param4,this.onc1);
         b2 = new MovieButton(param5,this.onc2);
         b2.mc.visible = false;
         this.addChild(b1.mc);
         this.addChild(b2.mc);
      }
      
      public function Click() : void
      {
         this.onc1(null);
      }
      
      private function onc1(param1:Object) : void
      {
         GameFrame.getCurrentFrame().SetFrameRate(this.speed);
         this.b1.mc.visible = false;
         this.b2.mc.visible = true;
         this.dispatchEvent(new MyEvent("speedup_open",{"speed":this.speed},true));
      }
      
      private function onc2(param1:Object) : void
      {
         GameFrame.getCurrentFrame().SetFrameRate(0);
         this.b1.mc.visible = true;
         this.b2.mc.visible = false;
         this.dispatchEvent(new Event("speedup_close",true));
      }
      
      public function hide() : void
      {
         this.b1.mc.visible = true;
         this.b2.mc.visible = false;
      }
   }
}

