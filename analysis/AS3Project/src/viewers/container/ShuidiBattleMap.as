package viewers.container
{
   import viewers.entitys.Entity;
   
   public class ShuidiBattleMap extends BattleMap
   {
      
      public function ShuidiBattleMap()
      {
         super();
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         var _loc1_:Entity = map.findEntityByTriggerID(3);
         if(_loc1_)
         {
            _loc1_.trigger(null);
         }
      }
   }
}

