package modules.utils.prop
{
   public class PropType
   {
      
      public static const MATERIAL_WOOD:int = 2;
      
      public static const MATERIAL_MINE:int = 3;
      
      public static const MATERIAL_CLOTH:int = 4;
      
      public static const MATERIAL_SPECIAL:int = 5;
      
      public static const STRONG_FOSSIL:int = 6;
      
      public static const LUCKY_CHARM:int = 7;
      
      public static const REMOVE_SKILL:int = 8;
      
      public static const HORSE_PROP:int = 9;
      
      public static const MATERIAL_YAO:int = 10;
      
      public static const WANTED_PROP:int = 11;
      
      public static const GEM_MAX:int = 18;
      
      public static const MAKE_BOOK:int = 19;
      
      public static const XIAOHAO_PIN:int = 20;
      
      public static const DAN_GONGJI:int = 21;
      
      public static const DAN_JIAXUE:int = 22;
      
      public static const DAN_JIAMO:int = 23;
      
      public static const DAN_RANDOM:int = 24;
      
      public static const DAN_BUFF:int = 25;
      
      public static const DAN_MAX:int = 26;
      
      public static const PROP_CALL:int = 27;
      
      public static const PROP_INTEGRAL:int = 28;
      
      public static const PROP_BLESS:int = 29;
      
      public static const SAMECARD:int = 30;
      
      public static const YUANBAO:int = 31;
      
      public static const MONEY:int = 32;
      
      public static const EXP:int = 33;
      
      public static const SOUL:int = 34;
      
      public static const HORSE_ADD_EXP:int = 35;
      
      public static const XUN_MA_BIAN:int = 36;
      
      public static const HORSE_ACTIVA_SKILL:int = 37;
      
      public static const XI_HAO_PIN:int = 38;
      
      public static const HORSE_EGG:int = 39;
      
      public static const DANG_YAO:int = 40;
      
      public static const UNION_DEVOTE:int = 42;
      
      public static const PROP_ACTIVITY:int = 43;
      
      public static const PROP_TITLE:int = 44;
      
      public static const PROP_LIVE:int = 45;
      
      public static const LAND_WATER:int = 47;
      
      public static const LAND_SEED:int = 48;
      
      public static const ROLE_EXP:int = 49;
      
      public static const MAGICWEAPON_RESET:int = 50;
      
      public static const PEARL1:int = 51;
      
      public static const PEARL2:int = 52;
      
      public static const PEARL3:int = 53;
      
      public static const PEARL4:int = 54;
      
      public static const PEARL5:int = 55;
      
      public static const PET_CATCH:int = 56;
      
      public static const PET_SKILL_REMOVE:int = 57;
      
      public static const PET_SKILL_ADD:int = 58;
      
      public static const PET_EXP:int = 59;
      
      public static const PET_ZZ:int = 60;
      
      public static const PET_TF:int = 61;
      
      public static const PET_EGG:int = 62;
      
      public static const PET_EVOLVE:int = 63;
      
      public static const POWER_REGAIN:int = 65;
      
      public static const PET_FOSTER_1:int = 66;
      
      public static const PET_FOSTER_2:int = 67;
      
      public static const MONEY_JF:int = 68;
      
      public static const GKDJ:int = 69;
      
      public static const PET_EQU_UP:int = 78;
      
      public static const WING_ACTIVA_WING:int = 70;
      
      public static const WING_ACTIVA_FACE:int = 71;
      
      public static const SPECIAL_PROP:int = 73;
      
      public static const OPEN_GRID:int = 75;
      
      public static const OPEN_FIREWORKS:int = 76;
      
      public static const SZ_PROP:int = 79;
      
      public static const EQU_CARD:int = 80;
      
      public static const SOUL_PROP:int = 86;
      
      public static const SOUL_HORSE:int = 87;
      
      public static const ADD_SKILL:int = 81;
      
      public static const YP_NO:int = 93;
      
      public static const YP_SJ:int = 94;
      
      public static const YP_ZX:int = 95;
      
      public static const SELECT_BAO_XIANG:int = 96;
      
      public static const POMO_BAO_XIANG:int = 97;
      
      public static const SPIRIT_DRUG:int = 98;
      
      public static const BAO_XIANG:int = 99;
      
      public static const TEST:int = -1;
      
      public static const STONE_MIN:int = 200;
      
      public static const STONE_MAX:int = 299;
      
      public static const STONE2_MIN:int = 215;
      
      public static const STONE2_MAX:int = 216;
      
      public static const SPIRIT_NEW_PROP:int = 980;
      
      public static const PET_NEW_PROP:int = 590;
      
      public static const HORSE_NEW_PROP:int = 350;
      
      public static const ROLE_NEW_EXP:int = 490;
      
      public static const SUMMON:int = 27;
      
      public function PropType()
      {
         super();
      }
      
      public static function getText(param1:int) : String
      {
         switch(param1)
         {
            case 6:
               return "强化石";
            case 7:
               return "幸运符";
            case 9:
               return "坐骑道具";
            case 10:
               return "丹药材料";
            case 19:
               return "制作书";
            case 20:
               return "消耗品";
            case 24:
               return "随机丹药";
            case 25:
               return "BUFF丹药";
            case 26:
               return "丹药";
            case 35:
               return "坐骑道具";
            case 36:
               return "坐骑道具";
            case 350:
               return "坐骑道具";
            case 96:
               return "自选宝箱";
            case 97:
               return "随机宝箱";
            case 99:
               return "宝箱";
            case 38:
               return "捕捉道具";
            case 30:
               return "同步道具";
            case 8:
               return "孟婆药剂";
            case 49:
               return "经验药水";
            case 98:
               return "灵魂药水";
            case 40:
               return "丹药";
            case 43:
               return "活动道具";
            case 44:
               return "称号道具";
            case 39:
               return "坐骑道具";
            case 37:
               return "坐骑道具";
            case 45:
               return "特殊道具";
            case 56:
               return "宠物道具";
            case 57:
               return "宠物道具";
            case 58:
               return "宠物道具";
            case 59:
               return "宠物道具";
            case 60:
               return "宠物道具";
            case 61:
               return "宠物道具";
            case 62:
               return "宠物道具";
            case 63:
               return "宠物道具";
            case 66:
               return "宠物道具";
            case 67:
               return "宠物道具";
            case 590:
               return "宠物道具";
            case 11:
               return "悬赏道具";
            case 70:
               return "翅膀道具";
            case 71:
               return "翅膀外观";
            case 68:
               return "积分券";
            case 87:
               return "兽魂";
            case 69:
               return "关卡道具";
            default:
               if(isStone(param1))
               {
                  return "宝石";
               }
               return "道具";
         }
      }
      
      public static function isStone(param1:*) : Boolean
      {
         return param1 >= 200 && param1 <= 299;
      }
      
      public static function isPetFeedTpye(param1:int) : Boolean
      {
         if(param1 == 59 || param1 == 61 || param1 == 60 || param1 == 63 || param1 == 590)
         {
            return true;
         }
         return false;
      }
      
      public static function isPetFosterTpye(param1:int) : Boolean
      {
         if(param1 == 66 || param1 == 67)
         {
            return true;
         }
         return false;
      }
      
      public static function isPetSkillPropTpye(param1:int) : Boolean
      {
         if(param1 == 58 || param1 == 57)
         {
            return true;
         }
         return false;
      }
      
      public static function isHorsePropTpye(param1:int) : Boolean
      {
         if(param1 == 35 || param1 == 36 || param1 == 350)
         {
            return true;
         }
         return false;
      }
      
      public static function isWingPropTpye(param1:int) : Boolean
      {
         if(param1 == 70 || param1 == 71)
         {
            return true;
         }
         return false;
      }
      
      public static function isBaoXiang(param1:int) : Boolean
      {
         if(param1 == 96 || param1 == 99)
         {
            return true;
         }
         return false;
      }
   }
}

