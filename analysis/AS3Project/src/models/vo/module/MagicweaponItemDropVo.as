package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class MagicweaponItemDropVo extends VoBasic
   {
      
      public var id:Number;
      
      public var dungeonId:Number;
      
      public var npcId:String;
      
      public var iconId:String;
      
      public var describe:String;
      
      public var itemId:Number;
      
      public var equips:String;
      
      public var name:String = "怪物名字";
      
      public function MagicweaponItemDropVo()
      {
         super();
      }
   }
}

