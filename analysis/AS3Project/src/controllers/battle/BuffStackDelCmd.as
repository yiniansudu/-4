package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class BuffStackDelCmd extends SimpleCommand
   {
      
      public function BuffStackDelCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc6_:BuffEffectEntity = null;
         var _loc4_:int = 0;
         "cmdBuffStackDel";
         var _loc2_:BuffVO = param1.getBody() as BuffVO;
         var _loc5_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.targetId) as PlayerEntity;
         SimpleTextLog.getIns().log2("cmdBuffStackDel",_loc2_.config.id,"id=" + _loc2_.id);
         if(_loc5_)
         {
            if(_loc5_.userVo)
            {
               if(_loc2_.config.changeType != 32)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc5_.getDisplayLayer(1).numChildren)
                  {
                     _loc6_ = _loc5_.getDisplayLayer(1).getChildAt(_loc3_) as BuffEffectEntity;
                     if(_loc6_ && _loc6_.ID == _loc2_.id)
                     {
                        _loc4_ = 1;
                        _loc4_ = _loc2_.children.length + 1;
                        _loc6_.GotoAndStop(_loc4_);
                        break;
                     }
                     _loc3_++;
                  }
               }
            }
         }
      }
   }
}

