package com.game.engine.animation
{
   import com.game.engine.core.GameFrame;
   import dragonBones.Armature;
   
   public class IArmature implements IAnimatable
   {
      
      private var _ar:Armature;
      
      public function IArmature(param1:Armature)
      {
         super();
         this._ar = param1;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
      }
      
      public function get ar() : Armature
      {
         return _ar;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(this.ar)
         {
            this.ar.advanceTime(param1 / 1000);
         }
      }
      
      public function destroy() : void
      {
         if(this.ar)
         {
            this.ar.dispose();
         }
         this._ar = null;
      }
   }
}

