package com.game.engine.display
{
   import com.game.engine.textures.Texture;
   import flash.display.Bitmap;
   
   public class Image extends Bitmap
   {
      
      private var _texture:Texture;
      
      public function Image(param1:Texture)
      {
         super();
         _texture = param1;
         this.bitmapData = _texture.bd;
      }
   }
}

