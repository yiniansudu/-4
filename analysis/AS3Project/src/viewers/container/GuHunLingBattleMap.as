package viewers.container
{
   import com.game.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.events.Event;
   import viewers.component.Cartoon;
   
   public class GuHunLingBattleMap extends BattleMap
   {
      
      private var cartoon1:Bitmap;
      
      private var cartoon2:Bitmap;
      
      private var manhua:Array;
      
      public function GuHunLingBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         if(this.showCartoon)
         {
            new Cartoon(this._levInfo.manhua,null,this.showCartoon_skip,pausep,devLocal_resume);
         }
      }
      
      private function pausep() : void
      {
         pause();
         GameFrame.getCurrentFrame().pause();
      }
      
      private function devLocal_resume() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
   }
}

