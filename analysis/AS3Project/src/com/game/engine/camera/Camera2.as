package com.game.engine.camera
{
   import com.game.engine.animation.IAnimatable;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   
   public class Camera2 implements IAnimatable
   {
      
      private var _view:DisplayObject;
      
      private var _target1:Entity;
      
      private var _viewPort:Rectangle;
      
      private var _lockStagePort:Rectangle;
      
      private var _stagePort:Rectangle;
      
      private var _manrec:Rectangle = new Rectangle();
      
      private var _isInScreen:Boolean = true;
      
      private var _screenLeftX:Number;
      
      private var _test1:Boolean;
      
      private var _isNext:int = 0;
      
      private var _viewCen:Number = NaN;
      
      private var _target2:Entity;
      
      private var w1:Body;
      
      private var w2:Body;
      
      public var fixed:Rectangle;
      
      private var _justMoveView:Boolean;
      
      public function Camera2(param1:DisplayObject, param2:Rectangle, param3:Rectangle)
      {
         super();
         _stagePort = param3;
         _viewPort = param2;
         _view = param1;
         _lockStagePort = new Rectangle();
      }
      
      public function get justMoveView() : Boolean
      {
         return _justMoveView;
      }
      
      public function follow(param1:Entity, param2:Entity) : void
      {
         this._target1 = param1;
         this._target2 = param2;
      }
      
      public function init(param1:Point, param2:Body, param3:Body) : void
      {
         this.w2 = param3;
         this.w1 = param2;
         update(param1);
      }
      
      public function removeW12() : void
      {
         this.w2 = null;
         this.w1 = null;
      }
      
      public function update(param1:Point) : void
      {
         var _loc2_:Rectangle = getRec(param1);
         var _loc3_:Rectangle = _loc2_.clone();
         if(_isInScreen == false)
         {
            if(_viewPort.x < _loc2_.x)
            {
               _viewPort.x += 10;
               _loc2_.x = _viewPort.x;
               if(_loc2_.x >= _loc3_.x)
               {
                  _loc2_.x = _loc3_.x;
                  _isInScreen = true;
               }
            }
         }
         if(fixed)
         {
            _loc2_.y = fixed.y;
         }
         _view.y = -_loc2_.y;
         _view.x = -_loc2_.x;
         _viewPort.x = _loc2_.x;
         _viewPort.y = _loc2_.y;
         if(_screenLeftX > 0)
         {
            _stagePort.x = _loc2_.x;
            if(_loc2_.x >= _screenLeftX)
            {
               _stagePort.x = _screenLeftX;
               _screenLeftX = 0;
            }
         }
      }
      
      private function getRec(param1:Point) : Rectangle
      {
         if(!param1)
         {
            return new Rectangle();
         }
         var _loc2_:Rectangle = new Rectangle(param1.x - _viewPort.width / 2,param1.y - _viewPort.height / 2,_viewPort.width,_viewPort.height);
         var _loc4_:Number = getMinX();
         var _loc3_:Number = getMaxX();
         if(_loc2_.x < _stagePort.x)
         {
            _loc2_.x = _stagePort.x;
         }
         else if(_loc2_.x + _loc2_.width > _stagePort.width)
         {
            _loc2_.x = _stagePort.width - _loc2_.width;
         }
         if(_loc2_.y < 0)
         {
            _loc2_.y = 0;
         }
         else if(_loc2_.y + _loc2_.height > _stagePort.height)
         {
            _loc2_.y = _stagePort.height - _loc2_.height;
         }
         if(_loc2_.x > _loc4_)
         {
            _loc2_.x = _loc4_;
         }
         else if(_loc2_.x + _loc2_.width < _loc3_)
         {
            _loc2_.x = _loc3_ - _loc2_.width;
         }
         if(_loc2_.x < _stagePort.x)
         {
            _loc2_.x = _stagePort.x;
         }
         else if(_loc2_.x + _loc2_.width > _stagePort.width)
         {
            _loc2_.x = _stagePort.width - _loc2_.width;
         }
         if(_loc2_.y < 0)
         {
            _loc2_.y = 0;
         }
         else if(_loc2_.y < _stagePort.y)
         {
            _loc2_.y = _stagePort.y;
         }
         else if(_loc2_.y + _loc2_.height > _stagePort.height)
         {
            _loc2_.y = _stagePort.height - _loc2_.height;
         }
         if(lockStagePort.size.length != 0 && !_justMoveView)
         {
            if(_loc2_.y < lockStagePort.y)
            {
               _loc2_.y = lockStagePort.y;
            }
         }
         return _loc2_;
      }
      
      private function getMaxX() : Number
      {
         var _loc1_:Number = NaN;
         if(_target1)
         {
            _loc1_ = _target1.position.x + 24.86;
         }
         if(_target2)
         {
            if(isNaN(_loc1_) == false)
            {
               if(_target2.position.x > _loc1_)
               {
                  _loc1_ = _target2.position.x + 24.86;
               }
            }
         }
         return _loc1_;
      }
      
      private function getMinX() : Number
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         if(_target1)
         {
            _loc2_ = _target1.position.x - 24.86;
         }
         if(_target2)
         {
            if(isNaN(_loc2_) == false)
            {
               _loc1_ = _target2.position.x - 24.86;
               if(_loc1_ < _loc2_)
               {
                  _loc2_ = _loc1_;
               }
            }
         }
         return _loc2_;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(w1 && !_justMoveView)
         {
            w1.position.x = _viewPort.x - 25;
         }
         if(w2 && !_justMoveView)
         {
            w2.position.x = _viewPort.x + _viewPort.width;
         }
         var _loc4_:Point = new Point();
         var _loc3_:Point = new Point();
         var _loc2_:Point = new Point();
         if(_target1 && _target1.isDie)
         {
            _target1 = null;
         }
         if(_target2 && _target2.isDie)
         {
            _target2 = null;
         }
         if(_target1 && _target2)
         {
            _loc3_ = new Point(_target1.position.x,_target1.position.y);
            update(_loc3_);
            return;
         }
         if(_target2)
         {
            _loc2_ = new Point(_target2.position.x,_target2.position.y);
            update(_loc2_);
         }
         if(_target1)
         {
            _loc3_ = new Point(_target1.position.x,_target1.position.y);
            update(_loc3_);
         }
      }
      
      public function inScreen(param1:Boolean, param2:Number) : void
      {
         var _loc4_:Point = null;
         var _loc3_:Rectangle = null;
         _isInScreen = true;
         _screenLeftX = param2;
         if(_target1)
         {
            _loc4_ = new Point(_target1.position.x,_target1.position.y);
            _loc3_ = getRec(_loc4_);
            _viewPort;
            if(_loc3_.x != _viewPort.x)
            {
               _isInScreen = false;
            }
         }
         if(_target1 && _target2)
         {
         }
      }
      
      public function get stagePort() : Rectangle
      {
         return _stagePort;
      }
      
      public function get viewPort() : Rectangle
      {
         return _viewPort;
      }
      
      public function get lockStagePort() : Rectangle
      {
         return _lockStagePort;
      }
      
      public function destroy() : void
      {
         _manrec = null;
         _stagePort = null;
         _target1 = null;
         _view = null;
         _viewPort = null;
      }
      
      public function JustMoveView(param1:Boolean) : void
      {
         _justMoveView = param1;
      }
   }
}

