package models.vo
{
   import com.game.utils.VoBasic;
   
   public class BuffSceneConfigVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var ctype:int;
      
      public var effectType:int;
      
      public var consumeType:int;
      
      public var buffEffect:Number;
      
      public var attributes:String;
      
      public var consumeParam:int;
      
      public var describe:String;
      
      public var idProcessing:int;
      
      public var typeProcessing:int;
      
      public var resourceId:int;
      
      public var buffId:int;
      
      public var isPercent:int;
      
      public function BuffSceneConfigVo()
      {
         super();
      }
   }
}

