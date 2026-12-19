package dragonBones.display
{
   import dragonBones.Slot;
   import dragonBones.core.dragonBones_internal;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   
   use namespace dragonBones_internal;
   
   public class NativeSlot extends Slot
   {
      
      private var _nativeDisplay:DisplayObject;
      
      public function NativeSlot()
      {
         super(this);
         _nativeDisplay = null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _nativeDisplay = null;
      }
      
      override dragonBones_internal function updateDisplay(param1:Object) : void
      {
         _nativeDisplay = param1 as DisplayObject;
      }
      
      override dragonBones_internal function getDisplayIndex() : int
      {
         if(_nativeDisplay && _nativeDisplay.parent)
         {
            return _nativeDisplay.parent.getChildIndex(_nativeDisplay);
         }
         return -1;
      }
      
      override dragonBones_internal function addDisplayToContainer(param1:Object, param2:int = -1) : void
      {
         var _loc3_:DisplayObjectContainer = param1 as DisplayObjectContainer;
         if(_nativeDisplay && _loc3_)
         {
            if(param2 < 0)
            {
               _loc3_.addChild(_nativeDisplay);
            }
            else
            {
               _loc3_.addChildAt(_nativeDisplay,Math.min(param2,_loc3_.numChildren));
            }
         }
      }
      
      override dragonBones_internal function removeDisplayFromContainer() : void
      {
         if(_nativeDisplay && _nativeDisplay.parent)
         {
            _nativeDisplay.parent.removeChild(_nativeDisplay);
         }
      }
      
      override dragonBones_internal function updateTransform() : void
      {
         if(_nativeDisplay)
         {
            _nativeDisplay.transform.matrix = this._globalTransformMatrix;
         }
      }
      
      override dragonBones_internal function updateDisplayVisible(param1:Boolean) : void
      {
         if(_nativeDisplay)
         {
            _nativeDisplay.visible = this._parent.visible && this._visible && param1;
         }
      }
      
      override dragonBones_internal function updateDisplayColor(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number, param9:Boolean = false) : void
      {
         if(_nativeDisplay)
         {
            super.dragonBones_internal::updateDisplayColor(param1,param2,param3,param4,param5,param6,param7,param8,param9);
            _nativeDisplay.transform.colorTransform = _colorTransform;
         }
      }
      
      override dragonBones_internal function updateDisplayBlendMode(param1:String) : void
      {
         if(_nativeDisplay)
         {
            switch(blendMode)
            {
               case "add":
               case "alpha":
               case "darken":
               case "difference":
               case "erase":
               case "hardlight":
               case "invert":
               case "layer":
               case "lighten":
               case "multiply":
               case "normal":
               case "overlay":
               case "screen":
               case "shader":
               case "subtract":
                  _nativeDisplay.blendMode = blendMode;
            }
         }
      }
   }
}

