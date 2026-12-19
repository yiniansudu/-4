package com.game.engine.character
{
   public class ActionState
   {
      
      public static const APPEAR:int = -1;
      
      public static const NONE:uint = 0;
      
      public static const JUMP_NONE:uint = 101;
      
      public static const IDLE:uint = 1;
      
      public static var SLEEP:int = 10;
      
      public static var GET_UP:int = 11;
      
      public static const WALK:uint = 2;
      
      public static const WALK_L:uint = 23;
      
      public static const WALK_R:uint = 24;
      
      public static const WALK_DOWN:uint = 21;
      
      public static const WALK_UP:uint = 22;
      
      public static const RUN:uint = 3;
      
      public static const DIE:uint = 100;
      
      public static const RUN_ATTACK:uint = 46;
      
      public static const ATTACK1:uint = 41;
      
      public static const ATTACK2:uint = 42;
      
      public static const ATTACK3:uint = 43;
      
      public static const ATTACK4:uint = 44;
      
      public static const ATTACK5:uint = 45;
      
      public static const HURT:uint = 5;
      
      public static const HURT_FALL:uint = 51;
      
      public static const HURT_Fly:uint = 52;
      
      public static const JUMP:uint = 6;
      
      public static const JUMP_DOWN:uint = 8;
      
      public static const JUMP_TWO:uint = 7;
      
      public static const JUMP_ATTACK:uint = 61;
      
      public static const JUMP_CRIT:uint = 62;
      
      public static const JUMP_CRIT0:uint = 621;
      
      public static const EFFECT1:uint = 71;
      
      public static const EFFECT11:uint = 711;
      
      public static const EFFECT12:uint = 712;
      
      public static const EFFECT13:uint = 713;
      
      public static const EFFECT14:uint = 714;
      
      public static const EFFECT15:uint = 715;
      
      public static const EFFECT2:uint = 72;
      
      public static const EFFECT21:uint = 721;
      
      public static const EFFECT22:uint = 722;
      
      public static const EFFECT3:uint = 73;
      
      public static const EFFECT31:uint = 731;
      
      public static const EFFECT32:uint = 732;
      
      public static const EFFECT33:uint = 733;
      
      public static const EFFECT34:uint = 734;
      
      public static const EFFECT35:uint = 735;
      
      public static const EFFECT4:uint = 74;
      
      public static const EFFECT41:uint = 741;
      
      public static const EFFECT5:uint = 75;
      
      public static const EFFECT51:uint = 751;
      
      public static const EFFECT52:uint = 752;
      
      public static const EFFECT53:uint = 753;
      
      public static const EFFECT54:uint = 754;
      
      public static const EFFECT55:uint = 755;
      
      public static const AOYI:uint = 756;
      
      public static var EFFECT_SZ:uint = 78;
      
      public static const STIFF:uint = 81;
      
      public static var WU_SHUAN:uint = 1001;
      
      public static const MAGIC_WEAPON:uint = 1002;
      
      public static const MAGIC_WEAPON2:uint = 1003;
      
      public static const DIESKILL:int = 101;
      
      public static const HORSE:int = 200;
      
      public static const PET_BACK:uint = 301;
      
      public static const CHANGE_PROFESSION:uint = 401;
      
      public static const catchSuccess:uint = 201;
      
      public static const catchFail:uint = 202;
      
      public static const NAMES:Array = ["idle","walk","walk_l","walk_r","attack0","runNormal","runNormal1","runAttack","attack1","attack2","attack3","attack4","attack5","hurtStand","jumpNormal","jumpDown","jumpTwo","jumpAttack","effect1","effect11","effect12","effect13","effect14","effect15","effect2","effect21","effect22","effect3","effect31","effect32","effect33","effect34","effect35","effect4","effect41","effect5","effect51","effect52","effect53","effect54","effect55","dead","getup","sleep","aoyiSkill"];
      
      public static const NAMES_WK2:Array = [];
      
      public static const NAMES_BLM2:Array = ["idle_1","walk_1","attack1_1","attack2_1","attack3_1","attack4_1","runAttack_1","runNormal_1","hurtStand_1","jumpNormal_1","jumpDown_1","jumpTwo_1","jumpAttack_1"];
      
      public static const ATTACK_NAMES:Array = ["attack1","attack2","attack3","attack4","attack5","runAttack","jumpAttack","effect1","effect2","effect3","effect4","effect5","aoyiSkill"];
      
      private static const drawActions:Array = ["idle","walk","attack1","attack2","attack3","attack4","attack5","runNormal","hurtStand","dead"];
      
      public function ActionState()
      {
         super();
      }
      
      public static function getDrawActions(param1:int) : Array
      {
         var _loc2_:Array = drawActions.concat();
         if(param1 == 2001)
         {
            _loc2_.push("effect2","effect5","effect51");
         }
         else if(param1 == 2002)
         {
            _loc2_.push("effect1","effect5","effect52","effect53");
         }
         else if(param1 == 2003)
         {
            _loc2_.push("effect1","effect3");
         }
         else if(param1 == 2004)
         {
            _loc2_.push("effect1","effect5","effect51");
         }
         else if(param1 == 2005)
         {
            _loc2_.push("effect1","effect5","effect51","effect52");
         }
         return _loc2_;
      }
      
      public static function getName(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case -1:
               _loc2_ = "appear";
               break;
            case 0:
               _loc2_ = "none";
               break;
            case 1:
               _loc2_ = "idle";
               break;
            case 10:
               _loc2_ = "sleep";
               break;
            case 11:
               _loc2_ = "getup";
               break;
            case 2:
               _loc2_ = "walk";
               break;
            case 23:
               _loc2_ = "walk_l";
               break;
            case 24:
               _loc2_ = "walk_r";
               break;
            case 3:
               _loc2_ = "runNormal";
               break;
            case 46:
               _loc2_ = "runAttack";
               break;
            case 40:
               _loc2_ = "attack0";
               break;
            case 41:
               _loc2_ = "attack1";
               break;
            case 42:
               _loc2_ = "attack2";
               break;
            case 43:
               _loc2_ = "attack3";
               break;
            case 431:
               _loc2_ = "attack3_1";
               break;
            case 44:
               _loc2_ = "attack4";
               break;
            case 45:
               _loc2_ = "attack5";
               break;
            case 5:
               _loc2_ = "hurtStand";
               break;
            case 51:
               _loc2_ = "hurtFall";
               break;
            case 52:
               _loc2_ = "hurtFly";
               break;
            case 6:
               _loc2_ = "jumpNormal";
               break;
            case 7:
               _loc2_ = "jumpTwo";
               break;
            case 8:
               _loc2_ = "jumpDown";
               break;
            case 61:
               _loc2_ = "jumpAttack";
               break;
            case 62:
               _loc2_ = "jumpCrit";
               break;
            case 621:
               _loc2_ = "jumpCrit0";
               break;
            case 71:
               _loc2_ = "effect1";
               break;
            case 711:
               _loc2_ = "effect11";
               break;
            case 712:
               _loc2_ = "effect12";
               break;
            case 713:
               _loc2_ = "effect13";
               break;
            case 714:
               _loc2_ = "effect14";
               break;
            case 715:
               _loc2_ = "effect15";
               break;
            case 72:
               _loc2_ = "effect2";
               break;
            case 721:
               _loc2_ = "effect21";
               break;
            case 722:
               _loc2_ = "effect22";
               break;
            case 73:
               _loc2_ = "effect3";
               break;
            case 731:
               _loc2_ = "effect31";
               break;
            case 732:
               _loc2_ = "effect32";
               break;
            case 733:
               _loc2_ = "effect33";
               break;
            case 734:
               _loc2_ = "effect34";
               break;
            case 735:
               _loc2_ = "effect35";
               break;
            case 74:
               _loc2_ = "effect4";
               break;
            case 741:
               _loc2_ = "effect41";
               break;
            case 75:
               _loc2_ = "effect5";
               break;
            case 751:
               _loc2_ = "effect51";
               break;
            case 752:
               _loc2_ = "effect52";
               break;
            case 753:
               _loc2_ = "effect53";
               break;
            case 754:
               _loc2_ = "effect54";
               break;
            case 755:
               _loc2_ = "effect55";
               break;
            case 756:
               _loc2_ = "aoyiSkill";
               break;
            case 78:
               _loc2_ = "effect_sz";
               break;
            case 81:
               _loc2_ = "hurtStiff";
               break;
            case 100:
               _loc2_ = "dead";
               break;
            case 101:
               _loc2_ = "dieskill";
               break;
            case 1001:
               _loc2_ = "xpSkill";
               break;
            case 111:
               _loc2_ = "idle2";
               break;
            case 201:
               _loc2_ = "catchSuccess";
               break;
            case 202:
               _loc2_ = "catchFail";
         }
         return _loc2_;
      }
      
      public static function getStateByName(param1:String) : int
      {
         var _loc2_:int = -1;
         switch(param1)
         {
            case "none":
               _loc2_ = 0;
               break;
            case "idle":
               _loc2_ = 1;
               break;
            case "sleep":
               _loc2_ = 10;
               break;
            case "getup":
               _loc2_ = 11;
               break;
            case "walk":
               _loc2_ = 2;
               break;
            case "runNormal":
               _loc2_ = 3;
               break;
            case "runattack":
               _loc2_ = 46;
               break;
            case "attack0":
               _loc2_ = 40;
               break;
            case "attack1":
               _loc2_ = 41;
               break;
            case "attack2":
               _loc2_ = 42;
               break;
            case "attack3":
               _loc2_ = 43;
               break;
            case "attack4":
               _loc2_ = 44;
               break;
            case "attack5":
               _loc2_ = 45;
               break;
            case "hurtStand":
               _loc2_ = 5;
               break;
            case "hurtFall":
               _loc2_ = 51;
               break;
            case "hurtFly":
               _loc2_ = 52;
               break;
            case "jumpNormal":
               _loc2_ = 6;
               break;
            case "jumpTwo":
               _loc2_ = 7;
               break;
            case "jumpDown":
               _loc2_ = 8;
               break;
            case "jumpAttack":
               _loc2_ = 61;
               break;
            case "jumpcrit":
               _loc2_ = 62;
               break;
            case "jumpcrit0":
               _loc2_ = 621;
               break;
            case "effect1":
               _loc2_ = 71;
               break;
            case "effect2":
               _loc2_ = 72;
               break;
            case "effect21":
               _loc2_ = 721;
               break;
            case "effect22":
               _loc2_ = 722;
               break;
            case "effect3":
               _loc2_ = 73;
               break;
            case "effect31":
               _loc2_ = 731;
               break;
            case "effect4":
               _loc2_ = 74;
               break;
            case "effect41":
               _loc2_ = 741;
               break;
            case "effect5":
               _loc2_ = 75;
               break;
            case "aoyiSkill":
               _loc2_ = 756;
               break;
            case "effect_sz":
               _loc2_ = 78;
               break;
            case "hurtStiff":
               _loc2_ = 81;
               break;
            case "dead":
               _loc2_ = 100;
               break;
            case "dieskill":
               _loc2_ = 101;
               break;
            case "catchSuccess":
               _loc2_ = 201;
               break;
            case "catchFail":
               _loc2_ = 202;
         }
         return _loc2_;
      }
      
      public static function isSkillKey(param1:uint) : Boolean
      {
         return param1 == 72 || param1 == 85 || param1 == 73 || param1 == 79 || param1 == 76;
      }
      
      public static function getSkillByKey(param1:int) : int
      {
         var _loc2_:int = -1;
         switch(param1 - 72)
         {
            case 0:
               _loc2_ = 75;
               break;
            case 1:
               _loc2_ = 72;
               break;
            case 2:
               _loc2_ = 62;
               break;
            case 4:
               _loc2_ = 74;
               break;
            case 7:
               _loc2_ = 73;
               break;
            case 13:
               _loc2_ = 71;
         }
         return _loc2_;
      }
      
      public function checkIsAttack(param1:String) : void
      {
      }
   }
}

