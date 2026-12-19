package viewers.container
{
   import com.game.engine.tile.utils.TMXLayer;
   import flash.events.Event;
   import viewers.entitys.Entity;
   
   public class ShuKuBattleMap extends BattleMap
   {
      
      private var _bg11Open:Boolean;
      
      public function ShuKuBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         var _loc2_:TMXLayer = getBgByName("bg11");
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         if(!_map)
         {
            return null;
         }
         if(!map.layers)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc3_:TMXLayer = null;
         super.onEnter(param1);
         var _loc2_:Entity = map.getExitBattleGateway1();
         if(_loc2_ && _bg11Open == false)
         {
            if(_loc2_.display.visible)
            {
               _loc3_ = getBgByName("bg11");
               if(_loc3_)
               {
                  _loc3_.visible = true;
                  _bg11Open = true;
               }
            }
         }
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
      }
   }
}

