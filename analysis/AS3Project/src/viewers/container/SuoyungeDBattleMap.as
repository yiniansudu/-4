package viewers.container
{
   import flash.geom.Rectangle;
   import nape.phys.BodyType;
   
   public class SuoyungeDBattleMap extends BattleMap
   {
      
      public function SuoyungeDBattleMap()
      {
         super();
      }
      
      override protected function creteExitGateway() : void
      {
         super.creteExitGateway();
         try
         {
            map.createItem(new Rectangle(0,532,2400,10),"ground",BodyType.STATIC);
         }
         catch(error:Error)
         {
         }
      }
   }
}

