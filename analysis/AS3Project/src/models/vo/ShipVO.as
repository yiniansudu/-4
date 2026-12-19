package models.vo
{
   import flash.utils.Dictionary;
   import models.configs.ShipEquConfigVO;
   
   public class ShipVO extends UserVO
   {
      
      public static const PART_PAO_TAI:String = "battery";
      
      public static const PART_PAO_DANG:String = "shell";
      
      public static const PART_CHUAN_FANG:String = "sail";
      
      public static const PART_FU_JIA:String = "shipArmor";
      
      public var attackRate:int;
      
      private var _tempLevel0:Object;
      
      public var pickEqu:Object = {};
      
      public var bulletSpeed:Number;
      
      public var bulletTime:Number;
      
      public var bulletThrough:int = 0;
      
      public function ShipVO()
      {
         super();
      }
      
      public static function build(param1:RoleConfigVO) : ShipVO
      {
         var _loc2_:ShipVO = new ShipVO();
         _loc2_.mode = 1;
         _loc2_.buildFromObject(param1.cloneToObject());
         _loc2_.bulletSpeed = SkillConfigVO(param1.skills["attack1"]).shootSpeedX;
         _loc2_.bulletTime = SkillConfigVO(param1.skills["attack1"]).shootTime;
         _loc2_.setLevel0();
         _loc2_.charID = param1.id;
         _loc2_.entitieId = UserVO.EID;
         _loc2_.hurtSkills = new Dictionary();
         _loc2_.hpLoseDict = new Dictionary();
         _loc2_.hatred = new Dictionary();
         _loc2_.hp = _loc2_.hpMax;
         _loc2_.protectedData.build(_loc2_.cloneToObject());
         _loc2_.configVo = param1;
         _loc2_.keyBoard.setKey(87,22);
         _loc2_.keyBoard.setKey(65,2);
         _loc2_.keyBoard.setKey(83,21);
         _loc2_.keyBoard.setKey(68,2);
         _loc2_.keyBoard.setKey(74,41);
         return _loc2_;
      }
      
      public function addPart(param1:ShipEquConfigVO) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.part == "sail")
         {
            this.walkSpeed = _tempLevel0.walkSpeed + param1.walkSpeed;
         }
         if(param1.part == "shipArmor")
         {
            this.hpMax = _tempLevel0.hpMax + param1.hpMax;
            this.updateHP(param1.hpMax,true);
            this.protectedData.build(this.cloneToObject());
         }
         if(param1.part == "shell")
         {
            this.atk = _tempLevel0.atk + param1.atk;
            this.bulletSpeed = _tempLevel0.bulletSpeed + param1.bulletSpeed;
            this.bulletTime = _tempLevel0.bulletTime + param1.bulletTime;
            this.bulletThrough = param1.bulletThrough;
         }
         if(param1.part == "battery")
         {
            this.attackRate = _tempLevel0.attackRate / (1 + param1.attackRate);
         }
         pickEqu[param1.part] = param1.id;
      }
      
      public function setLevel0() : void
      {
         _tempLevel0 = {};
         _tempLevel0.hpMax = this.hpMax;
         _tempLevel0.walkSpeed = this.walkSpeed;
         _tempLevel0.attackRate = this.attackRate;
         _tempLevel0.bulletSpeed = this.bulletSpeed;
         _tempLevel0.bulletTime = this.bulletTime;
         _tempLevel0.atk = this.atk;
      }
      
      override public function onStart() : void
      {
         super.onStart();
         for(var _loc1_:String in _tempLevel0)
         {
            this[_loc1_] = _tempLevel0[_loc1_];
         }
         pickEqu = {};
      }
   }
}

