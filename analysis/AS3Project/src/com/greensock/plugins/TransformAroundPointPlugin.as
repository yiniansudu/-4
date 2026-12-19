package com.greensock.plugins
{
   import com.greensock.*;
   import com.greensock.core.*;
   import flash.display.*;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   
   public class TransformAroundPointPlugin extends TweenPlugin
   {
      
      public static const API:Number = 1;
      
      private static var _classInitted:Boolean;
      
      private static var _isFlex:Boolean;
      
      protected var _target:DisplayObject;
      
      protected var _local:Point;
      
      protected var _point:Point;
      
      protected var _shortRotation:ShortRotationPlugin;
      
      protected var _proxy:DisplayObject;
      
      protected var _proxySizeData:Object;
      
      protected var _useAddElement:Boolean;
      
      public function TransformAroundPointPlugin()
      {
         super();
         this.propName = "transformAroundPoint";
         this.overwriteProps = ["x","y"];
         this.priority = -1;
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc9_:Matrix = null;
         var _loc11_:Point = null;
         var _loc6_:Rectangle = null;
         var _loc12_:Sprite = null;
         var _loc13_:Sprite = null;
         var _loc10_:* = null;
         var _loc7_:String = null;
         var _loc14_:String = null;
         var _loc4_:Object = null;
         var _loc8_:Number = NaN;
         var _loc5_:Number = NaN;
         if(!(param2.point is Point))
         {
            return false;
         }
         _target = param1 as DisplayObject;
         if(param2.pointIsLocal == true)
         {
            _local = param2.point.clone();
            _point = _target.parent.globalToLocal(_target.localToGlobal(_local));
         }
         else
         {
            _point = param2.point.clone();
            _local = _target.globalToLocal(_target.parent.localToGlobal(_point));
         }
         if(!_classInitted)
         {
            try
            {
               _isFlex = Boolean(getDefinitionByName("mx.managers.SystemManager"));
            }
            catch(e:Error)
            {
               _isFlex = false;
            }
            _classInitted = true;
         }
         if((!isNaN(param2.width) || !isNaN(param2.height)) && _target.parent != null)
         {
            _loc9_ = _target.transform.matrix;
            _loc11_ = _target.parent.globalToLocal(_target.localToGlobal(new Point(100,100)));
            _target.width *= 2;
            if(_loc11_.x == _target.parent.globalToLocal(_target.localToGlobal(new Point(100,100))).x)
            {
               _proxy = _target;
               _target.rotation = 0;
               _proxySizeData = {};
               if(!isNaN(param2.width))
               {
                  addTween(_proxySizeData,"width",_target.width / 2,param2.width,"width");
               }
               if(!isNaN(param2.height))
               {
                  addTween(_proxySizeData,"height",_target.height,param2.height,"height");
               }
               _loc6_ = _target.getBounds(_target);
               _loc12_ = new Sprite();
               _loc13_ = _isFlex ? new (getDefinitionByName("mx.core.UIComponent"))() : new Sprite();
               _loc13_.addChild(_loc12_);
               _loc13_.visible = false;
               _useAddElement = _isFlex && _proxy.parent.hasOwnProperty("addElement");
               if(_useAddElement)
               {
                  Object(_proxy.parent).addElement(_loc13_);
               }
               else
               {
                  _proxy.parent.addChild(_loc13_);
               }
               _target = _loc12_;
               _loc12_.graphics.beginFill(255,0.4);
               _loc12_.graphics.drawRect(_loc6_.x,_loc6_.y,_loc6_.width,_loc6_.height);
               _loc12_.graphics.endFill();
               _proxy.width /= 2;
               _loc12_.transform.matrix = _target.transform.matrix = _loc9_;
            }
            else
            {
               _target.width /= 2;
               _target.transform.matrix = _loc9_;
            }
         }
         for(_loc14_ in param2)
         {
            if(!(_loc14_ == "point" || _loc14_ == "pointIsLocal"))
            {
               if(_loc14_ == "shortRotation")
               {
                  _shortRotation = new ShortRotationPlugin();
                  _shortRotation.onInitTween(_target,param2[_loc14_],param3);
                  addTween(_shortRotation,"changeFactor",0,1,"shortRotation");
                  for(_loc7_ in param2[_loc14_])
                  {
                     this.overwriteProps[this.overwriteProps.length] = _loc7_;
                  }
               }
               else if(_loc14_ == "x" || _loc14_ == "y")
               {
                  addTween(_point,_loc14_,_point[_loc14_],param2[_loc14_],_loc14_);
               }
               else if(_loc14_ == "scale")
               {
                  addTween(_target,"scaleX",_target.scaleX,param2.scale,"scaleX");
                  addTween(_target,"scaleY",_target.scaleY,param2.scale,"scaleY");
                  this.overwriteProps[this.overwriteProps.length] = "scaleX";
                  this.overwriteProps[this.overwriteProps.length] = "scaleY";
               }
               else if(!((_loc14_ == "width" || _loc14_ == "height") && _proxy != null))
               {
                  addTween(_target,_loc14_,_target[_loc14_],param2[_loc14_],_loc14_);
                  this.overwriteProps[this.overwriteProps.length] = _loc14_;
               }
            }
         }
         if(param3 != null)
         {
            _loc4_ = param3.vars;
            if("x" in _loc4_ || "y" in _loc4_)
            {
               if("x" in _loc4_)
               {
                  _loc5_ = Number(typeof _loc4_.x == "number" ? _loc4_.x : _target.x + Number(_loc4_.x));
               }
               if("y" in _loc4_)
               {
                  _loc8_ = Number(typeof _loc4_.y == "number" ? _loc4_.y : _target.y + Number(_loc4_.y));
               }
               param3.killVars({
                  "x":true,
                  "y":true
               },false);
               this.changeFactor = 1;
               if(!isNaN(_loc5_))
               {
                  addTween(_point,"x",_point.x,_point.x + (_loc5_ - _target.x),"x");
               }
               if(!isNaN(_loc8_))
               {
                  addTween(_point,"y",_point.y,_point.y + (_loc8_ - _target.y),"y");
               }
               this.changeFactor = 0;
            }
         }
         return true;
      }
      
      override public function killProps(param1:Object) : void
      {
         if(_shortRotation != null)
         {
            _shortRotation.killProps(param1);
            if(_shortRotation.overwriteProps.length == 0)
            {
               param1.shortRotation = true;
            }
         }
         super.killProps(param1);
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc5_:PropTween = null;
         var _loc4_:Point = null;
         var _loc3_:Number = NaN;
         if(_proxy != null && _proxy.parent != null)
         {
            if(_useAddElement)
            {
               Object(_proxy.parent).addElement(_target.parent);
            }
            else
            {
               _proxy.parent.addChild(_target.parent);
            }
         }
         if(_target.parent)
         {
            var _loc7_:int = int(_tweens.length);
            if(this.round)
            {
               while(--_loc7_ > -1)
               {
                  _loc5_ = _tweens[_loc7_];
                  _loc2_ = _loc5_.start + _loc5_.change * param1;
                  _loc5_.target[_loc5_.property] = _loc2_ > 0 ? int(_loc2_ + 0.5) : int(_loc2_ - 0.5);
               }
               _loc4_ = _target.parent.globalToLocal(_target.localToGlobal(_local));
               _loc8_ = _target.x + _point.x - _loc4_.x;
               _loc6_ = _target.y + _point.y - _loc4_.y;
               _target.x = _loc8_ > 0 ? int(_loc8_ + 0.5) : int(_loc8_ - 0.5);
               _target.y = _loc6_ > 0 ? int(_loc6_ + 0.5) : int(_loc6_ - 0.5);
            }
            else
            {
               while(--_loc7_ > -1)
               {
                  _loc5_ = _tweens[_loc7_];
                  _loc5_.target[_loc5_.property] = _loc5_.start + _loc5_.change * param1;
               }
               _loc4_ = _target.parent.globalToLocal(_target.localToGlobal(_local));
               _target.x += _point.x - _loc4_.x;
               _target.y += _point.y - _loc4_.y;
            }
         }
         _changeFactor = param1;
         if(_proxy != null && _proxy.parent != null)
         {
            _loc3_ = _target.rotation;
            _proxy.rotation = _target.rotation = 0;
            if(_proxySizeData.width != undefined)
            {
               _proxy.width = _target.width = _proxySizeData.width;
            }
            if(_proxySizeData.height != undefined)
            {
               _proxy.height = _target.height = _proxySizeData.height;
            }
            _proxy.rotation = _target.rotation = _loc3_;
            _loc4_ = _target.parent.globalToLocal(_target.localToGlobal(_local));
            _loc8_ = _target.x + _point.x - _loc4_.x;
            _loc6_ = _target.y + _point.y - _loc4_.y;
            if(this.round)
            {
               _proxy.x = _loc8_ > 0 ? int(_loc8_ + 0.5) : int(_loc8_ - 0.5);
               _proxy.y = _loc6_ > 0 ? int(_loc6_ + 0.5) : int(_loc6_ - 0.5);
            }
            else
            {
               _proxy.x = _loc8_;
               _proxy.y = _loc6_;
            }
            if(_useAddElement)
            {
               Object(_proxy.parent).removeElement(_target.parent);
            }
            else
            {
               _proxy.parent.removeChild(_target.parent);
            }
         }
      }
   }
}

