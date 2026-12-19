package models.configs
{
   import com.game.utils.VoBasic;
   
   public class CombineConfigVO extends VoBasic
   {
      
      public var ID:int;
      
      public var CombineDungeon:Array;
      
      public var StartDungeonID:int;
      
      public var BossDungeonID:int;
      
      public var GridCol:int;
      
      public var GridRow:int;
      
      public var nextCombine:int;
      
      public function CombineConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         CombineDungeon = [];
         CombineDungeon = String(param1.CombineDungeon).split(";");
      }
   }
}

