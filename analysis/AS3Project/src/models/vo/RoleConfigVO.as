package models.vo
{
   import com.game.net.vo.AssetVO;
   import flash.geom.Point;
   
   public class RoleConfigVO extends ManConfigVO
   {
      
      public var roleName:String;
      
      public var atkType:uint;
      
      public var level:int;
      
      public var dungeonLevel:int;
      
      public var hpMax:Number = 0;
      
      public var mpMax:Number = 0;
      
      public var boss:int;
      
      public var atk:Number = 0;
      
      public var phyDef:Number = 0;
      
      public var magRes:Number = 0;
      
      public var reduceMagDef:Number = 0;
      
      public var hit:Number = 0;
      
      public var dodge:Number = 0;
      
      public var critical:Number = 0;
      
      public var toughness:Number = 0;
      
      public var lucky:Number = 0;
      
      public var guardian:Number = 0;
      
      public var reHP:Number = 0;
      
      public var reMP:Number = 0;
      
      public var suckBlood:Number = 0;
      
      public var backLash:Number = 0;
      
      public var fightConfig:FightAttributeVO;
      
      public var DieFly:int;
      
      public var Effect1s:Array;
      
      public var isMigration:int;
      
      public var hpMaxAdd:Number;
      
      public var mpMaxAdd:Number;
      
      public var atkAdd:Number;
      
      public var phyDefAdd:Number;
      
      public var canCatch:int;
      
      public var aiDelay:Number;
      
      public var targetCenter:Point;
      
      public var locateCenter:Point;
      
      public var typeId:int;
      
      public var showHP:int;
      
      public var showName:int;
      
      public var classType:int;
      
      public var effect1Lev:int;
      
      public var effect2Lev:int;
      
      public var effect3Lev:int;
      
      public var effect4Lev:int;
      
      public var effect5Lev:int;
      
      public var difficult:int;
      
      public var aoyiSkill:int;
      
      public var param:String;
      
      public var param2:Object;
      
      public var actionSuperArmor:Array;
      
      public var actionWuDi:Array;
      
      public var suckBloodFactor:Number = 1;
      
      public var kuileiAttackInWudi:Boolean = true;
      
      public var sprint:int;
      
      public function RoleConfigVO()
      {
         super();
         resources = new Vector.<AssetVO>();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         if(viewRange)
         {
            viewRangePatorl = viewRange[0];
            viewRangeSeek = viewRange[1];
         }
         targetCenter = new Point();
         var _loc2_:String = param1.targetCenter;
         var _loc3_:Array = _loc2_.split(";");
         targetCenter.x = _loc3_[0];
         if(_loc3_.length > 1)
         {
            targetCenter.y = _loc3_[1];
         }
         reName();
         _loc2_ = param1.locateCenter;
         if(_loc2_)
         {
            _loc3_ = _loc2_.split(";");
            locateCenter = new Point(int(_loc3_[0]),int(_loc3_[1]));
         }
      }
      
      protected function reName() : void
      {
         this.name = this.roleName;
      }
      
      public function clone() : RoleConfigVO
      {
         var _loc3_:RoleConfigVO = new RoleConfigVO();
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
      
      public function getType() : String
      {
         return "role";
      }
      
      public function getMoveType() : int
      {
         return 1;
      }
   }
}

