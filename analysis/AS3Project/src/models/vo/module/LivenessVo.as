package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class LivenessVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var describe:String;
      
      public var activePoint:int;
      
      public var completeType:int;
      
      public var completeTarget:int;
      
      public var completeNum:int;
      
      public var relatedUI:String;
      
      public var relatedUIchild:String;
      
      public var startType:int;
      
      public var startConditions:int;
      
      public var iconId:String;
      
      public var order:int;
      
      public function LivenessVo()
      {
         super();
      }
   }
}

