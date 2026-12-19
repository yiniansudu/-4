package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class BlessVo extends VoBasic
   {
      
      public var id:int;
      
      public var propId:int;
      
      public var num:int;
      
      public var buffId:String;
      
      public var evolveProp:int;
      
      public var evolveNum:int;
      
      public var targetId:int;
      
      public var describe1:String;
      
      public var describe2:String;
      
      public function BlessVo()
      {
         super();
      }
   }
}

