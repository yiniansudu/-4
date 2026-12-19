package controllers.battle.teams
{
   import models.vo.PkFrameVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamReceiveServerFrame extends SimpleCommand
   {
      
      public static var lock:Boolean = true;
      
      public static var FRAMES:Vector.<PkFrameVO> = new Vector.<PkFrameVO>();
      
      public function TeamReceiveServerFrame()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PkFrameVO = null;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         lock = true;
         super.execute(param1);
         var _loc4_:Array = param1.getBody().message;
         if(_loc4_.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc7_];
               _loc2_ = new PkFrameVO();
               _loc2_.currentFrame = _loc5_._index;
               _loc2_.playerIndex = _loc5_.playerIndex;
               _loc2_.ctime = _loc5_.ctime;
               _loc2_.pv = _loc5_.pv;
               _loc3_ = _loc5_.keys;
               _loc2_.keys = [];
               _loc2_.keys[_loc2_.playerIndex] = [];
               if(_loc3_)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc3_.length)
                  {
                     _loc2_.keys[_loc2_.playerIndex].push(_loc3_[_loc6_].key);
                     _loc6_++;
                  }
               }
               _loc7_++;
            }
         }
         TeamReceiveServerFrame.FRAMES.push(_loc2_);
         TeamReceiveServerFrame.lock = false;
      }
   }
}

