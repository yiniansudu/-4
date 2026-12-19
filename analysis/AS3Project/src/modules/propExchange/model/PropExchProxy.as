package modules.propExchange.model
{
   import models.proxys.RequestProxy;
   
   public class PropExchProxy extends RequestProxy
   {
      
      public static const NAME:String = "PropExchProxy";
      
      public function PropExchProxy(param1:String = null, param2:Object = null)
      {
         super("PropExchProxy",param2);
      }
      
      public function changeProp(param1:Object) : void
      {
      }
      
      protected function changePropBack(param1:Object) : void
      {
         this.updateSaveData(param1);
      }
   }
}

