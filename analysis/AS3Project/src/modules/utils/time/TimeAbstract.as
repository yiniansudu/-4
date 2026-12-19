package modules.utils.time
{
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class TimeAbstract extends EventDispatcher implements ITime
   {
      
      protected var _time:uint = 0;
      
      protected var _name:String;
      
      protected var _showNum:uint = 1;
      
      protected var backfunction:Function;
      
      protected var timer:Timer;
      
      protected var data:Object;
      
      public function TimeAbstract(param1:IEventDispatcher = null)
      {
         super(param1);
      }
      
      private function removeTime() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
      }
      
      private function createTime() : void
      {
         removeTime();
         timer = new Timer(1000,_time);
         timer.addEventListener("timer",onTimer);
      }
      
      public function getTimeFormatByNum(param1:Number, param2:String = ":", param3:int = 3) : String
      {
         var _loc6_:* = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(param3 == 1)
         {
            return numberFormat(param1);
         }
         if(param3 == 2)
         {
            _loc4_ = numberFormat(param1 / 60);
            _loc5_ = numberFormat(param1 % 60);
            return _loc4_ + param2 + _loc5_;
         }
         _loc7_ = numberFormat(param1 / 60 / 60 >> 0);
         _loc4_ = numberFormat(param1 / 60 % 60);
         _loc5_ = numberFormat(param1 % 60);
         return _loc7_ + param2 + _loc4_ + param2 + _loc5_;
      }
      
      protected function numberFormat(param1:int) : String
      {
         if(param1 >= 10)
         {
            return String(param1);
         }
         return "0" + param1;
      }
      
      protected function onTimer(param1:TimerEvent = null) : void
      {
         throw new Error("抽像类不能实例化,必须使用子类实例化");
      }
      
      public function setTimeStart(param1:uint) : void
      {
         time = param1;
         start();
      }
      
      public function start() : void
      {
         timer.start();
         onTimer();
      }
      
      public function get time() : uint
      {
         return _time;
      }
      
      public function set time(param1:uint) : void
      {
         _time = param1;
         createTime();
      }
      
      public function get showNum() : uint
      {
         return _showNum;
      }
      
      public function set showNum(param1:uint) : void
      {
         _showNum = param1;
      }
      
      public function setBackFunction(param1:Function) : void
      {
         backfunction = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get timeData() : Object
      {
         return data;
      }
      
      public function dispose() : void
      {
         removeTime();
      }
   }
}

