package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.geom.Point;
   import viewers.entitys.man.RoleEntity;
   
   public class FlyItemEntity extends DropEntity
   {
      
      private var _seekTarget:RoleEntity;
      
      public function FlyItemEntity()
      {
         super();
      }
      
      public function flyTo(param1:Point) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.position.x > param1.x)
         {
            _loc3_ = param1.x + (this.position.x - param1.x) / 2;
         }
         else
         {
            _loc3_ = this.position.x + (param1.x - position.x) / 2;
         }
         if(param1.y > this.position.y)
         {
            _loc2_ = this.position.y + (param1.y - this.position.y) / 2;
         }
         else
         {
            _loc2_ = this.position.y + (param1.y - this.position.y) / 2;
         }
         TweenMax.to(_display,2,{
            "bezierThrough":[{
               "x":_loc3_,
               "y":_loc2_
            },{
               "x":param1.x,
               "y":param1.y
            }],
            "ease":Cubic.easeOut,
            "onComplete":destory
         });
      }
      
      override public function destory() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         super.destory();
      }
      
      public function follow(param1:RoleEntity) : void
      {
         _seekTarget = param1;
         TweenMax.to(_display,1,{
            "x":this.position.x,
            "y":this.position.y - 50,
            "onComplete":onFlyUpComplete
         });
      }
      
      private function onFlyUpComplete() : void
      {
         _position.x = this._display.x;
         _position.y = this._display.y;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc6_:Number = NaN;
         var _loc2_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc4_:Vector2D = null;
         super.advanceTime(param1);
         if(_seekTarget && _seekTarget.body)
         {
            _loc3_ = new Vector2D();
            _loc3_.x = _seekTarget.position.x;
            _loc3_.y = _seekTarget.position.y - 55;
            _loc6_ = 20;
            _loc2_ = _loc3_.subtract(position);
            _loc5_ = _loc2_.length;
            _loc4_ = _loc2_.clone();
            _loc4_ = _loc4_.normalize();
            _loc4_ = _loc4_.multiply(_loc6_);
            _position.x += _loc4_.x;
            _position.y += _loc4_.y;
            updateDisplay();
            if(_loc2_.length <= 10)
            {
               _loc4_.x = _loc4_.y = 0;
               destory();
            }
         }
         else
         {
            destory();
         }
      }
      
      override public function updateDisplay() : void
      {
         display.x = _position.x;
         display.y = _position.y;
      }
   }
}

