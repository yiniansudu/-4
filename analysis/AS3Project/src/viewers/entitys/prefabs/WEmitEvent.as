package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.ywxgame.models.manager.EventManager;
   import models.vo.BodyUserData;
   
   public class WEmitEvent extends WTrigger
   {
      
      public function WEmitEvent(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         EventManager.emit(this.objvo.properties.eventName);
      }
   }
}

