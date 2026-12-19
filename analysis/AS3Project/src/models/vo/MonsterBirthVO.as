package models.vo
{
   import com.game.engine.tile.model.ObjectVO;
   
   public class MonsterBirthVO extends ObjectVO
   {
      
      public var createAfterPoint:int;
      
      public var createAfterPointDealAll:int;
      
      public var createAfterAllPointDead:Array;
      
      public var createAfterPoint1:int;
      
      public var createAfterPointDealAll1:int;
      
      public var id:int;
      
      public var total:int;
      
      public var total1:int;
      
      public var lifeTotal:int;
      
      public var tile:MonsterBirthTileVO;
      
      public var scaleX:int = 1;
      
      public var createAfterTime:int;
      
      public var wave:int;
      
      public var created:Boolean;
      
      public var birthInterval:Number;
      
      public var path:int;
      
      public var mId2:int;
      
      public var createAfterAllPointDead1:String;
      
      public function MonsterBirthVO()
      {
         super();
      }
   }
}

