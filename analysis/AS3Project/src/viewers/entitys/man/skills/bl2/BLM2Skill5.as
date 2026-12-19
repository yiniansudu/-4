package viewers.entitys.man.skills.bl2
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.BLM2Entity;
   
   public class BLM2Skill5 extends Sprite implements IAnimatable
   {
      
      private var _class:Class;
      
      private var skill:SkillConfigVO;
      
      private var _master:BLM2Entity;
      
      private var _mcs:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var _nowTimes:Array = [];
      
      public var Empty:Boolean;
      
      private var _direction:int;
      
      private var ind:int = 0;
      
      private var _speed:Number;
      
      private var _arrowTotal:int = 3;
      
      public function BLM2Skill5(param1:Class, param2:SkillConfigVO, param3:BLM2Entity, param4:Boolean, param5:Boolean)
      {
         super();
         this._master = param3;
         this.skill = param2;
         this._class = param1;
         updateAwake2(param4,param5);
         init();
         start();
      }
      
      private function init() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < _arrowTotal)
         {
            _loc1_ = new _class();
            this.addChild(_loc1_);
            if(_loc2_ == 0)
            {
               _loc1_.x = -95;
               _loc1_.y = -43;
            }
            else if(_loc2_ == 1)
            {
               _loc1_.scaleX = _loc1_.scaleY = 0.95;
               _loc1_.x = -48;
               _loc1_.y = -77;
            }
            else if(_loc2_ == 2)
            {
               _loc1_.scaleX = _loc1_.scaleY = 0.9;
               _loc1_.x = 0;
               _loc1_.y = -77;
            }
            else if(_loc2_ == 3)
            {
               _loc1_.scaleX = _loc1_.scaleY = 0.9;
               _loc1_.x = 45;
               _loc1_.y = -54;
            }
            _mcs.push(_loc1_);
            _nowTimes.push({
               "n":-1,
               "t":3333
            });
            _loc2_++;
         }
      }
      
      public function addXP(param1:Number) : void
      {
         addMcTime(param1);
      }
      
      public function ReStart() : void
      {
         start();
      }
      
      private function start() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         if(_arrowTotal != _mcs.length)
         {
            for each(var _loc2_:MovieClip in _mcs)
            {
               if(_loc2_.parent && _loc2_.parent.contains(_loc2_))
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
            }
            _mcs.length = 0;
            _nowTimes.length = 0;
            init();
         }
         _loc3_ = 0;
         while(_loc3_ < _mcs.length)
         {
            _loc1_ = _mcs[_loc3_];
            _loc1_.gotoAndStop(1);
            _loc1_.visible = true;
            _nowTimes[_loc3_].n = -1;
            _loc3_++;
         }
         _nowTimes[0].n = 0;
         Empty = false;
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         addMcTime(11.1);
         updateMcFrame();
         follow();
      }
      
      private function addMcTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < _mcs.length)
         {
            _loc2_ = _nowTimes[_loc3_];
            if(_loc2_.n != _loc2_.t)
            {
               _loc2_.n += param1 * _speed;
               if(_loc2_.n >= _loc2_.t)
               {
                  _loc2_.n = _loc2_.t;
               }
               break;
            }
            _loc3_++;
         }
      }
      
      private function updateMcFrame() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _mcs.length)
         {
            _loc3_ = _nowTimes[_loc4_];
            _loc2_ = _mcs[_loc4_];
            _loc1_ = _loc3_.n / _loc3_.t * _loc2_.totalFrames;
            _loc2_.gotoAndStop(_loc1_);
            _loc4_++;
         }
      }
      
      public function follow() : void
      {
         var _loc1_:int = 0;
         if(this._direction != _master.direction)
         {
            this.scaleX = _master.direction;
         }
         try
         {
            _loc1_ = _master.display.parent.getChildIndex(_master.display);
            if(this.ind != _loc1_ - 1)
            {
               this.ind = _loc1_ - 1;
               if(this.ind == -1)
               {
                  this.ind = 0;
               }
               this.parent.setChildIndex(this,ind);
            }
         }
         catch(error:Error)
         {
            trace(error);
         }
         this.x = _master.position.x;
         this.y = _master.position.y;
         this._direction = _master.direction;
      }
      
      public function canShoot() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < _mcs.length)
         {
            _loc1_ = _mcs[_loc2_];
            if(_loc1_ && _loc1_.visible && _loc1_.currentFrame == _loc1_.totalFrames)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function toShoot() : void
      {
         var _loc5_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _mcs.length)
         {
            _loc1_ = _mcs[_loc5_];
            if(_loc1_ && _loc1_.visible && _loc1_.currentFrame == _loc1_.totalFrames)
            {
               _loc1_.visible = false;
               _master.addSkill5_3(new Vector2D(_loc1_.x,_loc1_.y));
               break;
            }
            _loc5_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _mcs.length)
         {
            _loc3_ = _mcs[_loc4_];
            if(_loc3_ && _loc3_.visible == false)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         if(_loc2_ == _mcs.length)
         {
            Empty = true;
         }
      }
      
      public function destroy() : void
      {
         try
         {
            GameFrame.juggler.remove(this);
         }
         catch(error:Error)
         {
         }
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      public function updateAwake2(param1:Boolean, param2:Boolean) : void
      {
         _arrowTotal = 3;
         if(param1)
         {
            _arrowTotal = 4;
         }
         _speed = 1;
         if(param2)
         {
            _speed = 2;
         }
      }
   }
}

