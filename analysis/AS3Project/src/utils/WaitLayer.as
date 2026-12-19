package utils
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import models.GameData;
   
   public class WaitLayer
   {
      
      private static var _ins:WaitLayer;
      
      private static var count:int = 0;
      
      private var ins:Sprite;
      
      public function WaitLayer()
      {
         super();
         this.ins = new Sprite();
         var _loc1_:BitmapData = new BitmapData(2,2,true,0);
         this.ins.addChild(new Bitmap(_loc1_));
         ins.width = 940;
         ins.height = 590;
      }
      
      public static function getIns() : WaitLayer
      {
         if(!_ins)
         {
            _ins = new WaitLayer();
         }
         return _ins;
      }
      
      public static function Show() : void
      {
         GameData.stage.addChild(WaitLayer.getIns().ins);
         count = count + 1;
      }
      
      public static function Remove() : void
      {
         count = count - 1;
         if(count <= 0 && GameData.stage.contains(WaitLayer.getIns().ins))
         {
            GameData.stage.removeChild(WaitLayer.getIns().ins);
         }
      }
   }
}

