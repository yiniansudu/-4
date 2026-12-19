package com.game.engine.effects
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class Shake extends EventDispatcher implements IAnimatable
   {
      
      private var mcarr:Array;
      
      private var ar:Array;
      
      private var _updateInterval:uint;
      
      private var ww:Number;
      
      private var globalPo:Point;
      
      private var _oldMas:Vector.<Matrix> = new Vector.<Matrix>();
      
      private var _olma2:Matrix;
      
      public function Shake(param1:Array, param2:Point)
      {
         var _loc3_:int = 0;
         super();
         this.globalPo = param2;
         this.mcarr = param1;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _oldMas.push(mcarr[_loc3_].transform.matrix.clone());
            _loc3_++;
         }
         ar = [];
         init();
      }
      
      private function init() : void
      {
         start();
      }
      
      public function start() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = {};
            _loc1_ = 1;
            if(Math.random() < 0.5)
            {
               _loc1_ = -1;
            }
            _loc2_.offestY = Math.random() * 10 * _loc1_;
            ar.push(_loc2_);
            _loc3_++;
         }
         ar.push({
            "scale":1,
            "offestY":0
         });
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         update();
      }
      
      private function update() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Point = null;
         var _loc1_:Matrix = null;
         if(ar.length == 0)
         {
            destroy();
            return;
         }
         var _loc3_:Object = ar.shift();
         _loc4_ = 0;
         while(_loc4_ < mcarr.length)
         {
            _loc2_ = globalPo;
            _loc1_ = _oldMas[_loc4_].clone();
            _loc1_.ty = _oldMas[_loc4_].ty + _loc3_.offestY;
            mcarr[_loc4_].transform.matrix = _loc1_;
            _loc4_++;
         }
      }
      
      private function destroy() : void
      {
         dispatchEvent(new Event("clear"));
      }
   }
}

