package modules.jobRank.model
{
   import models.proxys.RequestProxy;
   
   public class JobRankProxy extends RequestProxy
   {
      
      public static const NAME:String = "JobRankProxy";
      
      public static const onePageNum:int = 8;
      
      public function JobRankProxy(param1:String = null, param2:Object = null)
      {
         super("JobRankProxy",param2);
      }
      
      public function getMyInfo(param1:Object) : void
      {
         sendMessage("scene.roleRankHandler.getMyRank",getMyInfoBack,param1);
      }
      
      private function getMyInfoBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY",param1);
      }
      
      public function getRank(param1:Object) : void
      {
         sendMessage("scene.roleRankHandler.getRank",getRankBack,param1);
      }
      
      public function getRankBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Boolean = false;
         var _loc7_:Array = param1.rows;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc7_[_loc6_] = JSON.parse(_loc7_[_loc6_]);
            _loc4_ = _loc7_[_loc6_];
            if(!_loc4_.hasOwnProperty("rank"))
            {
               _loc4_["rank"] = _loc6_ + 8 * (param1.page - 1);
               _loc5_ = true;
            }
            _loc6_++;
         }
         if(_loc5_)
         {
            _loc3_ = int(_loc7_[0].score);
            _loc2_ = int(_loc7_[0].rank);
            _loc6_ = 1;
            while(_loc6_ < _loc7_.length)
            {
               _loc4_ = _loc7_[_loc6_];
               if(_loc4_.score == _loc3_)
               {
                  _loc4_.rank = _loc2_;
               }
               else
               {
                  _loc3_ = int(_loc7_[_loc6_].score);
                  _loc2_ = int(_loc7_[_loc6_].rank);
               }
               _loc6_++;
            }
         }
         facade.sendNotification("RANK_UPDATE",param1);
      }
   }
}

