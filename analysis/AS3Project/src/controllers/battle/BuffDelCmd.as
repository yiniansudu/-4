package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.PlayerEntity;
   
   public class BuffDelCmd extends SimpleCommand
   {
      
      public function BuffDelCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:UserVO = null;
         var _loc2_:BuffVO = param1.getBody() as BuffVO;
         SimpleTextLog.getIns().log2("BuffDelCmd=" + _loc2_.config.id,_loc2_.id,_loc2_.config.name,BattleModelManager.getIns().getGameTimer());
         var _loc4_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.targetId) as PlayerEntity;
         if(_loc4_ && _loc4_.deleted == false)
         {
            _loc4_.delBuff(_loc2_);
         }
         if(_loc4_ && _loc4_.userVo)
         {
            _loc3_ = _loc4_.userVo;
         }
         facade.sendNotification("nfDelBuff",{
            "buff":_loc2_,
            "user":_loc3_
         });
      }
   }
}

