package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   
   public class E3416 extends E3415
   {
      
      public function E3416()
      {
         super();
         this._eff2EndPos = new Vector2D(1078,288);
      }
      
      override protected function resetDir(param1:int) : void
      {
         if(param1 == 71)
         {
            updateDirection(-1);
         }
         else if(param1 == 72)
         {
         }
      }
   }
}

