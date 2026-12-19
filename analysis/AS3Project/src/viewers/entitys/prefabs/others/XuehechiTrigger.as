package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.StringUtil;
   import com.ywxgame.models.manager.EventManager;
   import modules.skywars.RigidBody;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class XuehechiTrigger extends WTrigger
   {
      
      private var delayTime:int;
      
      public function XuehechiTrigger(param1:ObjectVO)
      {
         super(param1);
         if(this.objvo.properties.hasOwnProperty("addEventListener"))
         {
            EventManager.on(this.objvo.properties.addEventListener,this.onEvt);
         }
      }
      
      private function onEvt() : void
      {
         this.triggerBy(null);
         EventManager.off(this.objvo.properties.addEventListener,this.onEvt);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.delayTime > 0)
         {
            this.delayTime -= param1;
            if(this.delayTime <= 0)
            {
               this.toTrigger();
            }
         }
      }
      
      override public function triggerBy(param1:Object) : void
      {
         var _loc2_:Number = 0;
         if(this.objvo.properties.delayTime)
         {
            _loc2_ = Number(this.objvo.properties.delayTime);
         }
         if(_loc2_ <= 0)
         {
            toTrigger();
         }
         else
         {
            this.delayTime = _loc2_;
         }
      }
      
      private function toTrigger() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         if(this.objvo.properties.delayDelItems)
         {
            _loc1_ = StringUtil.getSepArray(this.objvo.properties.delayDelItems);
         }
         this.deleteItems(_loc1_ || []);
         this.delBgs(StringUtil.getSepArray(this.objvo.properties.delayDelBgs) || []);
         if(this.objvo.properties.delayPlayAnis)
         {
            _loc2_ = StringUtil.getSepArray(this.objvo.properties.delayPlayAnis);
         }
         this.playAnis(_loc2_ || []);
         if(this.deleteAfterEnter)
         {
            this.destroy();
         }
      }
      
      private function playAnis(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WTrigger = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = Prefab.getObjByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.PlayAni(param1[_loc3_ + 1]);
            }
            _loc3_ += 2;
         }
      }
      
      private function deleteItems(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RigidBody = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = Prefab.getObjByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.Destroy();
            }
            _loc3_++;
         }
      }
      
      private function delBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = false;
            }
            _loc3_++;
         }
      }
      
      override public function destroy() : void
      {
         if(this.objvo.properties.hasOwnProperty("addEventListener"))
         {
            EventManager.off(this.objvo.properties.addEventListener,this.onEvt);
         }
         super.destroy();
      }
   }
}

