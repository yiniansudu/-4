package modules.effect
{
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class EffectView extends BasicView
   {
      
      private var mc:MovieClip;
      
      private var _masksp:Sprite = new Sprite();
      
      public function EffectView()
      {
         _masksp.graphics.beginFill(0,0);
         _masksp.graphics.drawRect(0,0,940,590);
         super();
      }
      
      public function addData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:FrameLabel = null;
         var _loc2_:Object = null;
         this.removeMc();
         this.addChild(_masksp);
         mc = param1.effect;
         this.addChild(mc);
         mc.gotoAndPlay(param1.label);
         _loc4_ = 0;
         while(_loc4_ < mc.currentLabels.length)
         {
            _loc3_ = mc.currentLabels[_loc4_];
            if(_loc3_.name.substr(0,1) == "e")
            {
               mc.addFrameScript(_loc3_.frame - 1,stopHandler);
            }
            _loc4_++;
         }
         if(param1.other)
         {
            _loc2_ = param1.other;
            if(_loc2_.hasOwnProperty("x"))
            {
               mc.x = _loc2_.x;
            }
            if(_loc2_.hasOwnProperty("y"))
            {
               mc.y = _loc2_.y;
            }
         }
      }
      
      private function removeMc() : void
      {
         if(mc)
         {
            this.removeChild(mc);
            mc.stop();
            mc = null;
         }
         this.removeFromParent();
      }
      
      private function stopHandler() : void
      {
         this.removeMc();
         Unify.sendNotification("EFFECT_PLAY_COMPLETE");
      }
   }
}

