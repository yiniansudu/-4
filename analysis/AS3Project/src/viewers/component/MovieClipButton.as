package viewers.component
{
   import com.game.utils.Filters;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.utils.getTimer;
   
   public class MovieClipButton extends EventDispatcher
   {
      
      private var mc:MovieClip;
      
      private var _firstCanEnter:Boolean;

      private var highlight:MovieClip;
      private var highlightStart:int;
      private var mapHint:Boolean;
      private var originalFilters:Array;
      private var halo:GlowFilter;
      
      private var _visible:Boolean;
      
      private var battle:Boolean;
      
      private var _selected:Boolean;
      
      public function MovieClipButton(param1:MovieClip, param2:Boolean = true)
      {
         super();
         this.battle = param2;
         param1.mouseChildren = false;
         param1.buttonMode = true;
         param1.stop();
         param1.cacheAsBitmap = true;
         this.mc = param1;
         param1.addEventListener("mouseOver",onMouserOver);
         param1.addEventListener("mouseOut",onMouserOut);
         param1.addEventListener("click",onClick);
      }
      
      public function get display() : MovieClip
      {
         return mc;
      }
      
      public function get visible() : Boolean
      {
         return _visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _visible = param1;
         mc.visible = param1;
      }
      
      public function showFirstCanEnter(onMap:Boolean = false) : void
      {
         stopHighlight();
         _firstCanEnter = true;
         mapHint = onMap;
         this.mc.gotoAndStop(2);
         for(var index:int = 0; index < mc.numChildren; index++)
         {
            var effect:MovieClip = mc.getChildAt(index) as MovieClip;
            if(effect && effect.totalFrames > 1)
            {
               highlight = effect;
               highlight.gotoAndStop(1);
               break;
            }
         }
         // The world map's second frame can be a Shape with no animated child.
         if(mapHint)
         {
            originalFilters = mc.filters;
            halo = new GlowFilter(0xFFCE36,0.5,16,16,2,2);
         }
         if(highlight || halo)
         {
            highlightStart = getTimer();
            advanceHighlight(null);
            mc.addEventListener(Event.ENTER_FRAME,advanceHighlight);
            mc.addEventListener(Event.REMOVED_FROM_STAGE,stopHighlight);
         }
      }

      private function advanceHighlight(event:Event) : void
      {
         var phase:uint = uint(getTimer() - highlightStart) % 2000;
         if(highlight)
         {
            var frame:int = 1 + int(phase * highlight.totalFrames / 2000);
            if(highlight.currentFrame != frame) highlight.gotoAndStop(frame);
         }
         if(halo)
         {
            var pulse:Number = 0.5 - 0.5 * Math.cos(phase * Math.PI / 1000);
            halo.alpha = 0.28 + 0.65 * pulse;
            halo.blurX = halo.blurY = 12 + 16 * pulse;
            mc.filters = originalFilters.concat(halo);
         }
      }

      private function stopHighlight(event:Event = null) : void
      {
         mc.removeEventListener(Event.ENTER_FRAME,advanceHighlight);
         mc.removeEventListener(Event.REMOVED_FROM_STAGE,stopHighlight);
         highlight = null;
         if(halo)
         {
            mc.filters = originalFilters;
            originalFilters = null;
            halo = null;
         }
      }
      
      public function removeFirstCanEnter() : void
      {
         stopHighlight();
         _firstCanEnter = false;
         this.mc.gotoAndStop(1);
      }
      
      public function getBattleID() : int
      {
         if(mc.name.indexOf("st") > -1)
         {
            return int(this.mc.name.substr(2));
         }
         return int(this.mc.name.substr(1));
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onMouserOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         if(_selected)
         {
            return;
         }
         stopHighlight();
         mc.gotoAndStop(3);
         if(battle && mc.parent)
         {
            _loc2_ = mc.parent as MovieClip;
            _loc2_.setChildIndex(mc,_loc2_.numChildren - 1);
            dispatchEvent(param1);
         }
      }
      
      protected function onMouserOut(param1:MouseEvent) : void
      {
         if(_selected)
         {
            return;
         }
         mc.gotoAndStop(1);
         if(battle && _firstCanEnter)
         {
            showFirstCanEnter(mapHint);
         }
      }
      
      public function enabled(param1:Boolean) : void
      {
         mc.mouseEnabled = mc.mouseChildren = param1;
         if(param1)
         {
         }
      }
      
      public function gray(param1:Boolean) : void
      {
         if(param1)
         {
            mc.filters = [Filters.grayFilter];
         }
         else
         {
            mc.filters = null;
         }
      }
      
      public function selected(param1:Boolean) : void
      {
         stopHighlight();
         _selected = param1;
         enabled(!param1);
         if(param1 == true)
         {
            mc.gotoAndStop(4);
         }
         else
         {
            mc.gotoAndStop(1);
         }
      }
      
      public function destroy() : void
      {
         if(mc)
         {
            stopHighlight();
            mc.removeEventListener("mouseOver",onMouserOver);
            mc.removeEventListener("mouseOut",onMouserOut);
            mc.removeEventListener("click",onClick);
         }
      }
      
      public function getTownID() : int
      {
         if(this.mc.name.indexOf("st") > -1)
         {
            return int(this.mc.name.substr(2));
         }
         return -1;
      }
      
      public function get mcName() : String
      {
         return this.mc.name;
      }
   }
}

