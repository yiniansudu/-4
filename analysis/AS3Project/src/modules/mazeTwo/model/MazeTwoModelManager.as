package modules.mazeTwo.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.vo.module.GridEventsVo;
   import models.vo.module.GridVo;
   import models.vo.module.ItemVoManager;
   
   public class MazeTwoModelManager extends Singleton
   {
      
      public var bitmapDic:Dictionary = new Dictionary();
      
      public var updateHandler:Function;
      
      public var remainTime:Number = 0;
      
      private var setTime:uint = 0;
      
      public var remainItemNum:int = 0;
      
      public function MazeTwoModelManager()
      {
         super();
      }
      
      public static function getIns() : MazeTwoModelManager
      {
         return Singleton.getIns(MazeTwoModelManager);
      }
      
      private function get gridVos() : Vector.<GridVo>
      {
         return ItemVoManager.getIns().gridVos;
      }
      
      private function get gridEventsVos() : Vector.<GridEventsVo>
      {
         return ItemVoManager.getIns().gridEventsVos;
      }
      
      public function getGridVoById(param1:int) : GridVo
      {
         var _loc3_:int = 0;
         var _loc2_:GridVo = null;
         _loc3_ = 0;
         while(_loc3_ < gridVos.length)
         {
            _loc2_ = gridVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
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
      
      public function setData(param1:Object) : void
      {
         if(param1.nextTime > 0)
         {
            remainTime = param1.nextTime / 1000;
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
         if(param1.hasOwnProperty("curNum"))
         {
            remainItemNum = CommonConfig.findGetItemTotal - param1.curNum;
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

