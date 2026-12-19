package modules.wardRobe.controller
{
   import models.managers.ClickRoleHead;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UpdateUserCmd extends SimpleCommand
   {
      
      public function UpdateUserCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = param1.getBody();
         var _loc2_:int = int(_loc3_.id);
         var _loc6_:String = _loc3_.part;
         var _loc5_:int = int(_loc3_.type);
         var _loc4_:UserVO = ClickRoleHead.userVo;
         if(_loc5_ == 1)
         {
            _loc4_.equipments[_loc6_] = _loc2_;
            if(_loc4_.children)
            {
               _loc4_.children.equipments[_loc6_] = _loc2_;
            }
         }
         else
         {
            _loc4_.equipments[_loc6_] = -1;
            if(_loc4_.children)
            {
               _loc4_.children.equipments[_loc6_] = -1;
            }
         }
         facade.sendNotification("REFRESH_DATA",{
            "userId":_loc4_.userId,
            "pNum":_loc4_.ps,
            "id":_loc2_,
            "type":_loc5_,
            "part":_loc6_
         });
         facade.sendNotification("nfPlayerChangeFashion",_loc4_.ps);
      }
   }
}

