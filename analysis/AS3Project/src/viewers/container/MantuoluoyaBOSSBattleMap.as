package viewers.container
{
   import com.game.engine.core.GameFrame;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   
   public class MantuoluoyaBOSSBattleMap extends BattleMap
   {
      
      private var _ready:Boolean;
      
      public function MantuoluoyaBOSSBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         this._ready = false;
         GameFrame.juggler.delayCall(this.toReady,3500);
      }
      
      private function toReady() : void
      {
         this._ready = true;
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(!this._ready)
         {
            return;
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(!this._ready)
         {
            return;
         }
         super.onKeyUp(param1);
      }
   }
}

