package modules.question.model
{
   import com.game.utils.VoBasic;
   
   public class SurvivalInfoVo extends VoBasic
   {
      
      public var curPoint:int;
      
      public var day:int;
      
      public var currDay:int;
      
      public var curQ:int;
      
      public var question:Array;
      
      public var pointList:Array;
      
      public var aresult:int;
      
      public var rewardList:Object = {};
      
      public var isAttk:int;
      
      public var isAttk2:int;
      
      public function SurvivalInfoVo()
      {
         super();
      }
      
      public function get totalPoint() : int
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < pointList.length)
         {
            _loc1_ = int(pointList[_loc3_]);
            _loc2_ += _loc1_;
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

