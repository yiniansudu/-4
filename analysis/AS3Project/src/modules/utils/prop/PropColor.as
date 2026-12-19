package modules.utils.prop
{
   public class PropColor
   {
      
      public static const WHITE:uint = 16777215;
      
      public static const GREEN:uint = 65280;
      
      public static const BLUE:uint = 39423;
      
      public static const PURPLE:uint = 10040268;
      
      public static const YELLOW:uint = 16630291;
      
      public static const BLACK:uint = 6710886;
      
      public static const RED:uint = 16711680;
      
      public static const ORANGE:uint = 16742400;
      
      public static const CYAN:uint = 6875367;
      
      public static const SY:uint = 12779520;
      
      public static const HQ_COLOR_2:uint = 15303079;
      
      public static const NEW_ZB_COLOR_1:uint = 12223231;
      
      public static const NEW_ZB_COLOR_2:uint = 218038367;
      
      public static const NEW_JZ_COLOR_1:uint = 10233955;
      
      public static const MO_ZB_COLORS:Array = new Array(0,16774930,15279246);
      
      public static const COLORS:Array = new Array(16777215,65280,39423,10040268,16630291,6710886,16711680,16742400,15303079,6875367,12779520);
      
      public static const TYPES:Array = new Array("普通","优秀","精良","史诗","传说","邪灵","神器","上古","灵器","魂器","深渊");
      
      public static const HQ_COLORS:Array = new Array(6875367,15303079);
      
      public static const HQ_TYPES:Array = new Array("魂器","灵器");
      
      public static const NEW_ZB_COLORS:Array = new Array(0,12223231,218038367);
      
      public static const NEW_ZB_TYPES:Array = new Array("","冥夜","血咒");
      
      public static const NEW_JZ_COLORS:Array = new Array(0,10233955);
      
      public static const NEW_JZ_TYPES:Array = new Array("","幽冥");
      
      public static const MO_ZB_TYPES:Array = new Array("","欲劫","妄魇");
      
      public function PropColor()
      {
         super();
      }
      
      public static function getColorType(param1:int) : Object
      {
         var _loc3_:Object = null;
         var _loc2_:String = String(param1);
         var _loc4_:int = 0;
         if(param1 > 1000)
         {
            param1 = int(_loc2_.substr(2));
            _loc4_ = int(_loc2_.substr(0,2));
            if(_loc4_ == 11)
            {
               _loc3_ = {
                  "color":NEW_ZB_COLORS[param1],
                  "text":NEW_ZB_TYPES[param1]
               };
            }
            else if(_loc4_ == 21)
            {
               _loc3_ = {
                  "color":NEW_JZ_COLORS[param1],
                  "text":NEW_JZ_TYPES[param1]
               };
            }
            else if(_loc4_ == 12)
            {
               _loc3_ = {
                  "color":MO_ZB_COLORS[param1],
                  "text":MO_ZB_TYPES[param1]
               };
            }
         }
         else if(param1 == 10)
         {
            _loc3_ = {
               "color":COLORS[param1],
               "text":TYPES[param1]
            };
         }
         else
         {
            param1 = int(_loc2_.substr(0,1));
            if(param1 < 100)
            {
               if(param1 >= 0 && param1 < COLORS.length)
               {
                  _loc3_ = {
                     "color":COLORS[param1],
                     "text":TYPES[param1]
                  };
               }
               else
               {
                  _loc3_ = {
                     "color":0,
                     "type":"null"
                  };
               }
            }
            else if(param1 >= 0 && param1 < HQ_COLORS.length)
            {
               _loc3_ = {
                  "color":HQ_COLORS[param1],
                  "text":HQ_TYPES[param1]
               };
            }
            else
            {
               _loc3_ = {
                  "color":0,
                  "type":"null"
               };
            }
         }
         return _loc3_;
      }
   }
}

