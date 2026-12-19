package models.vo
{
   import com.game.utils.VoBasic;
   
   public class BehaviorConfigVO extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var type:String;
      
      public var value:Array;
      
      public var value2:Array;
      
      public function BehaviorConfigVO()
      {
         super();
      }
   }
}

