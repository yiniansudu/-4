package controllers.battle
{
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.PlayerEntity;
   
   public class BuffChangeCmd extends SimpleCommand
   {
      
      public function BuffChangeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BuffVO = param1.getBody() as BuffVO;
         trace("BuffChangeCmd=" + _loc2_.config.id);
         var _loc3_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.targetId) as PlayerEntity;
         if(_loc3_)
         {
            _loc3_.changeBuff(_loc2_);
         }
      }
   }
}

