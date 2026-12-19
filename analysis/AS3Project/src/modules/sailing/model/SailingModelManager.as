package modules.sailing.model
{
   import com.game.utils.Singleton;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.configs.ShipEquConfigVO;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TreasureOnlineVo;
   
   public class SailingModelManager extends Singleton
   {
      
      public var remainTime:Number = 0;
      
      public var updateHandler:Function;
      
      public var equipInfo:Object;
      
      public var itemId:int = 0;
      
      private var setTime:uint = 0;
      
      private var sailingRewardCnt:int = 0;
      
      private var completed:int = 0;
      
      public function SailingModelManager()
      {
         super();
      }
      
      public static function getIns() : SailingModelManager
      {
         return Singleton.getIns(SailingModelManager);
      }
      
      public function get currentVo() : TreasureOnlineVo
      {
         var _loc1_:Date = new Date();
         return ItemVoManager.getIns().getTreasureOnlineVoByDay(_loc1_.day);
      }
      
      private function startTime() : void
      {
         clearTimeout(setTime);
         setTime = setTimeout(updateTime,1000);
      }
      
      public function get remainRewardNum() : int
      {
         var _loc1_:int = CommonConfig.sailingRewardMax - sailingRewardCnt;
         return _loc1_ > 0 ? _loc1_ : 0;
      }
      
      public function rewardAdd() : void
      {
         sailingRewardCnt = sailingRewardCnt + 1;
         completed = 0;
      }
      
      public function get isNoCanFight() : Boolean
      {
         if(remainRewardNum > 0)
         {
            return completed == 1;
         }
         return false;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:ShipEquConfigVO = null;
         var _loc3_:ShipEquConfigVO = null;
         sailingRewardCnt = param1.sailingRewardCnt || 0;
         completed = param1.completed || 0;
         if((param1.cdTime || param1.cdTime == 0) && param1.cdTime >= 0)
         {
            remainTime = param1.cdTime / 1000;
            startTime();
         }
         else if(param1.nextTime > 0)
         {
            remainTime = DateModelManager.getIns().getRemainTime(param1.nextTime);
            if(remainTime < 0)
            {
               remainTime = 0;
            }
            else
            {
               startTime();
            }
         }
         else
         {
            remainTime = 0;
         }
         if(param1.hasOwnProperty("itemId"))
         {
            itemId = param1.itemId;
         }
         if(itemId > 0)
         {
            remainTime = 0;
         }
         if(param1.p1)
         {
            for(var _loc5_:String in param1.p1)
            {
               _loc2_ = ItemVoManager.getIns().getShipEquById(param1.p1[_loc5_]);
               UserModelManager.getIns().getShip(1).addPart(_loc2_);
            }
         }
         if(param1.p2)
         {
            for(var _loc4_:String in param1.p2)
            {
               _loc3_ = ItemVoManager.getIns().getShipEquById(param1.p2[_loc4_]);
               UserModelManager.getIns().getShip(2).addPart(_loc3_);
            }
         }
      }
      
      private function updateTime() : void
      {
         if(remainTime > 0)
         {
            remainTime = remainTime - 1;
            if(updateHandler != null)
            {
               this.updateHandler(remainTime);
            }
            setTime = setTimeout(updateTime,1000);
         }
      }
      
      public function isShow() : Boolean
      {
         if(itemId > 0)
         {
            return false;
         }
         return true;
      }
   }
}

