package viewers.entitys.others
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import viewers.component.AnimationMovieclip;
   
   public class ZhuziQiu extends AnimationMovieclip implements IAnimatable
   {
      
      public function ZhuziQiu(param1:Class, param2:Boolean)
      {
         super(param1,param2);
         GameFrame.juggler.add(this);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         this.y -= 10;
         if(this.y <= 560)
         {
            GameFrame.juggler.remove(this);
            destroy();
         }
      }
   }
}

