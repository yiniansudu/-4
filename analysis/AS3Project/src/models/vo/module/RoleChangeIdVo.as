package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class RoleChangeIdVo extends VoBasic
   {
      
      public var id:int;
      
      public var index:int;
      
      public var roleName:String;
      
      public var minName:String;
      
      public var roleType:int;
      
      public var initRoleId:int;
      
      public var frameIndex:int;
      
      public function RoleChangeIdVo()
      {
         super();
      }
   }
}

