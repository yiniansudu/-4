package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import viewers.entitys.prefabs.WTrigger;
   
   public class CatchSpriteOutTrigger extends WTrigger
   {
      
      public function CatchSpriteOutTrigger(param1:ObjectVO)
      {
         super(param1);
         rigid.setSensor(true,1,-1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
   }
}

