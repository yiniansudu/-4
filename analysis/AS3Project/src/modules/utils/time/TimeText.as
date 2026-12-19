package modules.utils.time
{
   import flash.text.TextField;
   
   public class TimeText
   {
      
      private var time:ITime;
      
      private var _name:String;
      
      private var _text:TextField;
      
      private var _number:int;
      
      private var _describe:String;
      
      public function TimeText(param1:String, param2:TextField, param3:int, param4:String)
      {
         super();
         _name = param1;
         _text = param2;
         _number = param3;
         _describe = param4;
      }
      
      public function get downTime() : int
      {
         if(time)
         {
            return time.time;
         }
         return 0;
      }
      
      public function checkTime() : void
      {
         time = TimeFactory.getIns().getContentTime(_name);
         if(time)
         {
            time.setBackFunction(onLoop);
            time.start();
         }
      }
      
      private function onLoop(param1:Object) : void
      {
         _text.text = _describe + "(" + param1.show + ")";
         if(param1.value == 0)
         {
            _text.text = _describe;
            time = null;
         }
      }
      
      public function setTime() : void
      {
         time = TimeFactory.getIns().createTime(_name);
         time.setBackFunction(onLoop);
         if(time.time == 0)
         {
            time.time = _number;
            time.start();
         }
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get text() : TextField
      {
         return _text;
      }
      
      public function set text(param1:TextField) : void
      {
         _text = param1;
      }
   }
}

