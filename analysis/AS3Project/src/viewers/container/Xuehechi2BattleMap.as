package viewers.container
{
   import com.game.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.events.Event;
   import viewers.component.Cartoon;
   
   public class Xuehechi2BattleMap extends BattleMap
   {
      
      private var cartoon1:Bitmap;
      
      private var cartoon2:Bitmap;
      
      private var manhua:Array;
      
      private var _continueNext:Boolean;
      
      public function Xuehechi2BattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:Array = null;
         super.onMapComplete(param1);
         if(this.showCartoon)
         {
            _loc2_ = this._levInfo.manhua.concat();
            _loc2_.length = 3;
            new Cartoon(_loc2_,null,this.showCartoon_skip,pausep,devLocal_resume);
         }
      }
      
      override public function goInNextScreen() : void
      {
         var _loc1_:Array = null;
         if(this.showCartoon)
         {
            _loc1_ = this._levInfo.manhua.concat();
            _loc1_.splice(1,2);
            if(_loc1_.length <= 1)
            {
               _continueNext = false;
               super.goInNextScreen();
               return;
            }
            new Cartoon(_loc1_,null,showCartoon_skip,pausep,devLocal_resume);
            _continueNext = true;
            return;
         }
         super.goInNextScreen();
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
         if(_continueNext)
         {
            _continueNext = false;
            super.goInNextScreen();
         }
      }
   }
}

