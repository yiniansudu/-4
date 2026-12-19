package controllers
{
   import controllers.createModule.CreateNpcTalkCmd;
   import controllers.createModule.CreateShopCmd;
   import controllers.createModule.CreateSmallHelpCmd;
   import controllers.createModule.CreateTaskCmd;
   import controllers.createModule.CreateUnionCmd;
   import models.managers.ModuleManager;
   import models.vo.NpcConfigVO;
   import modules.npcTalk.utils.NpcTalkConst;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   
   public class ClickNPcCmd extends SimpleCommand
   {
      
      public function ClickNPcCmd()
      {
         super();
         "cmdClickNpc";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc4_:NpcConfigVO = param1.getBody() as NpcConfigVO;
         if(BattleMap.Ins)
         {
            BattleMap.Ins.onClickNpc();
         }
         if(Unify.hasCdTime("clickNpc",2,""))
         {
            return;
         }
         if(_loc4_.id == 2020)
         {
            if(ModuleManager.getIns().hasModule("UnionMediator") == false && CreateUnionCmd.OnReadying == false)
            {
               facade.sendNotification("CMD_CREATE_UNION",0);
               return;
            }
         }
         else if(_loc4_.id == 2021)
         {
            if(ModuleManager.getIns().hasModule("TaskMediator") == false && CreateTaskCmd.OnReadying == false)
            {
               facade.sendNotification("CMD_CREATE_TASK",1);
               return;
            }
         }
         else
         {
            if(_loc4_.id == 2022)
            {
               CreateComponent.createAutoWarnBar("【*】已进入关卡：螺旋地狱！");
               LocalServerMethod.CreateBattle(2007);
               return;
            }
            if(_loc4_.id == 2023)
            {
               if(ModuleManager.getIns().hasModule("ShopMediator") == false && CreateShopCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_SHOP");
                  return;
               }
            }
            else if(_loc4_.id == 2024)
            {
               if(ModuleManager.getIns().hasModule("MoreManBattleModule") == false && CreateShopCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_MORE_MAN_BATTLE");
                  return;
               }
            }
            else if(_loc4_.id == 2027)
            {
               if(ModuleManager.getIns().hasModule("SmallHelpMediator") == false && CreateSmallHelpCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_SMALLHELP","union_yaoyuan");
                  return;
               }
            }
            else if(_loc4_.id == 2101)
            {
               if(ModuleManager.getIns().hasModule("NpcTalkMediator") == false && CreateNpcTalkCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_NPCTALK",_loc4_.id);
                  return;
               }
            }
            else if(_loc4_.id == 2056)
            {
               if(ModuleManager.getIns().hasModule("JobRankMediator") == false && CreateNpcTalkCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_MODULE",null,"jobRank");
                  return;
               }
            }
            else if(_loc4_.id == 2084)
            {
               if(ModuleManager.getIns().hasModule("Double11Mediator") == false && CreateNpcTalkCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_MODULE",null,"double11");
                  return;
               }
            }
            else
            {
               if(_loc4_.id == 2083)
               {
                  facade.sendNotification("CMD_CREATE_NPCTALK",_loc4_.id);
                  return;
               }
               switch(_loc4_.id)
               {
                  case 2025:
                  case 2051:
                  case 2081:
                  case 2082:
                  case 2085:
                  case 2086:
                     if(ModuleManager.getIns().hasModule("NpcTalkMediator") == false && CreateNpcTalkCmd.OnReadying == false)
                     {
                        facade.sendNotification("CMD_CREATE_NPCTALK",_loc4_.id);
                        return;
                     }
               }
            }
         }
         if(_loc4_.type == 2)
         {
            facade.sendNotification("CMD_CREATE_PET_NPC_TRAIN",_loc4_.id);
            return;
         }
         var _loc2_:Array = NpcTalkConst.NPC_SHOPS;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc4_.id == _loc2_[_loc3_])
            {
               if(ModuleManager.getIns().hasModule("NpcTalkMediator") == false && CreateNpcTalkCmd.OnReadying == false)
               {
                  facade.sendNotification("CMD_CREATE_NPCTALK",_loc4_.id);
                  return;
               }
            }
            _loc3_++;
         }
         if(_loc4_.id >= 2030 && _loc4_.id <= 2050)
         {
            if(ModuleManager.getIns().hasModule("NpcTalkMediator") == false && CreateNpcTalkCmd.OnReadying == false)
            {
               facade.sendNotification("CMD_CREATE_NPCTALK",_loc4_.id);
               return;
            }
         }
      }
   }
}

