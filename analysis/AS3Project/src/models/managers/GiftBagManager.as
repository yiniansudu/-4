package models.managers
{
   import com.game.utils.Singleton;
   import modules.utils.Unify;
   
   public class GiftBagManager extends Singleton
   {
      
      private var data:Object;
      
      public function GiftBagManager()
      {
         super();
      }
      
      public static function getIns() : GiftBagManager
      {
         return Singleton.getIns(GiftBagManager);
      }
      
      public function get gift() : Array
      {
         return ClickRoleHead.playerInfo.giftList;
      }
      
      public function get levelBagGetAllReward() : Boolean
      {
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Array = gift;
         if(_loc4_)
         {
            _loc5_ = Unify.vos("LevelBag.xml");
            _loc2_ = 0;
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc6_ = _loc5_[_loc7_];
               _loc1_ = _loc4_.indexOf(_loc6_.id) >= 0;
               if(_loc1_)
               {
                  _loc2_++;
               }
               _loc7_++;
            }
            _loc3_ = _loc2_ == _loc5_.length;
         }
         return _loc3_;
      }
   }
}

