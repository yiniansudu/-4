package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class NpcChangeVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var changeId:int;
      
      public var changeNum:int;
      
      public var changeTarget:int;
      
      public var changeTimeMax:int;
      
      public var name:String;
      
      public function NpcChangeVo()
      {
         super();
      }
   }
}

