package modules.activity
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.configs.CommonConfig;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.MediatorBasic;
   import modules.activity.controller.AgainFightCmd;
   import modules.activity.model.ActivityModelManager;
   import modules.activity.view.ActivityChildMediator;
   import modules.activity.view.ActivityCopyMediator;
   import modules.activity.view.ActivityHelpMediator;
   import modules.activity.view.ActivityPetEquipMediator;
   import modules.activity.view.ActivityTimeMediator;
   import modules.activity.view.ChristmasMediator;
   import modules.activity.view.EDCChildMediator;
   import modules.activity.view.EveryDayCopyMediator;
   import modules.activity.view.HuLuShouCopyMediator;
   import modules.activity.view.IceCopyMediator;
   import modules.activity.view.MoreBuffMediator;
   import modules.activity.view.MoreCopyMediator;
   import modules.activity.view.NianShouMediator;
   import modules.activity.view.QixiMediator;
   import modules.activity.view.ShouyouMediator;
   import modules.activity.view.WeekendMediator;
   import modules.activity.view.XsrqMediator;
   import modules.activity.view.ZhuwuMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivityMediator extends MediatorBasic
   {
      
      private var _viewer:ActivityModule;
      
      public function ActivityMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ActivityMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as ActivityModule;
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         super.onRegister();
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc3_:ActivityVo = param1 as ActivityVo;
         var _loc2_:Array = CommonConfig.moreBuffActivityId.split(";");
         if(_loc3_.type == 1)
         {
            if(_loc3_.id == 25)
            {
               facade.sendNotification("CMD_CREATE_INVITEPLAYER");
            }
            else if(_loc3_.id == CommonConfig.boBing)
            {
               facade.sendNotification("CMD_CREATE_MODULE",null,"midAutumnMc");
            }
            else
            {
               if(_loc3_.id >= _loc2_[0] && _loc3_.id <= _loc2_[_loc2_.length - 1])
               {
                  _viewer.viewvisible = false;
                  facade.sendNotification("OPEN_MOREBUFF",param1);
                  return;
               }
               if(_loc3_.id == 126)
               {
                  facade.sendNotification("CMD_CREATE_DRAGON_BOAT");
               }
               else if(_loc3_.id == 221)
               {
                  facade.sendNotification("CMD_CREATE_YUANXIAO");
               }
               else
               {
                  if(_loc3_.id == 290)
                  {
                     _viewer.viewvisible = false;
                     facade.sendNotification("OPEN_SHOUYOU",param1);
                     return;
                  }
                  if(_loc3_.id == CommonConfig.dragonBoatActivityId)
                  {
                     facade.sendNotification("CMD_CREATE_DRAGON_BOAT");
                  }
                  else if(_loc3_.id == 692)
                  {
                     facade.sendNotification("CMD_CREATE_RECHARGE",5);
                  }
                  else if(_loc3_.childId == "loginReward")
                  {
                     facade.sendNotification("CMD_CREATE_MODULE","thank_day_2","loginReward");
                  }
                  else if(_loc3_.id == 937)
                  {
                     facade.sendNotification("CMD_CREATE_MODULE","argotReward","activityAlone");
                  }
               }
            }
            removeMySelf();
         }
         else if(_loc3_.type == 8)
         {
            facade.sendNotification("CMD_CREATE_NEW_YEAR_SIGN");
            removeMySelf();
         }
         else if(_loc3_.type == 11)
         {
            facade.sendNotification("CMD_CREATE_MALL",1);
            removeMySelf();
         }
         else if(_loc3_.type == 3)
         {
            _viewer.viewvisible = false;
            if(_loc3_.id == 428)
            {
               facade.sendNotification("OPEN_EVERYDAY_COPY",param1.id);
            }
            else
            {
               facade.sendNotification("OPEN_ACTIVITY_COPY",param1);
            }
         }
         else if(_loc3_.type == 16)
         {
            _viewer.viewvisible = false;
            facade.sendNotification("OPEN_ACTIVITY_TIME",param1);
         }
         else if(_loc3_.type == 18)
         {
            facade.sendNotification("CMD_CREATE_LOCK_CLOUD");
            removeMySelf();
         }
         else if(_loc3_.type == 19)
         {
            _viewer.viewvisible = false;
            facade.sendNotification("OPEN_WEEKEND",param1);
         }
         else if(_loc3_.type == 21)
         {
            Unify.openWebByUrl(_loc3_.url);
            removeMySelf();
         }
         else if(ActivityModelManager.getIns().isShowActivity(_loc3_.type))
         {
            _viewer.viewvisible = false;
            if(_loc3_.id == 560)
            {
               facade.sendNotification("OPEN_XSRQ",_loc3_);
            }
            else
            {
               facade.sendNotification("OPEN_ACTIVITY_CHILD",param1);
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new ActivityChildMediator("ACTIVITY_CHILD_MEDIATOR",_viewer));
         facade.registerMediator(new ActivityCopyMediator("ACTIVITY_COPY_MEDIATOR",_viewer));
         facade.registerMediator(new EveryDayCopyMediator("EVERYDAY_COPY_MEDIATOR",_viewer));
         facade.registerMediator(new HuLuShouCopyMediator("HULUSHOU_COPY_MEDIATOR",_viewer));
         facade.registerMediator(new ActivityHelpMediator("ACTIVITY_HELP_MEDIATOR",_viewer));
         facade.registerMediator(new EDCChildMediator("EDCCHILD_MEDIATOR",_viewer));
         facade.registerMediator(new IceCopyMediator("ICE_COPY_MEDIATOR",_viewer));
         facade.registerMediator(new ZhuwuMediator("ZHUWU_MEDIATOR",_viewer));
         facade.registerMediator(new QixiMediator("QIXI_MEDIATOR",_viewer));
         facade.registerMediator(new ActivityPetEquipMediator("ACTIVITY_PETEQUIP_MEDIATOR",_viewer));
         facade.registerMediator(new ActivityTimeMediator("ACTIVITY_TIME_MEDIATOR",_viewer));
         facade.registerMediator(new ChristmasMediator("CHRISTMAS_MEDIATOR",_viewer));
         facade.registerMediator(new MoreBuffMediator("MOREBUFF_MEDIATOR",_viewer));
         facade.registerMediator(new XsrqMediator("XSRQ_MEDIATOR",_viewer));
         facade.registerMediator(new MoreCopyMediator("MORE_COPY_MEDIATOR",_viewer));
         facade.registerMediator(new NianShouMediator("NIANSHOU_MEDIATOR",_viewer));
         facade.registerMediator(new ShouyouMediator("SHOUYOU_MEDIATOR",_viewer));
         facade.registerMediator(new WeekendMediator("WEEKEND_MEDIATOR",_viewer));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SHOW_MAIN_PANEL":
               _viewer.viewvisible = true;
               break;
            case "CLOSE_MAIN":
               removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SHOW_MAIN_PANEL","CLOSE_MAIN"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      public function open(param1:Object) : void
      {
         var _loc2_:ActivityVo = null;
         if(param1 && _viewer)
         {
            if(param1.activityId)
            {
               _viewer.viewvisible = false;
               if(param1.activityId == 4)
               {
                  facade.sendNotification("OPEN_ICE_COPY",param1);
               }
               else if(param1.activityId == 37)
               {
                  facade.sendNotification("OPEN_ZHUWU",param1.activityId);
               }
               else if(param1.activityId == 52)
               {
                  _loc2_ = ItemVoManager.getIns().getActivityById(param1.activityId);
                  facade.sendNotification("OPEN_ACTIVITY_PETEQUIP",_loc2_);
               }
               else if(param1.activityId == 67)
               {
                  facade.sendNotification("OPEN_CHRISTMAS",{
                     "id1":67,
                     "id2":68
                  });
               }
               else if(param1.activityId == 101)
               {
                  facade.sendNotification("OPEN_MORE_COPY",{
                     "id1":101,
                     "id2":106,
                     "id3":599
                  });
               }
               else if(param1.activityId == 440)
               {
                  facade.sendNotification("OPEN_QIXI",param1.activityId);
               }
               else if(param1.activityId == 159)
               {
                  facade.sendNotification("OPEN_QIXI",param1.activityId);
               }
               else if(param1.activityId == 217)
               {
                  facade.sendNotification("OPEN_NIANSHOU",{
                     "id1":217,
                     "id2":218,
                     "id3":819
                  });
               }
               else if(param1.activityId == 262)
               {
                  facade.sendNotification("OPEN_NIANSHOU",{
                     "id1":262,
                     "id2":263,
                     "id3":869
                  });
               }
               else if(param1.activityId == 560)
               {
                  _loc2_ = ItemVoManager.getIns().getActivityById(param1.activityId);
                  facade.sendNotification("OPEN_XSRQ",_loc2_);
               }
               else
               {
                  facade.sendNotification("OPEN_EVERYDAY_COPY",param1.activityId);
               }
            }
            if(param1.isHuLuShou)
            {
               _viewer.viewvisible = false;
               facade.sendNotification("OPEN_HULUSHOU_COPY");
            }
         }
         else
         {
            _viewer.viewvisible = true;
            _viewer.open();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = int(param1.paramData || 0);
         if(_loc2_ > 0)
         {
            open({"activityId":_loc2_});
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         facade.removeMediator("ACTIVITY_CHILD_MEDIATOR");
         facade.removeMediator("ACTIVITY_COPY_MEDIATOR");
         facade.removeMediator("EVERYDAY_COPY_MEDIATOR");
         facade.removeMediator("HULUSHOU_COPY_MEDIATOR");
         facade.removeMediator("ACTIVITY_HELP_MEDIATOR");
         facade.removeMediator("EDCCHILD_MEDIATOR");
         facade.removeMediator("ICE_COPY_MEDIATOR");
         facade.removeMediator("ACTIVITY_PETEQUIP_MEDIATOR");
         facade.removeMediator("CHRISTMAS_MEDIATOR");
         facade.removeMediator("MOREBUFF_MEDIATOR");
         facade.removeMediator("ACTIVITY_TIME_MEDIATOR");
         facade.removeMediator("MORE_COPY_MEDIATOR");
         facade.removeMediator("XSRQ_MEDIATOR");
         facade.removeMediator("ZHUWU_MEDIATOR");
         facade.removeMediator("QIXI_MEDIATOR");
         facade.removeMediator("NIANSHOU_MEDIATOR");
         facade.removeMediator("SHOUYOU_MEDIATOR");
         facade.removeMediator("WEEKEND_MEDIATOR");
         facade.removeCommand("AGAIN_FIGHT");
         super.onRemove();
      }
   }
}

