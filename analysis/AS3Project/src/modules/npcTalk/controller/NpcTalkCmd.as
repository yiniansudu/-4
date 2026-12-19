package modules.npcTalk.controller
{
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.NpcConfigVO;
   import modules.npcTalk.utils.NpcTalkConst;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class NpcTalkCmd extends SimpleCommand
   {
      
      public function NpcTalkCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Number = NaN;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:LevelConfigVO = null;
         var _loc10_:Boolean = false;
         var _loc11_:int = 0;
         facade.sendNotification("NOW_CAN_CLOSE");
         var _loc8_:RequestProxy = new RequestProxy();
         var _loc12_:NpcConfigVO;
         var _loc9_:Object;
         switch((_loc12_ = (_loc9_ = param1.getBody()).npcVo as NpcConfigVO).id)
         {
            case 2025:
               if(_loc9_.index == 1)
               {
                  _loc3_ = 2027;
                  _loc2_ = LevelModelManager.getIns().getLevelByID(_loc3_).dailyCount;
                  if(_loc2_ > 0)
                  {
                     CreateComponent.createAutoWarnBar("不可重复挑战",3,76);
                  }
                  else
                  {
                     facade.sendNotification(Const.CMD_SYNC_DROP);
                     facade.sendNotification("cmdCreateBattle",_loc3_);
                  }
               }
               else if(_loc9_.index == 2)
               {
                  facade.sendNotification("CMD_CREATE_SHOP",1);
               }
               break;
            case 2051:
               if(_loc9_.index == 1)
               {
                  facade.sendNotification("CMD_CREATE_UN_REDPACKET",2);
                  return;
               }
               if(_loc9_.index == 2)
               {
                  facade.sendNotification("CMD_CREATE_UN_REDPACKET",3);
                  return;
               }
               break;
            case 2081:
               facade.sendNotification("CMD_CREATE_FA_TRAN");
               break;
            case 2101:
               if(_loc9_.index == 1)
               {
                  facade.sendNotification("cmdCreateBattle",7001);
               }
               else if(_loc9_.index == 2)
               {
                  facade.sendNotification("CMD_CREATE_MODULE",1,"petEquipDrop");
               }
               else if(_loc9_.index == 3)
               {
                  facade.sendNotification("CMD_CREATE_MODULE",2,"petEquipDrop");
               }
               else if(_loc9_.index == 4)
               {
                  facade.sendNotification("CMD_CREATE_MODULE",3,"petEquipDrop");
               }
               break;
            case 2082:
               if(_loc9_.index == 1)
               {
                  facade.sendNotification("CMD_CREATE_STONE_JOIN_MELT");
               }
               else if(_loc9_.index == 2)
               {
                  facade.sendNotification("CMD_CREATE_SHOP",10);
               }
               break;
            case 2083:
               Unify.openWebByUrl(_loc12_.dungeonId);
               return;
            case 2085:
               if(TaskModelManager.getIns().getTaskHasPass1(_loc12_.taskId))
               {
                  _loc8_.openModule("soulMap");
               }
               else
               {
                  _loc8_.alert(517);
               }
               return;
         }
         if(_loc12_.id >= 2030 && _loc12_.id <= 2050)
         {
            _loc5_ = int(_loc9_.index) - 1;
            _loc7_ = int(_loc12_.dungeonIds[_loc5_]);
            _loc4_ = LevelModelManager.getIns().getLevelByID(_loc7_);
            if(UserModelManager.getIns().getCurretPlayerInfo().p1.level < _loc4_.needLevel)
            {
               CreateComponent.createAutoWarnBar("等级不足" + _loc4_.needLevel + "级");
               return;
            }
            _loc10_ = false;
            _loc10_ = _loc4_.getCanEnter(true);
            if(_loc10_)
            {
               facade.sendNotification(Const.CMD_SYNC_DROP);
               facade.sendNotification("cmdCreateBattle",_loc7_,"-1");
            }
         }
         var _loc6_:Array = NpcTalkConst.NPC_SHOPS;
         _loc11_ = 0;
         while(_loc11_ < _loc6_.length)
         {
            if(_loc12_.id == _loc6_[_loc11_])
            {
               facade.sendNotification("CMD_CREATE_SHOP",8);
            }
            _loc11_++;
         }
      }
   }
}

