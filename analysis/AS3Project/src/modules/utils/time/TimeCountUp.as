package modules.utils.time
{
   import flash.events.TimerEvent;
   
   public class TimeCountUp extends TimeAbstract
   {
      
      public function TimeCountUp()
      {
         super();
      }
      
      override protected function onTimer(param1:TimerEvent = null) : void
      {
         var _loc2_:uint = _time++;
         var _loc3_:String = getTimeFormatByNum(_loc2_,":",_showNum);
         data = {
            "value":_loc2_,
            "show":_loc3_
         };
         if(backfunction != null)
         {
            backfunction(data);
         }
      }
   }
}

