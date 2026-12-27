package models.vo
{
   public class PetConfigVO extends RoleConfigVO
   {
      
      public var type:int;
      
      public var catchDifficulty:int;
      
      public var babyDifficulty:int;
      
      public var grow:int;
      
      public var sort:int;
      
      public var evolveLevel:int;
      
      public var evolveProp:String;
      
      public var devPetId:String;

      public var evolveTrainMax:int;
      
      public var proType:int;
      
      public var capacity:String;
      
      public var bone:String;
      
      public var wakan:String;
      
      public var capacityMax:int;
      
      public var boneMax:int;
      
      public var wakanMax:int;
      
      public var skillProbability:String;
      
      public var levelUpSkillProbability:Number;
      
      public var hpQualification:String;
      
      public var atkQualification:String;
      
      public var defQualification:String;
      
      public var skillId:String;
      
      public var devSkillId:String;
      
      public var walkSpeed:int;
      
      public var petHeadIcon:String;
      
      public var hpQuaMax:int;
      
      public var atkQuaMax:int;
      
      public var defQuaMax:int;
      
      public var xMove:Number;
      
      public var aoyiTrainMax:int;
      
      public var aoyiItemId:int;
      
      public var fly:int;
      
      public var challengeIcon:String;
      
      public function PetConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         if(hpQualification)
         {
            hpQuaMax = int(hpQualification.split(";")[1]);
         }
         if(atkQualification)
         {
            atkQuaMax = int(atkQualification.split(";")[1]);
         }
         if(defQualification)
         {
            defQuaMax = int(defQualification.split(";")[1]);
         }
         if(viewRange)
         {
            viewRangePatorl = viewRange[0];
            viewRangeSeek = viewRange[1];
         }
      }
      
      override protected function reName() : void
      {
      }
      
      override public function clone() : RoleConfigVO
      {
         var _loc3_:PetConfigVO = new PetConfigVO();
         var _loc2_:Object = this.cloneToObject();
         _loc3_.buildFromObject(_loc2_);
         for(var _loc1_:String in this.skills)
         {
            if(this.skills[_loc1_])
            {
               _loc3_.skills[_loc1_] = this.skills[_loc1_].clone();
            }
         }
         return _loc3_;
      }
      
      override public function getMoveType() : int
      {
         return this.fly;
      }
   }
}

