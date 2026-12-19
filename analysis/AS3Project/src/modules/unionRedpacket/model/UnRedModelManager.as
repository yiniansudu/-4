package modules.unionRedpacket.model
{
   import com.game.utils.Singleton;
   import models.managers.UserModelManager;
   
   public class UnRedModelManager extends Singleton
   {
      
      public var redPacketList:Array = [];
      
      public var catchRedData:Object;
      
      public function UnRedModelManager()
      {
         super();
      }
      
      public static function getIns() : UnRedModelManager
      {
         return Singleton.getIns(UnRedModelManager);
      }
      
      public function updateRedPacket(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < redPacketList.length)
         {
            _loc2_ = redPacketList[_loc3_];
            if(_loc2_.curIndex == param1.curIndex)
            {
               redPacketList.splice(_loc3_,1,param1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function getRedPacket(param1:int) : Object
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < redPacketList.length)
         {
            _loc2_ = redPacketList[_loc3_];
            if(_loc2_.curIndex == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getParticipationList(param1:Object) : Array
      {
         var i:String;
         var playData:Object;
         var data:Object = param1;
         var array:Array = [];
         for(i in data)
         {
            playData = data[i];
            playData.isMax = false;
            array.push(playData);
         }
         array.sort((function():*
         {
            var onSortByOrder:Function;
            return onSortByOrder = function(param1:Object, param2:Object):Number
            {
               var _loc4_:Number = Number(param1.getGem);
               var _loc3_:Number = Number(param2.getGem);
               if(_loc4_ < _loc3_)
               {
                  return -1;
               }
               if(_loc4_ > _loc3_)
               {
                  return 1;
               }
               return 0;
            };
         })());
         if(array.length > 0)
         {
            array[array.length - 1].isMax = true;
         }
         array.sort((function():*
         {
            var onSortByOrder:Function;
            return onSortByOrder = function(param1:Object, param2:Object):Number
            {
               var _loc4_:Number = Number(param1.time);
               var _loc3_:Number = Number(param2.time);
               if(_loc4_ < _loc3_)
               {
                  return -1;
               }
               if(_loc4_ > _loc3_)
               {
                  return 1;
               }
               return 0;
            };
         })());
         array.reverse();
         return array;
      }
      
      public function getMyGem(param1:Array) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_].userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
            {
               _loc2_ = int(param1[_loc3_].getGem);
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

