package modules.utils.time
{
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class TimeFactory
   {
      
      private static var _instance:TimeFactory;
      
      public static const COUNT_DOWN:String = "down";
      
      public static const COUNT_UP:String = "up";
      
      private var content:Dictionary;
      
      public function TimeFactory(param1:SingletonEnforcer)
      {
         super();
         content = new Dictionary();
      }
      
      public static function getIns() : TimeFactory
      {
         if(_instance == null)
         {
            _instance = new TimeFactory(new SingletonEnforcer());
         }
         return _instance;
      }
      
      public function createTime(param1:String, param2:String = "down") : ITime
      {
         var _loc3_:ITime = null;
         if(content[param1] == null)
         {
            if(param2 == "down")
            {
               _loc3_ = new TimeCountDown();
               TimeCountDown(_loc3_).addEventListener("complete",onComplete);
            }
            else
            {
               _loc3_ = new TimeCountUp();
            }
            _loc3_.name = param1;
            content[param1] = _loc3_;
         }
         return content[param1];
      }
      
      public function createDownTime(param1:String, param2:Number, param3:Function, param4:Boolean = false, param5:int = 2) : void
      {
         var name:String = param1;
         var time:Number = param2;
         var callBack:Function = param3;
         var isLoop:Boolean = param4;
         var showNum:int = param5;
         var timer:ITime = this.createTime(name);
         timer.showNum = showNum;
         timer.setTimeStart(time);
         if(isLoop)
         {
            timer.setBackFunction(function(param1:Object):void
            {
               if(Boolean(callBack))
               {
                  callBack(param1);
               }
            });
            if(Boolean(callBack))
            {
               callBack({
                  "value":time,
                  "show":timer.getTimeFormatByNum(time,":",showNum)
               });
            }
         }
         else
         {
            timer.setBackFunction(function(param1:Object):void
            {
               if(Boolean(callBack))
               {
                  if(param1.value == 0)
                  {
                     callBack();
                  }
               }
            });
         }
      }
      
      public function createUpTime(param1:String, param2:Function, param3:int = 2) : void
      {
         var _loc4_:ITime = this.createTime(param1,"up");
         _loc4_.showNum = param3;
         _loc4_.setBackFunction(param2);
         _loc4_.setTimeStart(0);
      }
      
      public function removeTime(param1:String) : void
      {
         var _loc2_:ITime = content[param1];
         if(_loc2_)
         {
            dispose(_loc2_);
         }
      }
      
      public function getContentTime(param1:String) : ITime
      {
         var _loc2_:ITime = content[param1];
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      protected function onComplete(param1:Event) : void
      {
         var _loc2_:ITime = param1.currentTarget as ITime;
         dispose(_loc2_);
      }
      
      private function dispose(param1:ITime) : void
      {
         param1.dispose();
         delete content[param1.name];
      }
   }
}

class SingletonEnforcer
{
   
   public function SingletonEnforcer()
   {
      super();
   }
}
