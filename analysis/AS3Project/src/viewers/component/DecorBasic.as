package viewers.component
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.configs.DecorConfigVO;
   
   public class DecorBasic extends Sprite
   {
      
      public var config:DecorConfigVO;
      
      private var _deleted:Boolean;
      
      public function DecorBasic(param1:DecorConfigVO)
      {
         super();
         config = param1;
         AssetManager.getIns().loadAsset(param1.url,"swf",onNormalLoadComplete);
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      protected function onNormalLoadComplete(... rest) : void
      {
         if(this._deleted)
         {
            return;
         }
         onNormalLoadedAfter(rest[0]);
      }
      
      protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:Class = param1.loaderInfo.applicationDomain.getDefinition("idle") as Class;
         _loc4_ = 0;
         while(_loc4_ < this.config.targetNum)
         {
            _loc3_ = new _loc2_();
            addChild(_loc3_);
            _loc3_.cacheAsBitmap = true;
            _loc3_.mouseChildren = _loc3_.mouseEnabled = false;
            _loc3_.x = this.config.pos[_loc4_].x;
            _loc3_.y = this.config.pos[_loc4_].y;
            _loc4_++;
         }
      }
      
      public function destroy() : void
      {
         while(this.numChildren > 0)
         {
            MovieClip(this.getChildAt(0)).stop();
            this.removeChildAt(0);
         }
         this.removeChildren();
         this._deleted = true;
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

