package viewers.container.teamhorse
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import flash.display.MovieClip;
   import models.vo.HorseVO;
   
   public class HorseXPProgress implements IAnimatable
   {
      
      private var uvo:HorseVO;
      
      private var mc:MovieClip;
      
      private var lastPer:Number;
      
      public function HorseXPProgress(param1:HorseVO, param2:MovieClip)
      {
         super();
         this.mc = param2;
         this.uvo = param1;
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = (uvo.fatigueMax - uvo.fatigue) / uvo.fatigueMax;
         mc.scaleX = _loc2_;
         if(_loc2_ <= 0)
         {
            if(GameFrame.juggler)
            {
               GameFrame.juggler.remove(this);
            }
         }
      }
   }
}

