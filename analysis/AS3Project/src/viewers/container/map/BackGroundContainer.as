package viewers.container.map
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import com.game.view.component.Component;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.configs.DecorConfigVO;
   import viewers.component.DecorBasic;
   
   public class BackGroundContainer extends Component implements IAnimatable
   {
      
      private var _width:Number = 0;
      
      private var _height:Number = 0;
      
      private var _bg1:Sprite;
      
      private var _bg2:Sprite;
      
      private var _bg3:Sprite;
      
      private var _tmxLayers:Vector.<TMXLayer> = new Vector.<TMXLayer>();
      
      private var _fixLayers:Vector.<TMXLayer> = new Vector.<TMXLayer>();
      
      private var _lastP:Point = new Point();
      
      private var _speedX2:Number = 1.2;
      
      private var _speedX3:Number = 1.1;
      
      private var _speedY2:Number = 6;
      
      private var _speedY3:Number = 6;
      
      private var _decors:Vector.<DecorBasic> = new Vector.<DecorBasic>();
      
      public function BackGroundContainer()
      {
         super();
         _bg1 = new Sprite();
         _bg2 = new Sprite();
         _bg3 = new Sprite();
         addChild(_bg3);
         addChild(_bg2);
         addChild(_bg1);
      }
      
      public function get bg3() : Sprite
      {
         return _bg3;
      }
      
      public function get tmxLayers() : Vector.<TMXLayer>
      {
         return _tmxLayers;
      }
      
      public function get bg2() : Sprite
      {
         return _bg2;
      }
      
      public function add(param1:TMXLayer) : void
      {
         _tmxLayers.push(param1);
         if(param1.properties["x"])
         {
            param1.x = param1.properties["x"];
         }
         if(param1.properties["y"])
         {
            param1.y = param1.properties["y"];
         }
         if(param1.name.indexOf("bg2") >= 0)
         {
            if(param1.properties.hasOwnProperty("speedX"))
            {
               _speedX2 = param1.properties.speedX;
            }
            if(param1.properties.hasOwnProperty("speedY"))
            {
               _speedY2 = param1.properties.speedY;
            }
            _bg2.addChildAt(param1,0);
         }
         else if(param1.name.indexOf("bg1") >= 0)
         {
            _bg1.addChild(param1);
         }
         else if(param1.name.indexOf("bg3") >= 0)
         {
            if(param1.properties.hasOwnProperty("speedX"))
            {
               _speedX3 = param1.properties.speedX;
            }
            if(param1.properties.hasOwnProperty("speedY"))
            {
               _speedY3 = param1.properties.speedY;
            }
            _bg3.addChild(param1);
         }
         else
         {
            addChild(param1);
         }
         var _loc2_:Number = param1.x + param1.width;
         if(_loc2_ > _width)
         {
            _width = _loc2_;
         }
         if(param1.y + param1.height > _height)
         {
            _height = param1.y + param1.height;
         }
      }
      
      override public function get width() : Number
      {
         return _width;
      }
      
      override public function get height() : Number
      {
         return _height;
      }
      
      public function get bg1() : Sprite
      {
         return _bg1;
      }
      
      public function reset() : void
      {
         _bg2.x = 0;
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TMXLayer = null;
         super.destroy();
         _loc2_ = 0;
         while(_loc2_ < _tmxLayers.length)
         {
            _loc1_ = _tmxLayers[_loc2_];
            _loc1_.destroy();
            _tmxLayers[_loc2_] = null;
            _loc2_++;
         }
         _tmxLayers = null;
         _bg1 = null;
         _bg2 = null;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:TMXLayer = null;
         var _loc6_:int = 0;
         while(_loc6_ < _bg1.numChildren)
         {
            _loc3_ = _bg1.getChildAt(_loc6_) as TMXLayer;
            if(_loc3_ && _loc3_.properties.hasOwnProperty("moveXSpeed"))
            {
               _loc3_.moveX();
            }
            _loc6_++;
         }
         var _loc2_:Point = this.localToGlobal(new Point());
         if(_loc2_.equals(_lastP))
         {
         }
         var _loc4_:Number = -_loc2_.x / _speedX3;
         var _loc5_:Number = -_loc2_.x / _speedX2;
         if(_speedX3 == 0)
         {
            _loc4_ = 0;
         }
         if(_speedX2 == 0)
         {
            _loc5_ = 0;
         }
         if(_loc4_ != _lastP.x)
         {
         }
         if(_bg2.x != _loc5_)
         {
            _bg2.x = _loc5_;
         }
         if(_bg3.x != _loc4_)
         {
            _bg3.x = _loc4_;
         }
         if(_speedY3 != 0)
         {
            _bg3.y = -_loc2_.y / _speedY3;
         }
         if(_speedY2 != 0)
         {
            _bg2.y = -_loc2_.y / _speedY2;
         }
         _lastP = _loc2_;
      }
      
      public function addChildDec(param1:DecorBasic, param2:Sprite) : void
      {
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:DecorBasic = null;
         var _loc10_:int = 0;
         var _loc5_:DecorBasic = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         if(param1.config.replace > 0)
         {
            _loc11_ = 0;
            while(_loc11_ < _decors.length)
            {
               if(_decors[_loc11_].config.type == param1.config.type)
               {
                  _decors[_loc11_].destroy();
                  _decors.splice(_loc11_,1);
                  break;
               }
               _loc11_++;
            }
         }
         _decors.push(param1);
         param2.addChild(param1);
         var _loc9_:int = 0;
         var _loc3_:Array = [];
         while(_loc9_ < param2.numChildren)
         {
            if(param2.getChildAt(_loc9_) is DecorBasic)
            {
               _loc3_.push(param2.getChildAt(_loc9_));
            }
            _loc9_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc8_];
            _loc10_ = 0;
            while(_loc10_ < _loc3_.length)
            {
               _loc5_ = _loc3_[_loc10_];
               if(_loc6_.config.id != _loc5_.config.id)
               {
                  _loc4_ = param2.getChildIndex(_loc6_);
                  _loc7_ = param2.getChildIndex(_loc5_);
                  if(_loc4_ < _loc7_ && _loc6_.config.index > _loc5_.config.index)
                  {
                     param2.swapChildren(_loc6_,_loc5_);
                  }
               }
               _loc10_++;
            }
            _loc8_++;
         }
      }
      
      public function removeChildDec(param1:DecorConfigVO) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _decors.length)
         {
            if(_decors[_loc2_].config.id == param1.id)
            {
               _decors[_loc2_].destroy();
               _decors.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      public function doAdvanceTime(param1:Vector2D) : void
      {
         this.x += param1.x;
         this.y += param1.y;
      }
   }
}

