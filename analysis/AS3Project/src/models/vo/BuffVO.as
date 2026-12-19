package models.vo
{
   import com.game.engine.utils.SimpleTextLog;
   import models.GameData;
   import models.managers.BuffModelManager;
   
   public class BuffVO
   {
      
      private static var _ID:int = 0;
      
      public var attackId:int;
      
      public var targetId:int;
      
      public var config:BuffConfigVO;
      
      public var id:int;
      
      public var time:int;
      
      public var totalTime:Number;
      
      public var interval:Number;
      
      public var oldData:Object;
      
      public var children:Array;
      
      public var name:String;
      
      public var level:int;
      
      public var skillId:int;
      
      public var sceBuff:BuffSceneVo;
      
      public var userVo:UserVO;
      
      public var attUserVo:UserVO;
      
      public var forever:Boolean;
      
      private var _haSDelay:Boolean;
      
      public var value:Number = 0;
      
      public var hudun:Array;
      
      public var currCd:int;
      
      public var parent:BuffVO;
      
      private var _deleted:Boolean;
      
      private var changeTimes:Array;
      
      public var currTime:int = 0;
      
      public function BuffVO()
      {
         super();
         id = ++_ID;
         time = 0;
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function Destroy() : void
      {
         _deleted = true;
      }
      
      public function Delay(param1:int) : void
      {
         if(_haSDelay)
         {
            return;
         }
         time = totalTime - param1;
         _haSDelay = true;
      }
      
      public function advanceTime(param1:Number) : void
      {
      }
      
      public function advanceTimeChildren(param1:Number) : void
      {
         var _loc2_:BuffVO = null;
         if(this.changeTimes)
         {
            if(this.children.length > 0)
            {
               this.children[this.children.length - 1].time = this.changeTimes[0];
               this.children[this.children.length - 1].totalTime = this.changeTimes[1];
            }
            this.changeTimes = null;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.children.length)
         {
            _loc2_ = this.children[_loc3_];
            if(_loc2_)
            {
               _loc2_.time += param1;
               _loc2_.currTime += param1;
               if(_loc2_.time >= _loc2_.totalTime)
               {
                  this.children.splice(_loc3_,1);
                  BuffModelManager.getIns().del(_loc2_);
                  break;
               }
            }
            _loc3_++;
         }
      }
      
      public function isInheritBuff() : Boolean
      {
         if(GameData.uid == 100 && false)
         {
            if(this.config.id == 8019901)
            {
            }
         }
         return this.config && this.config.inherit == 1;
      }
      
      public function reUpdateTime() : void
      {
         if(!this.changeTimes)
         {
            this.changeTimes = [this.time,this.totalTime];
         }
         SimpleTextLog.getIns().log2("this.id=",this.id,"this.currTime=",this.currTime);
         this.totalTime = this.config.time + this.time;
      }
      
      public function getPerTime() : Number
      {
         var _loc2_:BuffVO = null;
         var _loc1_:Number = this.config.time - this.currTime;
         var _loc3_:int = 0;
         while(_loc3_ < this.children.length)
         {
            _loc2_ = this.children[_loc3_];
            if(_loc2_)
            {
               _loc1_ += _loc2_.config.time - _loc2_.currTime;
            }
            _loc3_++;
         }
         return _loc1_ / (this.children.length + 1);
      }
   }
}

