package controllers
{
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EquipPropCmd extends SimpleCommand
   {
      
      public function EquipPropCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:UserVO = null;
         trace("EquipPropCmd");
         var _loc2_:int = int(param1.getBody());
         var _loc5_:Equipment = null;
         if(_loc2_ == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1;
            _loc5_ = _loc3_.equipments;
         }
         else
         {
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments;
         }
         var _loc4_:Object = _loc5_.currentEquip;
         BattleModelManager.getIns().equipP(_loc2_,_loc4_);
      }
   }
}

