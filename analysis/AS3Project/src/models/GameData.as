package models
{
   import flash.display.Stage;
   import modules.systemset.model.SystemData;
   
   public class GameData
   {
      
      public static var flag:String;
      
      public static var time:Number;
      
      public static var systemData:SystemData;
      
      public static var stage:Stage;
      
      public static var isNewPlayer:Boolean;
      
      public static var isLogin:Boolean;
      
      public static var isReconnection:Boolean;
      
      public static const testTXPublic:Boolean = true;
      
      public static const testPublic:Boolean = false;
      
      public static var isDebug:Boolean = false;
      
      public static const testLocal:Boolean = false;
      
      public static const publish:Boolean = true;
      
      public static const test236Public:Boolean = false;
      
      public static const FPS:int = 30;
      
      public static const CGURL:String = "assets/data/gameresourcesZm4_20250210_1.xml";
      
      public static var verTime:String = "v.20250210.00:01";
      
      public static var uid:Number = 1001;
      
      public static var token:String = "1001|1001|1001|1478159506174|4f19558744095c2c37947132f1add078";
      
      public static var ver:String = "v 6.3";
      
      public static var cm:int = 1;
      
      public static var login_url:String = "";
      
      public static var serverid:int = 1;
      
      public static var client:int = 0;
      
      public static const SECOND_PAS_NO:int = 1;
      
      public static const SECOND_PAS_HAVE:int = 2;
      
      public static const SECOND_PAS_SAVE:int = 3;
      
      public static const MONSTER_FID:int = 3000;
      
      public static const NPC_FID:int = 1000;
      
      public static const ROLE_FID:int = 2000;
      
      public static const SCREEN_WIDTH:int = 940;
      
      public static const SCREEN_HEIGHT:int = 590;
      
      public static var STAGE_WIDTH:int = 1250;
      
      public static var STAGE_HEIGHT:int = 650;
      
      public static var RESIZE_WIDTH:int = 1250;
      
      public static var RESIZE_HEIGHT:int = 650;
      
      public static var php_to_c_key:String = "zxkmdj2013lxeeya";
      
      public static var port:uint = 3014;
      
      public static var ip:String = "192.168.63.150";
      
      public static var logPort:uint = 1688;
      
      public static var currentRoomID:int = 0;
      
      public static var playerIsInTown:Boolean = true;
      
      public static var gameURL:String = "";
      
      public static var gameScale:Number = 1;
      
      public static var GAME_RESOURCE_URL:String = "gameresources.xml";
      
      public static var isGm:Boolean = true;
      
      public static var scenceTimeStamp:int = 0;
      
      public static var fbTimeStamp:int = 0;
      
      public static var isBeUnionServer:Boolean = false;
      
      public static var isActivate:int = -1;
      
      public static var playerIsInGameMenu:Boolean = true;
      
      public static var playName:String = "逗你玩";
      
      public static var isShowPlayer:int = 1;
      
      public static var onlyShowRecord:Boolean = false;
      
      public static var protos:Object = {};
      
      public function GameData()
      {
         super();
      }
      
      public static function isChargeServer() : Boolean
      {
         return serverid < 900;
      }
      
      public static function getChongzhiUrl() : String
      {
         return "http://cz.4399.com/zmxy/?je=50&serverid=" + serverid;
      }
   }
}

