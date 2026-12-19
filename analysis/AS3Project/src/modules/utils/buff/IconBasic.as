package modules.utils.buff
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   
   public class IconBasic extends Sprite
   {
      
      private var _deleted:Boolean;
      
      private var anchorX:Number;
      
      private var anchorY:Number;
      
      public function IconBasic(param1:String, param2:Number = 0, param3:Number = 0)
      {
         super();
         this.anchorY = param3;
         this.anchorX = param2;
         AssetManager.getIns().loadAsset(param1,"pic",onNormalLoadComplete);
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
         var _loc2_:Bitmap = new Bitmap();
         _loc2_.bitmapData = param1.data.bitmapData;
         _loc2_.x = -_loc2_.width * this.anchorX;
         _loc2_.y = -_loc2_.height * this.anchorY;
         addChild(_loc2_);
      }
      
      public function destroy() : void
      {
         this.removeChildren();
         this._deleted = true;
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

