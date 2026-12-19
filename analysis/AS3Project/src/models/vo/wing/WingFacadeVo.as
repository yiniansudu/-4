package models.vo.wing
{
   import com.game.utils.VoBasic;
   
   public class WingFacadeVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var consumeItemId:int;
      
      public var num:int;
      
      public var describe:String;
      
      public var resourceId:int;
      
      public var roleChange:int;
      
      public function WingFacadeVo()
      {
         super();
      }
   }
}

