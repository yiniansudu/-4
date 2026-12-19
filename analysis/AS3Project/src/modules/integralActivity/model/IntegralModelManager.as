package modules.integralActivity.model
{
   import com.game.utils.Singleton;
   
   public class IntegralModelManager extends Singleton
   {
      
      public var integral:int = 0;
      
      public var gem:int = 0;
      
      public var sign:int = 0;
      
      public var rank:int = 0;
      
      public var wanted:int = 0;
      
      public var daily:int = 0;
      
      public var hell:int = 0;
      
      public var integralGet:Object;
      
      public var shopBuyNum:Object = {};
      
      public function IntegralModelManager()
      {
         super();
      }
      
      public static function getIns() : IntegralModelManager
      {
         return Singleton.getIns(IntegralModelManager);
      }
      
      public function setData(param1:Object) : void
      {
         integral = param1.integralActivity.integral;
         gem = param1.integralActivity.gem;
         sign = param1.integralActivity.sign;
         rank = param1.integralActivity.rank;
         wanted = param1.integralActivity.wanted;
         daily = param1.integralActivity.daily;
         hell = param1.integralActivity.hell;
         if(param1.hasOwnProperty("shopBuyNum"))
         {
            shopBuyNum = param1.shopBuyNum;
         }
         integralGet = {};
         integralGet["1"] = sign;
         integralGet["2"] = rank;
         integralGet["3"] = wanted;
         integralGet["4"] = daily;
         integralGet["5"] = hell;
      }
      
      public function updateData(param1:Object) : void
      {
         shopBuyNum[param1.goodsId] = param1.goodsNum;
         integral = param1.integral;
      }
   }
}

