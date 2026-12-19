package models.vo
{
   import com.game.utils.VoBasic;
   
   public class BuffSceneVo extends VoBasic
   {
      
      public var id:int;
      
      public var num:Number;
      
      public var time:Number;
      
      public var consumeType:int;
      
      public var buffId:int;
      
      public var die:Boolean;
      
      public var configId:int;
      
      public var eid:Number;
      
      public var skid:int;
      
      public var forever:Boolean;
      
      public function BuffSceneVo()
      {
         super();
      }
   }
}

