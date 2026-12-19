package modules.utils.prop
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   
   public class PropList
   {
      
      public static const data:Dictionary = new Dictionary();
      
      public static const dataSkill:Dictionary = new Dictionary();
      
      public static const dataActivity:Dictionary = new Dictionary();
      
      public static const dataBuff:Dictionary = new Dictionary();
      
      public static const dataTask:Dictionary = new Dictionary();
      
      public static const dataNpc:Dictionary = new Dictionary();
      
      public static const dataGrid:Dictionary = new Dictionary();
      
      public static const dataPetHead:Dictionary = new Dictionary();
      
      public static const dataIcon:Dictionary = new Dictionary();
      
      public function PropList()
      {
         super();
      }
      
      public static function getClone(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = data[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(50,50);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneSkill(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataSkill[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(50,50);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneActivity(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataActivity[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(50,50);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneBuff(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataBuff[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(30,30);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneTask(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataTask[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(30,30);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneNpc(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataNpc[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(30,30);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneGrid(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataGrid[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(30,30);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getClonePetHead(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataPetHead[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(30,30);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneIcon(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Bitmap = dataIcon[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.bitmapData.clone();
         }
         else
         {
            _loc2_ = new BitmapData(30,30);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
   }
}

