package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class EquipmentVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var itemType:String;
      
      public var quality:int;
      
      public var part:String;
      
      public var roleConditions:int = 0;
      
      public var hpMax:String;
      
      public var mpMax:String;
      
      public var atk:String;
      
      public var phyDef:String;
      
      public var magRes:String;
      
      public var reduceMagDef:String;
      
      public var hit:String;
      
      public var sprint:String;
      
      public var dodge:String;
      
      public var critical:String;
      
      public var toughness:String;
      
      public var lucky:String;
      
      public var guardian:String;
      
      public var reHP:String;
      
      public var reMP:String;
      
      public var hpMaxAdd:String;
      
      public var mpMaxAdd:String;
      
      public var atkAdd:String;
      
      public var phyDefAdd:String;
      
      public var magResAdd:String;
      
      public var reduceMagDefAdd:String;
      
      public var hitAdd:String;
      
      public var dodgeAdd:String;
      
      public var criticalAdd:String;
      
      public var toughnessAdd:String;
      
      public var luckyAdd:String;
      
      public var guardianAdd:String;
      
      public var reHPAdd:String;
      
      public var reMPAdd:String;
      
      public var makeId:int;
      
      public var describe:String;
      
      public var price:int;
      
      public var resourceId:int;
      
      public var equType:int;
      
      public var xMove:String;
      
      public var xMoveAdd:String;
      
      public var fatigueMax:String;
      
      public var fatigueMaxAdd:String;
      
      public var reFatigue:String;
      
      public var reFatigueAdd:String;
      
      public var suckBlood:String;
      
      public var backLash:String;
      
      public var suckBloodAdd:String;
      
      public var backLashAdd:String;
      
      public var skillId:int;
      
      public var secondTip:int;
      
      public var fuseItemId:int;
      
      public var fuseItemNum:int;
      
      public var openSpecialHole:int;
      
      public var panType:int;
      
      public var isAutoPickup:int;
      
      public function EquipmentVo()
      {
         super();
      }
      
      public function get clone() : EquipmentVo
      {
         var _loc1_:EquipmentVo = new EquipmentVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

