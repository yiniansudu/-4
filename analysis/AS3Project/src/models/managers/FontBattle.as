package models.managers
{
   import flash.text.Font;
   
   public class FontBattle
   {
      
      private static var _local:Class;
      
      private static var _global:Class;
      
      private static var isGlobal:Boolean;
      
      public function FontBattle()
      {
         super();
      }
      
      public static function get global() : Class
      {
         return _global;
      }
      
      public static function addGlobal(param1:Class) : void
      {
         _global = param1;
      }
      
      public static function addLocal(param1:Class) : void
      {
         _local = param1;
      }
      
      public static function setGlobal() : void
      {
         if(isGlobal)
         {
            return;
         }
         isGlobal = true;
         Font.registerFont(FontBattle.global);
      }
      
      public static function setLocal() : void
      {
         if(!isGlobal)
         {
            return;
         }
         isGlobal = false;
         Font.registerFont(FontBattle._local);
      }
   }
}

