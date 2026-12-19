package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class TongmingFuban extends WTrigger
   {
      
      private var appearCd:int;
      
      private var moveNames:Array;
      
      public function TongmingFuban(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.moveNames = this.triggerNames.concat();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.appearCd > 0)
         {
            this.appearCd -= param1;
            if(this.appearCd <= 0)
            {
               this.PlayAni(this.objvo.properties["defaultAnimation"]);
            }
         }
      }
      
      override protected function onFacComplete() : void
      {
         super.onFacComplete();
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:WTrigger = null;
         super.onFrameEvent(param1);
         SimpleTextLog.getIns().log2("tongming",param1.frameLabel);
         if(param1.frameLabel == this.objvo.properties.creatFloorEvent)
         {
            _loc2_ = Prefab.getObjByName(this.moveNames.shift());
            if(_loc2_)
            {
               _loc2_.triggerBy(this);
            }
            if(this.moveNames.length == 0)
            {
               this.moveNames = this.triggerNames.concat();
            }
         }
         this.appearCd = this.objvo.properties.appearInterval || 5000;
      }
   }
}

