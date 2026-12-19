package models.vo
{
   import com.game.utils.VoBasic;
   
   public class DungeonItemVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var hitNum:uint;
      
      public var resourcesId:int;
      
      public var itemType:uint;
      
      public var attributeT1:String;
      
      public var attributV1:Number;
      
      public function DungeonItemVO()
      {
         super();
      }
   }
}

