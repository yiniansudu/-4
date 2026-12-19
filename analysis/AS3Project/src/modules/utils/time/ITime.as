package modules.utils.time
{
   public interface ITime
   {
      
      function start() : void;
      
      function set time(param1:uint) : void;
      
      function get time() : uint;
      
      function set name(param1:String) : void;
      
      function get name() : String;
      
      function set showNum(param1:uint) : void;
      
      function get showNum() : uint;
      
      function setTimeStart(param1:uint) : void;
      
      function setBackFunction(param1:Function) : void;
      
      function getTimeFormatByNum(param1:Number, param2:String = ":", param3:int = 3) : String;
      
      function dispose() : void;
   }
}

