package models.vo
{
   public class MonsterConfigVO extends RoleConfigVO
   {
      
      public var dropMoney:Number;
      
      public var dropID:int;
      
      public var walkSpeed:Number;
      
      public var taskId:int;
      
      public var randomMove:int;
      
      public var dieSkill:int;
      
      public var appearSkill:int;
      
      public var shapeChangeID:int;
      
      public var bornTalkID:Array;
      
      public var dieTalkID:Array;
      
      public var type:int;
      
      public var protectSkill:int;
      
      public var petId:int;
      
      public function MonsterConfigVO()
      {
         super();
      }
      
      public static function getTest() : RoleConfigVO
      {
         var _loc1_:MonsterConfigVO = new MonsterConfigVO();
         _loc1_.id = 3036;
         _loc1_.type = 2;
         _loc1_.level = 22;
         _loc1_.hpMax = 444;
         _loc1_.atk = 111;
         _loc1_.phyDef = 11;
         _loc1_.resourcesId = 53;
         _loc1_.aiId = -10003;
         _loc1_.attack1 = 2001800;
         _loc1_.viewRange = [1200,1200];
         _loc1_.walkSpeed = 50;
         _loc1_.campId = 2;
         return _loc1_;
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         bornTalkID = param1.BornTalkID.toString().split(";");
         dieTalkID = param1.DieTalkID.toString().split(";");
         if(!viewRange)
         {
            throw new Error("viewRange=null" + this.id);
         }
         viewRangePatorl = viewRange[0];
         viewRangeSeek = viewRange[1];
      }
      
      override public function clone() : RoleConfigVO
      {
         var _loc3_:MonsterConfigVO = new MonsterConfigVO();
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
      
      override protected function reName() : void
      {
      }
      
      override public function getType() : String
      {
         return "monster";
      }
      
      override public function getMoveType() : int
      {
         return this.type;
      }
   }
}

