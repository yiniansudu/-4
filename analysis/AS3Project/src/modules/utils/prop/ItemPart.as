package modules.utils.prop
{
   public class ItemPart
   {
      
      public static const WEAPON:String = "weapon";
      
      public static const WEAPON_TWO:String = "weaponTwo";
      
      public static const ARMOR_MO:String = "armorMo";
      
      public static const ORNAMENT_MO:String = "ornamentMo";
      
      public static const WEAPON_MO:String = "weaponMo";
      
      public static const WEAPON_TWO_MO:String = "weaponTwoMo";
      
      public static const ARMOR:String = "armor";
      
      public static const AMULET:String = "amulet";
      
      public static const TITLE:String = "title";
      
      public static const ORNAMENT:String = "ornament";
      
      public static const WING:String = "wing";
      
      public static const SUIT:String = "suit";
      
      public static const F_WEAPON:String = "fashionWeapon";
      
      public static const GEAR:String = "gear";
      
      public static const NECKLACE:String = "necklace";
      
      public static const SADDLE:String = "saddle";
      
      public static const SHOE:String = "shoe";
      
      public static const ARMET:String = "armet";
      
      public static const ARMOUR:String = "armour";
      
      public static const GLOVE:String = "glove";
      
      public static const CALIGA:String = "caliga";
      
      public static const FEATHER:String = "feather";
      
      public static const SOUL_ARMOUR:String = "soulArmour";
      
      public static const SOUL_WEAPON:String = "soulWeapon";
      
      public static const SOUL_HELMET:String = "soulHelmet";
      
      public static const SOUL_ORNAMEN:String = "soulOrnamen";
      
      public static const SOUL_BEAD:String = "soulBead";
      
      public static const wardRobeWeapon:String = "wardRobeWeapon";
      
      public static const wardRobeWeaponTwo:String = "wardRobeWeaponTwo";
      
      public static const wardRobeArmor:String = "wardRobeArmor";
      
      public static const wardRobeArmorTwo:String = "wardRobeArmorTwo";
      
      public static const wardRobeWing:String = "wardRobeWing";
      
      public static const wardRobeWingTwo:String = "wardRobeWingTwo";
      
      public static const wardRobeTitle:String = "wardRobeTitle";
      
      public static const wardRobeTitleTwo:String = "wardRobeTitleTwo";
      
      public function ItemPart()
      {
         super();
      }
      
      public static function getPartName(param1:String) : String
      {
         switch(param1)
         {
            case "weapon":
               return "武器";
            case "armor":
               return "防具";
            case "amulet":
               return "法宝";
            case "ornament":
               return "饰品";
            case "wing":
               return "翅膀";
            case "fashionWeapon":
               return "幻兵";
            case "suit":
               return "时装";
            case "gear":
               return "护具";
            case "necklace":
               return "项圈";
            case "saddle":
               return "坐鞍";
            case "shoe":
               return "蹄铁";
            case "title":
               return "称号";
            case "feather":
               return "羽毛";
            case "armet":
               return "头盔";
            case "armour":
               return "铠甲";
            case "glove":
               return "手套";
            case "caliga":
               return "战靴";
            case "weaponTwo":
               return "武器";
            case "soulArmour":
               return "魂珏";
            case "soulWeapon":
               return "魂锥";
            case "soulHelmet":
               return "魂环";
            case "soulOrnamen":
               return "魂铃";
            case "soulOrnamen":
               return "魂铃";
            case "weaponMo":
               return "灵武器";
            case "weaponTwoMo":
               return "灵武器";
            case "armorMo":
               return "灵防具";
            case "ornamentMo":
               return "灵饰品";
            default:
               return "";
         }
      }
      
      public static function getRoleName(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return "通用";
            case 1:
               return "悟空";
            case 2:
               return "三藏";
            case 3:
               return "八戒";
            case 4:
               return "悟净";
            case 5:
               return "白龙";
            case 6:
               return "玉兔";
            case 7:
               return "哪吒";
            case 11:
               return "坐骑";
            case 12:
               return "宠物";
            default:
               return "";
         }
      }
      
      public static function getUnionDecorate(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "壁纸";
            case 1:
               return "柱子";
            case 2:
               return "地毯";
            case 3:
               return "灯笼";
            case 4:
               return "屏风";
            case 5:
               return "宝座";
            case 6:
               return "椅子";
            case 7:
               return "长案";
            case 8:
               return "墙面";
            case 9:
               return "兵器架";
            case 10:
               return "盆栽";
            default:
               return "";
         }
      }
      
      public static function isSoulByPart(param1:String) : Boolean
      {
         switch(param1)
         {
            case "soulArmour":
            case "soulWeapon":
            case "soulHelmet":
            case "soulOrnamen":
               return true;
            default:
               return false;
         }
      }
   }
}

