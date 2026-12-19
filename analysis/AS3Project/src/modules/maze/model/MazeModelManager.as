package modules.maze.model
{
   import com.game.utils.Singleton;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TreasureOnlineVo;
   
   public class MazeModelManager extends Singleton
   {
      
      public var remainTime:Number = 0;
      
      public var openNums:Array = [];
      
      public var updateHandler1:Function;
      
      public var updateHandler2:Function;
      
      public var itemId:int;
      
      private var setTime:uint = 0;
      
      public function MazeModelManager()
      {
         super();
      }
      
      public static function getIns() : MazeModelManager
      {
         return Singleton.getIns(MazeModelManager);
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
      
      public function setData(param1:Object) : void
      {
         if(param1.hasOwnProperty("cdTime") && param1.cdTime >= 0)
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
         if(param1.openNum)
         {
            openNums = param1.openNum;
         }
         else
         {
            openNums = [];
         }
         itemId = param1.itemId;
         if(itemId > 0)
         {
            remainTime = 0;
         }
      }
      
      private function updateTime() : void
      {
         if(remainTime > 0)
         {
            remainTime = remainTime - 1;
            if(updateHandler1 != null)
            {
               this.updateHandler1(remainTime);
            }
            if(updateHandler2 != null)
            {
               this.updateHandler2(remainTime);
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

