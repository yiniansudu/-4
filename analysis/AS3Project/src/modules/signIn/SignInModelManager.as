package modules.signIn
{
   import com.game.utils.Singleton;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingReward07Vo;
   
   public class SignInModelManager extends Singleton
   {
      
      private var enterNumOne:int = 1;
      
      private var enterNumOneGift:int = 0;
      
      public function SignInModelManager()
      {
         super();
      }
      
      public static function getIns() : SignInModelManager
      {
         return Singleton.getIns(SignInModelManager);
      }
      
      public function setData(param1:Object) : void
      {
         if(param1.hasOwnProperty("enterNumOne"))
         {
            enterNumOne = param1.enterNumOne;
         }
         if(param1.hasOwnProperty("enterNumOneGift"))
         {
            enterNumOneGift = param1.enterNumOneGift;
         }
      }
      
      public function get enterDay() : int
      {
         return enterNumOne;
      }
      
      public function get remainDay() : int
      {
         return 27 - enterNumOneGift;
      }
      
      public function hasGift() : Boolean
      {
         return enterNumOne != enterNumOneGift;
      }
      
      public function getLandingReward() : LandingReward07Vo
      {
         var _loc3_:int = 0;
         var _loc2_:LandingReward07Vo = null;
         var _loc1_:Vector.<LandingReward07Vo> = ItemVoManager.getIns().landingReward07Vos;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.id == enterNumOne)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get isAllGet() : Boolean
      {
         var _loc2_:int = SignInModelManager.getIns().enterDay;
         var _loc1_:int = int(ItemVoManager.getIns().landingReward07Vos.length);
         if(_loc2_ == _loc1_)
         {
            if(!hasGift())
            {
               return true;
            }
         }
         return false;
      }
   }
}

