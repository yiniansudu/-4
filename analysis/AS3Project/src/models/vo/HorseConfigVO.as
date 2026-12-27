package models.vo
{
   public class HorseConfigVO extends RoleConfigVO
   {
      
      public var type:Array;
      
      public var proType:int;
      
      public var grow:int;
      
      public var openEffect1:int;
      
      public var openEffect2:int;
      
      public var openEffect3:int;
      
      public var openEffect4:int;
      
      public var openEffect5:int;
      
      public var openSpiritEffect1:int;
      
      public var openSpiritEffect2:int;
      
      public var openSpiritEffect3:int;
      
      public var openSpiritEffect4:int;
      
      public var openSpiritEffect5:int;
      
      public var pictureURL:String;
      
      public var petHead:String;
      
      public var head2:String;
      
      public var feedingID:int;
      
      public var feedingExp:int;
      
      public var likeId:Number;
      
      public var speTameProbability:int;
      
      public var tameProbability:int;
      
      public var fatigueMax:int;
      
      public var ridingFatigue:int;
      
      public var reFatigue:int;
      
      public var fatigue:int;
      
      public var hpQualification:*;
      
      public var atkQualification:*;
      
      public var defQualification:*;
      
      public var hpQualificationMax:int;
      
      public var atkQualificationMax:int;
      
      public var defQualificationMax:int;
      
      public var hpQuaAdds:Array;
      
      public var atkQuaAdds:Array;
      
      public var defQuaAdds:Array;
      
      public var hpQualificationAdd:String;
      
      public var atkQualificationAdd:String;
      
      public var defQualificationAdd:String;
      
      public var describe:String;
      
      public var hpQuaMax:int;
      
      public var atkQuaMax:int;
      
      public var defQuaMax:int;
      
      private var skillIds:Array;
      
      public var openProbability:String;

      public var skillId:String;

      public var devSkillId:String;

      public var openEffect:String;
      
      public var propNum:String;
      
      public var openEffects:Array = [];
      
      public var propNums:Array = [];
      
      public var behind:int;
      
      public var challengeIcon:String;
      
      public var aoyiItemId:String;
      
      public var aoyiItemNum:String;
      
      public var devHorseId:Number;
      
      public var evolveLevel:Number;
      
      public var evoItemId:Number;
      
      public var evoItemNum:Number;
      
      public var evoTicket:Number;
      
      public function HorseConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         setQualification();
      }
      
      private function setQualification() : void
      {
         if(hpQualification)
         {
            hpQuaAdds = hpQualificationAdd.split(";");
            hpQuaMax = int(hpQualification.split(";")[1]);
         }
         if(atkQualification)
         {
            atkQuaAdds = atkQualificationAdd.split(";");
            atkQuaMax = int(atkQualification.split(";")[1]);
         }
         if(defQualification)
         {
            defQuaAdds = defQualificationAdd.split(";");
            defQuaMax = int(defQualification.split(";")[1]);
         }
         if(openEffect != null && openEffect != "-1")
         {
            openEffects = openEffect.split(";");
            propNums = propNum.split(";");
         }
      }
      
      override protected function reName() : void
      {
      }
      
      override public function getMoveType() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < type.length)
         {
            _loc1_ |= type[_loc2_];
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function cloneHorseConfigVO() : HorseConfigVO
      {
         return this.clone() as HorseConfigVO;
      }
      
      public function getSkillIds() : Array
      {
         if(skillIds == null)
         {
            skillIds = [];
            if(effect1 > 0)
            {
               skillIds.push({
                  "id":effect1,
                  "openLev":openEffect1,
                  "needSpirit":openSpiritEffect1
               });
            }
            if(effect2 > 0)
            {
               skillIds.push({
                  "id":effect2,
                  "openLev":openEffect2,
                  "needSpirit":openSpiritEffect2
               });
            }
            if(effect3 > 0)
            {
               skillIds.push({
                  "id":effect3,
                  "openLev":openEffect3,
                  "needSpirit":openSpiritEffect3
               });
            }
            if(effect4 > 0)
            {
               skillIds.push({
                  "id":effect4,
                  "openLev":openEffect4,
                  "needSpirit":openSpiritEffect4
               });
            }
            if(effect5 > 0)
            {
               skillIds.push({
                  "id":effect5,
                  "openLev":openEffect5,
                  "needSpirit":openSpiritEffect5
               });
            }
         }
         return skillIds;
      }
      
      override public function clone() : RoleConfigVO
      {
         var _loc3_:HorseConfigVO = new HorseConfigVO();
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
   }
}

