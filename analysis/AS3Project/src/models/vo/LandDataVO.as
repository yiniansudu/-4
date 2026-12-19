package models.vo
{
   import models.managers.UserModelManager;
   
   public class LandDataVO
   {
      
      public static const STATE_CLOSE:int = -1;
      
      public static const STATE_OPEN:int = 0;
      
      public static const STATE_SEED1:int = 1;
      
      public static const STATE_SEED2:int = 2;
      
      public static const STATE_SEED3:int = 3;
      
      public static const STATE_HARVEST:int = 4;
      
      public static const STATE_CD:int = 6;
      
      public static const STATE_LOCK:int = 7;
      
      public var isOpen:Boolean;
      
      public var seedId:Number;
      
      public var targetItemId:Number;
      
      private var _currentState:int;
      
      public var farmerInfo:Object;
      
      public var helperList:Array;
      
      public var grow:int;
      
      public var nextTime:Number;
      
      public var id:int;
      
      public var lockSeedIds:Array = [];
      
      public function LandDataVO(param1:Object)
      {
         super();
         if(param1 == null)
         {
         }
         this.isOpen = param1.open;
         this.seedId = param1.seedId;
         this.farmerInfo = param1.farmerInfo;
         this.targetItemId = param1.targetItemId;
         this.helperList = param1.helperList;
         this.grow = param1.grow;
         this.nextTime = param1.nextTime - UserModelManager.getIns().serverTime;
         if(isNaN(param1.time) == false)
         {
            this.nextTime = param1.nextTime - param1.time;
         }
         updateState();
      }
      
      public function updateState() : void
      {
         switch(this.grow)
         {
            case 0:
               _currentState = 0;
               break;
            case 1:
               _currentState = 1;
               break;
            case 2:
            case 3:
            case 4:
            case 5:
               _currentState = 2;
               break;
            case 6:
            case 7:
            case 8:
            case 9:
               _currentState = 3;
               break;
            default:
               _currentState = 4;
         }
         if(_currentState == 0)
         {
            if(nextTime > 0)
            {
               _currentState = 6;
            }
         }
      }
      
      public function getCurrentState() : int
      {
         return _currentState;
      }
   }
}

