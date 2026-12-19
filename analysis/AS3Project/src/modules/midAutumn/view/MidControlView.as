package modules.midAutumn.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import modules.basic.BasicView;
   
   public class MidControlView extends BasicView
   {
      
      public var points:Array = new Array(1,2,3,4,5,6);
      
      private var endSaizis:Vector.<MovieClip>;
      
      private var startSaizis:Vector.<MovieClip>;
      
      private var hand:MovieClip;
      
      private var bowlWidth:int = 200;
      
      private var bowlHeight:int = 100;
      
      private var randomSeats:Vector.<MovieClip>;
      
      private var index:int = 0;
      
      private var status:int = 0;
      
      private const EMPTY:int = 0;
      
      private const HAND:int = 1;
      
      private const SAIZI_FLOOR:int = 2;
      
      private const SAIZI_START:int = 3;
      
      private const SAIZI_MID:int = 4;
      
      private const SAIZI_STOP:int = 5;
      
      public function MidControlView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "midAutumn";
         mainPanel = getMovieClip("control_panel");
         endSaizis = new Vector.<MovieClip>();
         startSaizis = new Vector.<MovieClip>();
         this.addEventListener("enterFrame",onEnterFrame);
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < mainPanel.numChildren)
         {
            _loc1_ = mainPanel.getChildAt(_loc2_) as MovieClip;
            if(_loc1_)
            {
               _loc1_.visible = false;
               endSaizis.push(_loc1_);
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _loc1_ = getMovieClip("saizi");
            startSaizis.push(_loc1_);
            _loc2_++;
         }
         hand = getMovieClip("hand");
         hand.addFrameScript(hand.totalFrames - 1,stopHandler);
      }
      
      private function stopHandler() : void
      {
         hand.gotoAndStop(1);
         mainPanel.removeChild(hand);
         status = 2;
      }
      
      public function start() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < endSaizis.length)
         {
            endSaizis[_loc1_].visible = false;
            _loc1_++;
         }
         index = 0;
         status = 1;
      }
      
      private function saiziToFloor() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _loc1_ = startSaizis[_loc2_];
            _loc1_.x = Math.random() * 50 - 25;
            _loc1_.y = Math.random() * 50 - 25;
            _loc1_.ox = Math.random() * 30 - 15;
            _loc1_.oy = Math.random() * 30 - 15;
            mainPanel.addChild(_loc1_);
            _loc2_++;
         }
      }
      
      private function saiziToStart() : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Number = 0.9;
         var _loc4_:int = 20;
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            _loc3_ = startSaizis[_loc6_];
            _loc3_.x += _loc3_.ox;
            _loc3_.y += _loc3_.oy;
            if(_loc3_.x >= bowlWidth)
            {
               _loc3_.ox *= -_loc1_;
               _loc3_.x = bowlWidth;
            }
            if(_loc3_.x <= -bowlWidth)
            {
               _loc3_.ox *= -_loc1_;
               _loc3_.x = -bowlWidth;
            }
            if(_loc3_.y >= bowlHeight - _loc4_)
            {
               _loc3_.oy *= -_loc1_;
               _loc3_.y = bowlHeight - _loc4_;
            }
            if(_loc3_.y <= -bowlHeight - _loc4_)
            {
               _loc3_.oy *= -_loc1_;
               _loc3_.y = -bowlHeight - _loc4_;
               index = index + 1;
            }
            _loc6_++;
         }
         if(index >= 5)
         {
            _loc2_ = Math.random() * 5;
            randomSeats = new Vector.<MovieClip>();
            _loc6_ = 0;
            while(_loc6_ < 6)
            {
               _loc5_ = _loc6_ + _loc2_;
               randomSeats.push(endSaizis[_loc5_]);
               _loc6_++;
            }
            status = 4;
         }
      }
      
      private function saiziToMid() : void
      {
         var _loc7_:int = 0;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc7_ = 0;
         while(_loc7_ < 6)
         {
            _loc6_ = startSaizis[_loc7_].x;
            _loc5_ = startSaizis[_loc7_].y;
            _loc1_ = randomSeats[_loc7_].x;
            _loc4_ = randomSeats[_loc7_].y;
            _loc2_ = _loc1_ - _loc6_;
            _loc3_ = _loc4_ - _loc5_;
            startSaizis[_loc7_].x += _loc2_ / 10;
            startSaizis[_loc7_].y += _loc3_ / 10;
            if(Math.abs(_loc2_) <= 1 || Math.abs(_loc3_) <= 1)
            {
               status = 5;
            }
            _loc7_++;
         }
      }
      
      private function saiziToStop() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _loc1_ = startSaizis[_loc2_];
            mainPanel.removeChild(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            randomSeats[_loc2_].visible = true;
            randomSeats[_loc2_].gotoAndStop(points[_loc2_]);
            _loc2_++;
         }
         this.newDispatchEvent("BOBING_STOP");
      }
      
      private function showHand() : void
      {
         hand.gotoAndPlay(2);
         mainPanel.addChild(hand);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(status == 1)
         {
            status = 0;
            showHand();
         }
         else if(status == 2)
         {
            status = 3;
            saiziToFloor();
            this.newDispatchEvent("PLAY_MUSIC");
         }
         else if(status == 3)
         {
            saiziToStart();
         }
         else if(status == 4)
         {
            saiziToMid();
         }
         else if(status == 5)
         {
            status = 0;
            saiziToStop();
         }
      }
      
      override public function dispose() : void
      {
         this.removeEventListener("enterFrame",onEnterFrame);
      }
   }
}

