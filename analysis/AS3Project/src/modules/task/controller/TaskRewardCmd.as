package modules.task.controller
{
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TaskRewardCmd extends SimpleCommand
   {
      
      public function TaskRewardCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:UpdateVo = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         "REFRESH_TASK_REWARD";
         var _loc5_:Vector.<UpdateVo> = new Vector.<UpdateVo>();
         var _loc4_:Object = param1.getBody();
         if(_loc4_["items"] && _loc4_["items"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_["items"].length)
            {
               _loc7_ = new UpdateVo();
               _loc7_.itemVo = new ItemVo();
               _loc7_.itemVo.buildFromObject(_loc4_["items"][_loc6_]);
               _loc7_.type = 0;
               _loc5_.push(_loc7_);
               _loc6_++;
            }
         }
         if(_loc4_["equips"] && _loc4_["equips"].length)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_["equips"].length)
            {
               _loc7_ = new UpdateVo();
               _loc7_.itemVo = new ItemVo();
               _loc7_.itemVo.buildFromObject(_loc4_["equips"][_loc6_]);
               _loc7_.type = 0;
               _loc5_.push(_loc7_);
               _loc6_++;
            }
         }
         var _loc2_:String = "恭喜你获得:";
         _loc2_ += "<font color=\'#FFFFFF\'>经验+" + _loc4_["addExp"] + ",灵魂+" + _loc4_["addSpirit"] + "<br>";
         for each(_loc7_ in _loc5_)
         {
            _loc2_ += ItemVoManager.getIns().getPropName(_loc7_.itemVo.id) + "x" + _loc7_.itemVo.count + ",";
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc7_);
         }
         _loc2_ = _loc2_.substring(0,_loc2_.length - 1) + "<font>";
         CreateComponent.createAutoWarnBar(_loc2_);
         if(_loc5_.length > 0)
         {
            _loc5_.length = 0;
            _loc5_ = null;
         }
         if(_loc4_.addExp && _loc4_.addExp > 0)
         {
            if(UserModelManager.getIns().playerUserVo1)
            {
               UserModelManager.getIns().addExp(0,_loc4_.addExp,0);
            }
            if(UserModelManager.getIns().playerUserVo2)
            {
               UserModelManager.getIns().addExp(0,0,_loc4_.addExp);
            }
         }
         UserModelManager.getIns().addSpirit(_loc4_["addSpirit"]);
         UserModelManager.getIns().getCurretPlayerInfo().taskListVo.remove(_loc4_["taskId"]);
         facade.sendNotification(Const.REMOVE_BUTTON_LIGHT,"task");
         facade.sendNotification("REFRESH_TASK_COPY");
      }
   }
}

