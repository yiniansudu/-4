package viewers.container.map
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.view.component.Component;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.configs.DecorConfigVO;
   import viewers.component.DecorBasic;
   
   public class FrontGroundContainer extends Component implements IAnimatable
   {
      
      private var _width:Number = 0;
      
      private var _height:Number = 0;
      
      private var _bg1:Sprite;
      
      private var _tmxLayers:Vector.<TMXLayer> = new Vector.<TMXLayer>();
      
      private var _fixLayers:Vector.<TMXLayer> = new Vector.<TMXLayer>();
      
      private var _lastP:Point = new Point();
      
      private var _speedX2:Number = 1.2;
      
      private var _speedX3:Number = 1.1;
      
      private var _decors:Vector.<DecorBasic> = new Vector.<DecorBasic>();
      
      private var fixedX:Boolean;
      
      public function FrontGroundContainer()
      {
         super();
         _bg1 = new Sprite();
         addChild(_bg1);
      }
      
      public function get tmxLayers() : Vector.<TMXLayer>
      {
         return _tmxLayers;
      }
      
      public function add(param1:TMXLayer) : void
      {
         var _loc2_:Number = NaN;
         _tmxLayers.push(param1);
         if(param1.properties["x"])
         {
            param1.x = param1.properties["x"];
         }
         if(param1.properties["y"])
         {
            param1.y = param1.properties["y"];
         }
         if(param1.name.indexOf("front1") >= 0)
         {
            if(param1.properties.hasOwnProperty("speedX"))
            {
               _speedX2 = param1.properties.speedX;
            }
            if(param1.properties.hasOwnProperty("fixedX"))
            {
               fixedX = param1.properties.fixedX;
            }
            _bg1.addChildAt(param1,0);
            _loc2_ = param1.x + param1.width;
            if(_loc2_ > _width)
            {
               _width = _loc2_;
            }
            if(param1.y + param1.height > _height)
            {
               _height = param1.y + param1.height;
            }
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
         _bg1.x = 0;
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
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point());
         if(_loc2_.equals(_lastP))
         {
            return;
         }
         var _loc3_:Number = -_loc2_.x / _speedX3;
         var _loc4_:Number = -_loc2_.x / _speedX2;
         if(_speedX2 == 0)
         {
            _loc4_ = 0;
         }
         _lastP = _loc2_;
         if(fixedX)
         {
            _bg1.x = -_loc2_.x;
         }
      }
      
      public function addChildDec(param1:DecorBasic, param2:Sprite) : void
      {
         var _loc3_:int = 0;
         if(param1.config.replace > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _decors.length)
            {
               if(_decors[_loc3_].config.type == param1.config.type)
               {
                  _decors[_loc3_].destroy();
                  _decors.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
         }
         _decors.push(param1);
         param2.addChild(param1);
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
   }
}

