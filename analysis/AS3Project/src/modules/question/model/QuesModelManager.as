package modules.question.model
{
   import com.game.utils.Singleton;
   
   public class QuesModelManager extends Singleton
   {
      
      public var survivalAttrVo:SurvivalAttrVo;
      
      public var survivalInfoVo:SurvivalInfoVo;
      
      public var resultVo:ResultVo;
      
      public function QuesModelManager()
      {
         super();
      }
      
      public static function getIns() : QuesModelManager
      {
         return Singleton.getIns(QuesModelManager);
      }
      
      public function initData(param1:Object) : void
      {
         survivalAttrVo = new SurvivalAttrVo();
         survivalInfoVo = new SurvivalInfoVo();
         survivalAttrVo.buildFromObject(param1.survivalAttr);
         survivalInfoVo.buildFromObject(param1.survivalInfo);
         var _loc2_:int = int(param1.day);
         _loc2_ = _loc2_ == 0 ? 7 : _loc2_;
         survivalInfoVo.day = param1.day;
         resultVo = null;
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         trace(param1);
         resultVo = new ResultVo();
         resultVo.buildFromObject(param1.rewardTip);
         resultVo.update(param1);
         for(var _loc3_:String in param1.rewardTip)
         {
            if(survivalAttrVo.hasOwnProperty(_loc3_))
            {
               var _loc5_:String = _loc3_;
               var _loc6_:Number = survivalAttrVo[_loc5_] + int(param1.rewardTip[_loc3_]);
               survivalAttrVo[_loc5_] = _loc6_;
            }
         }
         survivalInfoVo.aresult = param1.aresult;
         survivalInfoVo.curQ++;
         if(param1.rewardTip.hasOwnProperty("integral"))
         {
            survivalInfoVo.curPoint += int(param1.rewardTip.integral);
         }
         if(survivalInfoVo.aresult != 1)
         {
            _loc2_ = survivalInfoVo.currDay;
            _loc4_ = int(survivalInfoVo.pointList[_loc2_]);
            resultVo.currentScore = survivalInfoVo.curPoint;
            resultVo.prevScore = _loc4_;
            _loc4_ = _loc4_ > survivalInfoVo.curPoint ? _loc4_ : survivalInfoVo.curPoint;
            survivalInfoVo.pointList[_loc2_] = _loc4_;
         }
      }
      
      public function updateReward(param1:Object) : void
      {
         survivalInfoVo.rewardList[param1.id] = param1.curIndex;
      }
   }
}

