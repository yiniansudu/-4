package viewers.component
{
   import com.game.engine.display.Image;
   import com.game.engine.textures.Texture;
   import com.greensock.TweenLite;
   import flash.display.BitmapData;
   
   public class WuShuanImage extends Image
   {
      
      private var isUseBitmapdata:Boolean;
      
      public function WuShuanImage(param1:Texture)
      {
         super(param1);
         var _loc2_:TweenLite = TweenLite.to(this,1,{
            "alpha":0,
            "onComplete":onc
         });
      }
      
      public function setBd(param1:BitmapData) : void
      {
         if(this.bitmapData)
         {
            this.bitmapData.dispose();
            this.bitmapData = null;
         }
         this.bitmapData = param1;
         this.isUseBitmapdata = true;
      }
      
      private function onc() : void
      {
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         if(this.isUseBitmapdata)
         {
            this.bitmapData.dispose();
         }
      }
   }
}

