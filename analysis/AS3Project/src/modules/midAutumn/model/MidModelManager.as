package modules.midAutumn.model
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.MidAutumnVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   
   public class MidModelManager extends Singleton
   {
      
      public var autumnNum:int = 0;
      
      public var randomNum:Array;
      
      public var midAutumnId:int;
      
      public function MidModelManager()
      {
         super();
      }
      
      public static function getIns() : MidModelManager
      {
         return Singleton.getIns(MidModelManager);
      }
      
      public function setData(param1:Object) : void
      {
         trace(param1);
         if(param1.hasOwnProperty("autumnNum"))
         {
            autumnNum = param1.autumnNum;
         }
         if(param1.hasOwnProperty("randomNum"))
         {
            randomNum = param1.randomNum;
         }
         if(param1.hasOwnProperty("rewardId"))
         {
            midAutumnId = param1.rewardId;
         }
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
      }
      
      public function get freeNum() : int
      {
         var _loc1_:int = 0;
         _loc1_ = CommonConfig.midAutumnFreeTime - autumnNum;
         return _loc1_ > 0 ? _loc1_ : 0;
      }
      
      public function getShowInfo() : String
      {
         var _loc4_:int = 0;
         var _loc2_:MidAutumnVo = ItemVoManager.getIns().getMidAutumnVoById(midAutumnId);
         var _loc1_:String = "恭喜你博到了";
         if(midAutumnId == 1)
         {
            _loc1_ = "很遗憾你博了";
         }
         _loc1_ += _loc2_.name + ",获得";
         var _loc3_:int = int(_loc2_.propIds.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ += ItemVoManager.getIns().getPropName(_loc2_.propIds[_loc4_]) + "x" + _loc2_.nums[_loc4_];
            if(_loc4_ < _loc3_ - 1)
            {
               _loc1_ += ",";
            }
            _loc4_++;
         }
         CreateComponent.createAutoWarnBar(_loc1_,3,-1,false,-100);
         return _loc1_;
      }
   }
}

