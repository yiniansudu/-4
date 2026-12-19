package modules.walkNumber.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.vo.module.GridEventsVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WalkNumberVo;
   import modules.utils.Unify;
   
   public class WalkNumberManager extends Singleton
   {
      
      public var bitmapDic:Dictionary = new Dictionary();
      
      public var updateHandler:Function;
      
      public var remainTime:Number = 0;
      
      private var setTime:uint = 0;
      
      public var remainItemNum:int = 0;
      
      private var grid:Object;
      
      private var _gridKey:int = 4399;
      
      public function WalkNumberManager()
      {
         super();
      }
      
      public static function getIns() : WalkNumberManager
      {
         return Singleton.getIns(WalkNumberManager);
      }
      
      public function get gridKey() : int
      {
         return _gridKey;
      }
      
      public function set gridKey(param1:int) : void
      {
         _gridKey = param1;
      }
      
      public function initData(param1:Object) : void
      {
         this.grid = param1;
      }
      
      public function getData() : Object
      {
         return this.grid;
      }
      
      public function updateCurGrid(param1:Object) : void
      {
         this.grid.curGrid = param1.curGrid;
      }
      
      public function getMap() : Object
      {
         var _loc4_:WalkNumberVo = Unify.vo(gridKey,"WalkNumber.xml");
         var _loc3_:String = "map" + this.grid.curGrid[gridKey].map;
         var _loc1_:String = _loc4_[_loc3_];
         return JSON.parse(_loc1_);
      }
      
      public function mapIsMaxStep() : int
      {
         var _loc2_:WalkNumberVo = Unify.vo(gridKey,"WalkNumber.xml");
         return int(_loc2_["map" + this.grid.curGrid[gridKey].map + "Num"]);
      }
      
      public function getCurrId() : int
      {
         return this.grid.curGrid[gridKey].id;
      }
      
      private function get gridEventsVos() : Vector.<GridEventsVo>
      {
         return ItemVoManager.getIns().gridEventsVos;
      }
      
      public function getGridEventsVoById(param1:int) : GridEventsVo
      {
         var _loc3_:int = 0;
         var _loc2_:GridEventsVo = null;
         _loc3_ = 0;
         while(_loc3_ < gridEventsVos.length)
         {
            _loc2_ = gridEventsVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function setTimeAndNum(param1:Object) : void
      {
         var _loc2_:Number = Number(param1.now || GameData.time);
         if(param1.nextTime > 0)
         {
            remainTime = (param1.nextTime - _loc2_) / 1000;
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
         if(param1.hasOwnProperty("num"))
         {
            remainItemNum = CommonConfig.findGetItemTotal - param1.num;
         }
      }
      
      private function startTime() : void
      {
         clearTimeout(setTime);
         setTime = setTimeout(updateTime,1000);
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
      
      public function removeTime() : void
      {
         clearTimeout(setTime);
      }
   }
}

