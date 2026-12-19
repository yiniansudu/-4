package com.game.net
{
   public class AssetsURL
   {
      
      public static var PATH:String = "../";
      
      public function AssetsURL()
      {
         super();
      }
      
      public static function getMapURL(param1:String) : String
      {
         return AssetsURL.PATH + "assets/map/" + param1;
      }
      
      public static function getMapCartoonURL(param1:String) : String
      {
         return AssetsURL.PATH + "assets/map/manhua/" + param1 + ".jpg";
      }
      
      public static function getAssetsUrl(param1:String) : String
      {
         return AssetsURL.PATH + "assets/" + param1;
      }
      
      public static function getPropUrl(param1:String) : String
      {
         return PATH + "assets/icon/prop/" + param1;
      }
      
      public static function getSkillUrl(param1:String, param2:Boolean = false) : String
      {
         if(param2)
         {
            return PATH + "assets/icon/skill/34x34/" + param1;
         }
         return PATH + "assets/icon/skill/" + param1;
      }
      
      public static function getActivity(param1:String) : String
      {
         return PATH + "assets/icon/activity/" + param1;
      }
      
      public static function getBuffUrl(param1:String) : String
      {
         return PATH + "assets/icon/buff/" + param1;
      }
      
      public static function getBuffMaxUrl(param1:String) : String
      {
         return PATH + "assets/icon/buff/max/" + param1;
      }
      
      public static function getNoticeUrl(param1:String) : String
      {
         return PATH + "assets/icon/notice/" + param1;
      }
      
      public static function getTaskUrl(param1:String) : String
      {
         return PATH + "assets/icon/task/" + param1;
      }
      
      public static function getVipUrl(param1:String) : String
      {
         return PATH + "assets/icon/vip/" + param1;
      }
      
      public static function getWingUrl(param1:String) : String
      {
         return PATH + "assets/icon/wing/" + param1;
      }
      
      public static function getPropUnDecUrl(param1:String) : String
      {
         return PATH + "assets/icon/unionDecorate/" + param1;
      }
      
      public static function getNpcUrl(param1:String) : String
      {
         return PATH + "assets/icon/npc/" + param1;
      }
      
      public static function getGridUrl(param1:String) : String
      {
         return PATH + "assets/icon/grid/" + param1;
      }
      
      public static function getTimeBoatUrl(param1:String) : String
      {
         return PATH + "assets/icon/timeBoat/" + param1;
      }
      
      public static function getPetHeadUrl(param1:String) : String
      {
         return PATH + "assets/icon/petHeadIcon/" + param1;
      }
      
      public static function getCartoonUrl(param1:String) : String
      {
         return PATH + "assets/cartoon/" + param1;
      }
      
      public static function getIconUrl(param1:String, param2:String) : String
      {
         return PATH + "assets/icon/" + param2 + "/" + param1;
      }
   }
}

