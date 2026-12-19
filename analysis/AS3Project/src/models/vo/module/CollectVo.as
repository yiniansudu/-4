package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class CollectVo extends VoBasic
   {
      
      public var id:int;
      
      public var propId:int;
      
      public var name:String;
      
      public var prevId:int;
      
      public var collectTime:int;
      
      public var collectNum:int;
      
      public var collectPower:int;
      
      public var label:String;
      
      public var color:Number;
      
      public var propType:int;
      
      public function CollectVo()
      {
         super();
      }
   }
}

