package modules.double11.model
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.vo.module.FeedDogHelpVo;
   import models.vo.module.FeedDogVo;
   import modules.utils.Unify;
   
   public class Double11Manager extends Singleton
   {
      
      private var _helpVo:FeedDogHelpVo;
      
      private var data:Object;
      
      public function Double11Manager()
      {
         super();
      }
      
      public static function getIns() : Double11Manager
      {
         return Singleton.getIns(Double11Manager);
      }
      
      public function initData(param1:*) : void
      {
         this.data = param1;
      }
      
      public function get helpVo() : FeedDogHelpVo
      {
         if(_helpVo == null)
         {
            _helpVo = Unify.vo(CommonConfig.feedDogId,"FeedDogHelp.xml");
         }
         return _helpVo;
      }
      
      public function get isOpen2() : Boolean
      {
         return data.unlock[1] == 1;
      }
      
      public function get like() : int
      {
         return data.like;
      }
      
      public function getRewardById(param1:int, param2:int) : Boolean
      {
         return data.reward[param1] ? data.reward[param1][param2] : false;
      }
      
      public function get hasRedPoint() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:FeedDogVo = null;
         var _loc1_:Array = Unify.vos("FeedDog.xml");
         Unify.arraySortByParam(_loc1_,"id");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(like >= _loc2_.id)
            {
               if(!data.reward[_loc2_.id])
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
   }
}

