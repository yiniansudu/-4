package viewers.entitys.others
{
   import com.game.engine.tile.utils.TMXLayer;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   
   public class VisibleBgItemTrigger extends Trigger
   {
      
      private var items:Array;
      
      public function VisibleBgItemTrigger()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         if(this.properties.properties.hideBgs)
         {
            hideBgs(this.properties.properties.hideBgs.split(";"));
         }
         if(this.properties.properties.showBgs)
         {
            showBgs(this.properties.properties.showBgs.split(";"));
         }
      }
      
      private function showBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      
      private function hideBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = false;
            }
            _loc3_++;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < BattleMap.Ins.map.layers.length)
         {
            _loc2_ = BattleMap.Ins.map.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

