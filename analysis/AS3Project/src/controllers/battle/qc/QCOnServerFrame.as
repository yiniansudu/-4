package controllers.battle.qc
{
   import models.vo.PkFrameVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCOnServerFrame extends SimpleCommand
   {
      
      public static var FRAMES:Vector.<PkFrameVO> = new Vector.<PkFrameVO>();
      
      public function QCOnServerFrame()
      {
         super();
         "qcOnReceive";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PkFrameVO = null;
         var _loc2_:Array = param1.getBody().message.frames;
         FRAMES.push(null);
         FRAMES.push(null);
         FRAMES.push(null);
         if(_loc2_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = new PkFrameVO();
               _loc3_.build(_loc2_[_loc4_]);
               FRAMES[_loc3_.currentFrame - 1] = _loc3_;
               try
               {
               }
               catch(error:Error)
               {
               }
               _loc4_++;
            }
         }
      }
   }
}

