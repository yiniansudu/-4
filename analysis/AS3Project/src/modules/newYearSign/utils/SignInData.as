package modules.newYearSign.utils
{
   import com.game.utils.VoBasic;
   import models.managers.DateModelManager;
   import models.vo.module.ChunjieVo;
   import models.vo.module.ItemVoManager;
   
   public class SignInData extends VoBasic
   {
      
      public var dateInfo:String;
      
      public var signTotal:int;
      
      public var signDay:Object;
      
      public var signTotalReward:Array = [];
      
      public var timeStr:String;
      
      public var cjId:int = 0;
      
      public function SignInData()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.signInfo)
         {
            signTotal = param1.signInfo.signTotal;
            signDay = param1.signInfo.signDay;
            signTotalReward = param1.signInfo.signTotalReward;
         }
      }
      
      public function checkTime(param1:String) : Boolean
      {
         return new Date(param1).time < new Date(currDay).time;
      }
      
      public function get currDay() : String
      {
         var _loc2_:Date = DateModelManager.getIns().getServeDate();
         return _loc2_.fullYear + "/" + (int(_loc2_.month + 1)) + "/" + _loc2_.date;
      }
      
      public function get todayCanGetReward() : Boolean
      {
         var _loc1_:String = currDay;
         for(var _loc2_:String in signDay)
         {
            if(_loc2_ == _loc1_)
            {
               if(signDay[_loc2_] == 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function get moreCanGetReward() : Boolean
      {
         var _loc7_:Array = null;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:String = null;
         var _loc2_:int = 0;
         var _loc3_:ChunjieVo = ItemVoManager.getIns().chunjieVo;
         if(_loc3_)
         {
            _loc7_ = _loc3_.signInTotals;
            _loc4_ = _loc3_.signInRewards;
            for(var _loc6_:String in signDay)
            {
               if(signDay[_loc6_] == 1)
               {
                  _loc2_++;
               }
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  _loc1_ = int(_loc7_[_loc8_]);
                  _loc5_ = _loc4_[_loc8_];
                  if(_loc2_ >= _loc1_)
                  {
                     if(signTotalReward.indexOf(_loc5_) == -1)
                     {
                        return true;
                     }
                  }
                  _loc8_++;
               }
            }
         }
         return false;
      }
   }
}

