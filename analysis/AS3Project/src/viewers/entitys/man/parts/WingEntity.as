package viewers.entitys.man.parts
{
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   
   public class WingEntity
   {
      
      private var _mc:MovieClip;
      
      private var _direction:int;
      
      private var _display:Sprite = new Sprite();
      
      private var wingChangeByRole:Boolean;
      
      private var charId:int;
      
      public function WingEntity()
      {
         super();
      }
      
      public function get display() : Sprite
      {
         return _display;
      }
      
      public function setResUrl(param1:String, param2:int, param3:Boolean = false) : void
      {
         this.charId = param2;
         this.wingChangeByRole = param3;
         AssetManager.getIns().loadAsset(param1,"swf",onc);
      }
      
      private function onc(... rest) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:AssetItem = rest[0];
         var _loc7_:String = "idle";
         if(this.wingChangeByRole)
         {
            _loc3_ = [[2001,2006,2011],[2002,2007,2012],[2003,2008,2013],[2004,2009,2014],[2005,2010,2015],[20001,20006,20011],[20002,20007,20012]];
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               _loc6_ = _loc3_[_loc8_];
               if(_loc6_.indexOf(this.charId) > -1)
               {
                  _loc4_ = _loc8_ + 1;
               }
               _loc8_++;
            }
            _loc7_ += _loc4_;
         }
         var _loc2_:Class = _loc5_.loaderInfo.applicationDomain.getDefinition(_loc7_) as Class;
         this.display.addChild(new _loc2_());
         this.display.mouseEnabled = this.display.mouseChildren = false;
      }
      
      public function updateDirection(param1:int) : void
      {
         if(this._direction == param1)
         {
            return;
         }
         this._direction = param1;
         if(!this.display)
         {
         }
      }
      
      public function buildBy(param1:MovieClip) : void
      {
         if(_mc)
         {
            _mc.gotoAndStop(1);
         }
         _mc = param1;
      }
      
      public function advanceTime(param1:int, param2:BitmapSprite) : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:Matrix = null;
         if(!param2)
         {
            return;
         }
         if(param2.contains(param2) == false)
         {
         }
         param2 = this.display.parent as BitmapSprite;
         if(!param2)
         {
            return;
         }
         var _loc3_:int = 1;
         if(param2)
         {
            _loc3_ = param2.currentFrame + 1;
         }
         if(_mc)
         {
            _mc.gotoAndStop(_loc3_);
            if(_mc.numChildren > 0)
            {
               _loc4_ = _mc.getChildAt(0) as MovieClip;
            }
            else
            {
               SimpleTextLog.getIns().log2("(_mc.numChildren=0",_mc);
            }
            if(_loc4_)
            {
               _loc5_ = _loc4_.transform.matrix.clone();
               display.transform.matrix = _loc5_;
               this.display.alpha = _loc4_.alpha;
            }
         }
      }
      
      public function updateMatrix(param1:MovieClip) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Matrix = null;
         if(param1.numChildren > 0)
         {
            _loc2_ = param1.getChildAt(0) as MovieClip;
         }
         else
         {
            SimpleTextLog.getIns().log2("(_mc.numChildren=0",_mc);
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.transform.matrix.clone();
            display.transform.matrix = _loc3_;
            this.display.alpha = _loc2_.alpha;
         }
      }
      
      public function destroy() : void
      {
         if(_mc)
         {
            _mc.stop();
         }
         this.display.removeChildren();
         if(this.display.parent && this.display.parent.contains(this.display))
         {
            this.display.parent.removeChild(this.display);
         }
      }
   }
}

