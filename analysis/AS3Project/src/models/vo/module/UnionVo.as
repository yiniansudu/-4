package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class UnionVo extends VoBasic
   {
      
      public var id:int;
      
      public var exp:int;
      
      public var numMax:int;
      
      public var viceLeaderMax:int;
      
      public var protectorMax:int = 0;
      
      public var eliteMax:int = 0;
      
      public var consumeUnionDevote:int;
      
      public var buffSceneId:String;
      
      public var buffSceneIds:Array;
      
      public var rewardId:int;
      
      public var spiritDevoteNumMax:int;
      
      public var unionSpiritDevoteMax:int;
      
      public var pointTicketDevoteNumMax:int;
      
      public var kickNumMax:int = 0;
      
      public var battleNum:int = 0;
      
      public var changeDevote:int = 0;
      
      public var kickPlantWeekNum:int = 0;
      
      public var lockGroundNum:int = 0;
      
      public function UnionVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         buffSceneIds = buffSceneId.split(";");
      }
   }
}

