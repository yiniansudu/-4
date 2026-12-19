package modules.integralActivity.utils
{
   import models.managers.DateModelManager;
   
   public class IntegralConst
   {
      
      public static const INTEGRAL_GET_MEDIATOR:String = "INTEGRAL_GET_MEDIATOR";
      
      public static const OPEN_INTEGRAL_GET:String = "OPEN_INTEGRAL_GET";
      
      public static const INTEGRAL_SHOP_MEDIATOR:String = "INTEGRAL_SHOP_MEDIATOR";
      
      public static const OPEN_INTEGRAL_SHOP:String = "OPEN_INTEGRAL_SHOP";
      
      public static const INTEGRAL_RECHARGE_MEDIATOR:String = "INTEGRAL_RECHARGE_MEDIATOR";
      
      public static const OPEN_INTEGRAL_RECHARGE:String = "OPEN_INTEGRAL_RECHARGE";
      
      public static const INTEGRAL_FIGHT_MEDIATOR:String = "INTEGRAL_FIGHT_MEDIATOR";
      
      public static const OPEN_INTEGRAL_FIGHT:String = "OPEN_INTEGRAL_FIGHT";
      
      public static const CLOSE_OTHER:String = "CLOSE_OTHER";
      
      public static const UPDATE:String = "UPDATE";
      
      public static const GET:String = "GET";
      
      public static const REQUEST_DATA:String = "REQUEST_DATA";
      
      public static const CLOSE_MAIN:String = "CLOSE_MAIN";
      
      public static var SJJF:int = 2023763;
      
      public static var CZSJF:int = 2023764;
      
      public static var TZGM:int = 2023766;
      
      public static var TZGM_2:int = 2023768;
      
      public function IntegralConst()
      {
         super();
      }
      
      public static function initConfig() : void
      {
         var _loc1_:int = DateModelManager.getIns().getServeDate().fullYear;
         SJJF = Number(_loc1_ + "763");
         CZSJF = Number(_loc1_ + "764");
         TZGM = Number(_loc1_ + "766");
         TZGM_2 = Number(_loc1_ + "768");
      }
   }
}

