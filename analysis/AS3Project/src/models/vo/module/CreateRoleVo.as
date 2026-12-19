package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class CreateRoleVo extends VoBasic
   {
      
      public var id:int;
      
      public var roleID:int;
      
      public var roleName:String;
      
      public var isOpen:int;
      
      public function CreateRoleVo()
      {
         super();
      }
   }
}

