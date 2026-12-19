package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class EquipmentPromoteVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:int;
      
      public var targetId:int;
      
      public var propId:int;
      
      public var num:int;
      
      public var hpMax:String;
      
      public var mpMax:String;
      
      public var atk:String;
      
      public var phyDef:String;
      
      public var magRes:String;
      
      public var reduceMagDef:String;
      
      public var hit:String;
      
      public var dodge:String;
      
      public var critical:String;
      
      public var toughness:String;
      
      public var lucky:String;
      
      public var guardian:String;
      
      public var reHP:String;
      
      public var reMP:String;
      
      public var backLash:String;
      
      public var suckBlood:String;
      
      public function EquipmentPromoteVo()
      {
         super();
      }
   }
}

