package models.configs
{
   import com.game.utils.VoBasic;
   
   public class WantedConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var taskId:String;
      
      public var TaskIdArr:Array;
      
      public var specialTaskId:int;
      
      public var refreshTaskNum:int;
      
      public function WantedConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         TaskIdArr = taskId.split(";");
      }
   }
}

