package com.game.view.component
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class Component extends Sprite implements IComponent
   {
      
      protected var _isDeleted:Boolean;
      
      public function Component()
      {
         super();
         initialization();
         this.addEventListener("addedToStage",onAddedToStageHandler);
      }
      
      public function get isDeleted() : Boolean
      {
         return _isDeleted;
      }
      
      private function onAddedToStageHandler(param1:Event) : void
      {
         this.removeEventListener("addedToStage",onAddedToStageHandler);
         init();
      }
      
      protected function init() : void
      {
      }
      
      public function destroy() : void
      {
         var _loc1_:* = undefined;
         while(this.numChildren > 0)
         {
            _loc1_ = this.removeChildAt(0);
            if(_loc1_ is MovieClip)
            {
               MovieClip(_loc1_).stop();
            }
            else if(_loc1_ is Bitmap)
            {
            }
         }
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         _isDeleted = true;
      }
      
      public function initialization() : void
      {
      }
   }
}

