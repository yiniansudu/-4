package modules.mazeTwo.commands
{
   import com.peachpit.aas3wdp.commands.IRedoableCommand;
   import com.peachpit.aas3wdp.commands.IUndoableCommand;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public class PositionCommand implements IUndoableCommand, IRedoableCommand
   {
      
      private var _receiver:DisplayObject;
      
      private var _position:Point;
      
      private var _nextPosition:Point;
      
      private var _ratio:Number = 0.05;
      
      private var _safeDis:int = 1;
      
      private var _isNext:Boolean;
      
      public function PositionCommand(param1:DisplayObject)
      {
         super();
         _receiver = param1;
      }
      
      public function execute() : void
      {
         var _loc2_:Number = (_nextPosition.x - _position.x) * _ratio;
         var _loc1_:Number = (_nextPosition.y - _position.y) * _ratio;
         _safeDis = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_) * 1.01;
         _receiver.x += _loc2_;
         _receiver.y += _loc1_;
         _isNext = true;
      }
      
      public function undo() : void
      {
         var _loc2_:Number = (_position.x - _nextPosition.x) * _ratio;
         var _loc1_:Number = (_position.y - _nextPosition.y) * _ratio;
         _safeDis = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_) * 1.01;
         _receiver.x += _loc2_;
         _receiver.y += _loc1_;
         _isNext = false;
      }
      
      public function setReceiverPosition() : void
      {
         _receiver.x = _position.x;
         _receiver.y = _position.y;
      }
      
      public function setReceiverNextPosition() : void
      {
         _receiver.x = _nextPosition.x;
         _receiver.y = _nextPosition.y;
      }
      
      public function redo() : void
      {
         execute();
      }
      
      public function setPosition(param1:Point, param2:Point) : void
      {
         _position = param1;
         _nextPosition = param2;
      }
      
      public function distanceIsZero() : Boolean
      {
         var _loc2_:Number = NaN;
         var _loc1_:int = 0;
         var _loc3_:Number = NaN;
         if(_isNext)
         {
            _loc3_ = _nextPosition.x - _receiver.x;
            _loc2_ = _nextPosition.y - _receiver.y;
         }
         else
         {
            _loc3_ = _position.x - _receiver.x;
            _loc2_ = _position.y - _receiver.y;
         }
         _loc1_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         if(_loc1_ <= _safeDis)
         {
            if(_isNext)
            {
               _receiver.x = _nextPosition.x;
               _receiver.y = _nextPosition.y;
            }
            else
            {
               _receiver.x = _position.x;
               _receiver.y = _position.y;
            }
         }
         return _loc1_ <= _safeDis;
      }
   }
}

