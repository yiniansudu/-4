package viewers.container.uis
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.PetCollectManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.ActivityTaskManager;
   import models.managers.BattleModelManager;
   import models.managers.EveryWeekManager;
   import models.managers.GiftBagManager;
   import models.managers.LevelModelManager;
   import models.managers.LoginRewardOtherManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.ToolTopIconVo;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SafeLevVo;
   import modules.activity.model.ActivityModelManager;
   import modules.chat.ChatMediator;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.double11.model.Double11Manager;
   import modules.mail.model.MailManager;
   import modules.maze.model.MazeModelManager;
   import modules.midAutumnMc.model.MidMcModelManager;
   import modules.redPacket.model.RedPacketManager;
   import modules.task.model.TaskModelManager;
   import modules.treeDay.model.TreeDayProxy;
   import modules.union.UnionMediator;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.container.BattleMap;
   import viewers.container.TownBattleMap;
   
   public class ToolTopBarMediator extends Mediator
   {
      
      public static const NAME:String = "TopBarMediator";
      
      public function ToolTopBarMediator(param1:Object)
      {
         super("TopBarMediator",param1);
      }
      
      public function get viewer() : ToolTopBarViewer
      {
         return getViewComponent() as ToolTopBarViewer;
      }
      
      override public function onRegister() : void
      {
         var _loc3_:int = 0;
         var _loc1_:SimpleButton = null;
         super.onRegister();
         _loc3_ = 0;
         while(_loc3_ < viewer.topTool.numChildren)
         {
            _loc1_ = viewer.topTool.getChildAt(_loc3_) as SimpleButton;
            if(_loc1_)
            {
               if(_loc1_.name === "together")
               {
                  _loc1_.addEventListener("mouseOver",mouseOver);
               }
               else
               {
                  _loc1_.addEventListener("click",onClick);
               }
            }
            _loc3_++;
         }
         var _loc2_:Array = viewer.fightDailyButoons();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_)
            {
               _loc1_.removeEventListener("click",onClick);
               _loc1_.addEventListener("click",onClick);
            }
            _loc3_++;
         }
         viewer.getMc("btn_tq").addEventListener("click",onMcClick);
         viewer.getMc("btn_xswj").addEventListener("click",onShowPlayerClick);
         this.update();
         if(BattleMap.Ins && BattleMap.Ins is TownBattleMap)
         {
            if(TownBattleMap(BattleMap.Ins).weatherDay)
            {
               viewer.updateMcMoreBtn(TownBattleMap(BattleMap.Ins).weatherDay);
            }
         }
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         viewer.openFightDaily(_loc2_);
      }
      
      private function update() : void
      {
         var _loc1_:String = null;
         var _loc4_:Boolean = false;
         this.doSafeLev2();
         var _loc3_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         viewer.visible = false;
         if(_loc3_ == null || _loc3_.id == 1004)
         {
            viewer.visible = true;
            viewer.setShowPlayerBtn(GameData.isShowPlayer);
            if(UnionModelManager.getIns().unionId != "NONE" && UnionModelManager.getIns().unionId != null)
            {
               viewer.pushBtn("btn_lm");
               viewer.removeBtn("btn_tjlm");
            }
            else
            {
               viewer.removeBtn("btn_lm");
               viewer.pushBtn("btn_tjlm");
            }
            _loc3_ = LevelModelManager.getIns().getLevelByID(2002);
            if(_loc3_.passNum > 0)
            {
               viewer.pushBtn("btn_bmbc");
            }
            else
            {
               viewer.removeBtn("btn_bmbc");
            }
            if(_loc2_.level >= 20)
            {
               viewer.pushBtn("btn_zttz");
            }
            else
            {
               viewer.removeBtn("btn_zttz");
            }
            if(_loc2_.level >= 20 && !GiftBagManager.getIns().levelBagGetAllReward)
            {
               viewer.pushBtn("levelBag");
            }
            else
            {
               viewer.removeBtn("levelBag");
            }
            _loc3_ = LevelModelManager.getIns().getLevelByID(2022);
            if(_loc3_.passNum > 0)
            {
               viewer.pushBtn("btn_sssl");
            }
            else
            {
               viewer.removeBtn("btn_sssl");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.dragonBoatActivityId);
            if(_loc4_)
            {
               viewer.pushBtn("btn_slz");
            }
            else
            {
               viewer.removeBtn("btn_slz");
            }
            viewer.pushBtn("btn_2016");
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(121);
            if(_loc4_)
            {
               viewer.pushBtn("btn_hdsd");
            }
            else
            {
               viewer.removeBtn("btn_hdsd");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(217);
            if(_loc4_)
            {
               viewer.pushBtn("btn_nspk");
            }
            else
            {
               viewer.removeBtn("btn_nspk");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(219);
            if(_loc4_)
            {
               viewer.pushBtn("btn_nssd");
            }
            else
            {
               viewer.removeBtn("btn_nssd");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(560);
            if(_loc4_)
            {
               viewer.pushBtn("btn_xsrq");
            }
            else
            {
               viewer.removeBtn("btn_xsrq");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(852);
            if(_loc4_)
            {
               viewer.pushBtn("fightZn");
            }
            else
            {
               viewer.removeBtn("fightZn");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(885);
            if(_loc4_)
            {
               viewer.pushBtn("fightMonkey");
            }
            else
            {
               viewer.removeBtn("fightMonkey");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.landingRewardOther);
            if(_loc4_)
            {
               viewer.pushBtn("thank_day_2");
               checkLight("thank_day_2");
            }
            else
            {
               viewer.removeBtn("thank_day_2");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(Double11Manager.getIns().helpVo.activityId);
            _loc1_ = "double11";
            if(_loc4_)
            {
               viewer.pushBtn(_loc1_);
               checkLight(_loc1_);
            }
            else
            {
               viewer.removeBtn(_loc1_);
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.redPacketActivityId);
            _loc1_ = "redPacketTwo";
            if(_loc4_)
            {
               viewer.pushBtn(_loc1_);
               checkLight(_loc1_);
            }
            else
            {
               viewer.removeBtn(_loc1_);
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.consumeActivityId);
            if(_loc4_)
            {
               viewer.pushBtn("yearMin");
            }
            else
            {
               viewer.removeBtn("yearMin");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CloudLadderProxy.helpVo.activityId);
            if(_loc4_)
            {
               viewer.pushBtn("cloudLadder");
               checkLight("cloudLadder");
            }
            else
            {
               viewer.removeBtn("cloudLadder");
            }
            _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.jiZiId);
            if(_loc4_)
            {
               viewer.pushBtn("zmYear10");
            }
            else
            {
               viewer.removeBtn("zmYear10");
            }
            _loc4_ = TaskModelManager.getIns().getTaskHasPass1(100020);
            if(_loc4_)
            {
               viewer.pushBtn("soulMap");
            }
            else
            {
               viewer.removeBtn("soulMap");
            }
            checkToolTopIcon();
            checkToolTopIconLight();
            closeBtn();
         }
      }
      
      protected function closeBtn() : void
      {
         var _loc1_:String = null;
         if(MazeModelManager.getIns().isShow() == false)
         {
            _loc1_ = "btn_mg";
            if(viewer.hasBtn(_loc1_))
            {
               viewer.removeBtn(_loc1_);
            }
         }
      }
      
      public function checkToolTopIcon() : void
      {
         var _loc7_:int = 0;
         var _loc6_:ToolTopIconVo = null;
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc1_:Array = ItemVoManager.getIns().toolTopIconVos;
         _loc7_ = 0;
         while(_loc7_ < _loc1_.length)
         {
            _loc6_ = _loc1_[_loc7_];
            _loc5_ = false;
            _loc4_ = _loc6_.activityId > 0;
            _loc3_ = _loc6_.roleLevel > 0 && _loc6_.openDungeonId > 0;
            if(_loc4_ || _loc3_)
            {
               if(_loc4_)
               {
                  _loc5_ = ActivityModelManager.getIns().activityIsOpenById(_loc6_.activityId);
               }
               if(_loc3_)
               {
                  _loc2_ = ItemVoManager.getIns().levelIsPassById(_loc6_.openDungeonId);
                  _loc5_ = _loc2_ && Unify.p1Level >= _loc6_.roleLevel;
               }
               // Some offline configurations are newer than the bundled toolbar.
               // Keep unrelated entries usable when that symbol is absent.
               if(_loc5_ && viewer.getBtn(_loc6_.name))
               {
                  viewer.addRemoveBtn(_loc6_.name,"add");
                  viewer.getBtn(_loc6_.name).visible = true;
                  checkLight(_loc6_.name);
               }
               else
               {
                  viewer.addRemoveBtn(_loc6_.name,"remove");
               }
            }
            _loc7_++;
         }
         viewer.updatebtn();
      }
      
      public function checkToolTopIconLight() : void
      {
         var _loc7_:int = 0;
         var _loc6_:ToolTopIconVo = null;
         var _loc5_:Boolean = false;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Array = ItemVoManager.getIns().toolTopIconVos;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc7_];
            if(_loc6_.dungeonId != "-1")
            {
               _loc5_ = viewer.hasBtn(_loc6_.name);
               if(_loc5_)
               {
                  _loc1_ = _loc6_.dungeonId.split(";");
                  if(isNaN(_loc1_[0]))
                  {
                     _loc2_ = _loc6_.together.split(";");
                     _loc4_ = 0;
                     while(_loc4_ < _loc1_.length)
                     {
                        if(checkToolTopIconLight2(_loc1_[_loc4_].split(","),_loc6_.name,_loc2_[_loc4_]))
                        {
                           break;
                        }
                        _loc4_++;
                     }
                  }
                  else
                  {
                     checkToolTopIconLight2(_loc1_,_loc6_.name,_loc6_.together);
                  }
               }
            }
            _loc7_++;
         }
      }
      
      protected function checkToolTopIconLight2(param1:Array, param2:String, param3:*) : Boolean
      {
         var _loc7_:int = 0;
         var _loc6_:LevelConfigVO = null;
         var _loc5_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc6_ = LevelModelManager.getIns().getLevelByID(param1[_loc7_]);
            _loc5_ += _loc6_.dailyCount;
            _loc7_++;
         }
         var _loc4_:int = int(param3 > 0 ? param3 : _loc6_.dailyCountMax);
         _loc5_ = _loc4_ - _loc5_;
         this.updateLight(param2,_loc5_ > 0);
         return _loc5_ > 0;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc2_:String = _loc3_.name;
         viewer.closeFightDaily();
         switch(_loc2_)
         {
            case "btn_lm":
               facade.sendNotification("CMD_CREATE_UNION",2);
               break;
            case "btn_bmbc":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":4});
               break;
            case "btn_hls":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"isHuLuShou":true});
               break;
            case "btn_lxdy":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":8});
               break;
            case "btn_smsd":
               facade.sendNotification("CMD_CREATE_SHOP",101);
               break;
            case "btn_jjc":
               facade.sendNotification("CMD_CREATE_ARENA",1);
               break;
            case "btn_sssl":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":14});
               break;
            case "btn_sj":
               facade.sendNotification(Const.CMD_SYNC_DROP,false);
               facade.sendNotification("cmdGoToTown",{"gotoMenu":false});
               break;
            case "btn_mg":
               if(Unify.getItemBagEmptyNum() >= 1)
               {
                  facade.sendNotification("CMD_CREATE_MAZE");
               }
               else
               {
                  Unify.alert(0,"请预留一个背包空格");
               }
               break;
            case "btn_czlb":
               facade.sendNotification("CMD_CREATE_MALL",1);
               break;
            case "btn_qxqq":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":159});
               break;
            case "btn_hhxb":
               facade.sendNotification("CMD_CREATE_SAILING");
               break;
            case "btn_zqbb":
               facade.sendNotification("CMD_CREATE_MODULE",null,"midAutumnMc");
               break;
            case "btn_zqsd":
               facade.sendNotification("CMD_CREATE_SHOP",4);
               break;
            case "btn_ghg":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":440});
               break;
            case "btn_swxms":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":37});
               break;
            case "btn_cj":
               facade.sendNotification("CMD_CREATE_COLLECT");
               break;
            case "btn_wsjsd":
               facade.sendNotification("CMD_CREATE_SHOP",5);
               break;
            case "btn_fkwsj":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":44});
               break;
            case "btn_lht":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":53});
               break;
            case "btn_tjlm":
               facade.sendNotification("CMD_CREATE_UNION",3);
               break;
            case "btn_rnsdj":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":67});
               break;
            case "btn_2016":
               facade.sendNotification("CMD_CREATE_MODULE",null,"walkNumber");
               break;
            case "btn_xcbn":
               facade.sendNotification("CMD_CREATE_NEW_YEAR_SIGN");
               break;
            case "btn_sgzc":
               facade.sendNotification("CMD_CREATE_TIME_BOAT");
               break;
            case "btn_dcdh":
               facade.sendNotification("CMD_CREATE_PET_PK");
               break;
            case "btn_xmts":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":120});
               break;
            case "btn_hdsd":
               facade.sendNotification("CMD_CREATE_SHOP",7);
               break;
            case "btn_scdmx":
               facade.sendNotification("CMD_CREATE_QUESTION");
               break;
            case "btn_slz":
               facade.sendNotification("CMD_CREATE_DRAGON_BOAT");
               break;
            case "btn_jsj":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":167});
               break;
            case "btn_sc":
               facade.sendNotification("CMD_CREATE_MALL");
               break;
            case "btn_nspk":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":217});
               break;
            case "btn_nssd":
               facade.sendNotification("CMD_CREATE_SHOP",11);
               break;
            case "btn_zttz":
               facade.sendNotification("CMD_CREATE_THEME");
               break;
            case "btn_xsrq":
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":560});
               break;
            case "fightGm":
            case "fightZn":
            case "fightMonkey":
            case "yearMin":
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"activityAlone");
               break;
            case "double11":
               facade.sendNotification("CMD_CREATE_MODULE",null,_loc2_);
               break;
            case "thank_day_2":
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"loginReward");
               break;
            case "zmYear10":
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"giftBag");
               break;
            case "fishingPlay":
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"fishing");
               break;
            default:
               facade.sendNotification("CMD_CREATE_MODULE",null,_loc2_);
         }
      }
      
      private function onShowPlayerClick(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         GameData.isShowPlayer = Math.floor(_loc2_.currentFrame / 3);
         if(GameData.isShowPlayer == 0)
         {
            facade.sendNotification("nfShowPlayer");
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(117));
         }
         else
         {
            facade.sendNotification("nfHideplayer");
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(118));
         }
      }
      
      private function onMcClick(param1:MouseEvent) : void
      {
         facade.sendNotification("CMD_CREATE_TASK",2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_START_BATTLE",Const.I_HAVE_UNION,Const.I_NO_UNION,Const.UPDATE_TOP_BUTTON,"nfWeatherDay","NF_CHANGE_WEATHER",Const.CHECK_BUTTON_LIGHT,Const.UPDATE_REMAIN_TIME,"UPDATE_SOCIAL","UPDATE_MAIL","UPDATE_LIGHT_BY_NAME","UPDATE_LIGHT_FIGHT",Const.SYNC_DROP_COMPLETE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:ChatMediator = null;
         var _loc3_:UnionMediator = null;
         var _loc2_:Boolean = false;
         if(viewer.parent == null)
         {
            return;
         }
         switch(param1.getName())
         {
            case "NF_START_BATTLE":
               update();
               break;
            case Const.I_HAVE_UNION:
               viewer.unshiftBtn("btn_lm");
               _loc4_ = facade.retrieveMediator(ChatMediator.MName) as ChatMediator;
               if(_loc4_ == null)
               {
                  facade.sendNotification("CMD_CREATE_CHAT");
               }
               break;
            case Const.I_NO_UNION:
               viewer.removeBtn("btn_lm");
               _loc3_ = facade.retrieveMediator(UnionMediator.MName) as UnionMediator;
               if(_loc3_)
               {
                  _loc3_.removeMySelf();
               }
               _loc4_ = facade.retrieveMediator(ChatMediator.MName) as ChatMediator;
               if(_loc4_)
               {
                  _loc4_.removeMySelf();
               }
               break;
            case Const.UPDATE_TOP_BUTTON:
               this.closeBtn();
               break;
            case "nfWeatherDay":
            case "NF_CHANGE_WEATHER":
               viewer.updateMcMoreBtn(param1.getBody());
               break;
            case Const.CHECK_BUTTON_LIGHT:
               break;
            case Const.UPDATE_REMAIN_TIME:
               viewer.addTimeShow(param1.getBody() as String);
               break;
            case "UPDATE_SOCIAL":
               _loc2_ = CommonConfig.hasSocial == 1;
               if(_loc2_)
               {
                  viewer.pushBtn("btn_xswj");
               }
               else
               {
                  viewer.removeBtn("btn_xswj");
               }
               break;
            case "UPDATE_MAIL":
               checkLight("mail");
               break;
            case "UPDATE_LIGHT_BY_NAME":
               checkLight(String(param1.getBody()));
               break;
            case "UPDATE_LIGHT_FIGHT":
               checkToolTopIconLight();
               break;
            case Const.SYNC_DROP_COMPLETE:
               viewer.closeFightDaily();
         }
      }
      
      private function doSafeLev2() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:SafeLevVo = null;
         var _loc1_:String = null;
         if(RecordNewManager.getIns().safeLev == 2)
         {
            if(viewer)
            {
               _loc2_ = Unify.vos("SafeLev.xml");
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc4_];
                  _loc1_ = _loc3_.content;
                  viewer.removeBtn(_loc1_);
                  _loc4_++;
               }
            }
         }
      }
      
      private function checkBtnLight() : void
      {
      }
      
      private function checkLight(param1:String) : void
      {
         var _loc2_:SimpleButton = viewer.getBtn(param1);
         var _loc3_:Boolean = false;
         if(_loc2_ && _loc2_.visible)
         {
            switch(param1)
            {
               case "mail":
                  _loc3_ = !!MailManager.getIns().hasUnread;
                  break;
               case "redPacket":
               case "redPacketTwo":
                  _loc3_ = RedPacketManager.getIns().hasReward;
                  break;
               case "treeDay":
                  _loc3_ = TreeDayProxy.helpVo.dayMaxNum - EveryWeekManager.getIns().composeSeedNum > 0;
                  break;
               case "cloudLadder":
                  _loc3_ = CloudLadderProxy.hasLight;
                  break;
               case "fishing":
                  _loc3_ = ActivityTaskManager.getIns().canFishReward;
                  break;
               case "petCollect":
                  _loc3_ = PetCollectManager.getIns().everyNumber > 0;
                  break;
               case "horseCollect":
                  _loc3_ = HorseCollectManager.getIns().everyNumber > 0;
                  break;
               case "midAutumnMc":
                  _loc3_ = MidMcModelManager.getIns().freeNum > 0;
                  break;
               case "double11":
                  _loc3_ = Double11Manager.getIns().hasRedPoint;
                  break;
               case "thank_day_2":
                  _loc3_ = !LoginRewardOtherManager.getIns().todayIsGetReward;
                  break;
               case "btn_xcbn":
                  _loc3_ = JudgmentManager.hasSignInRedPoint;
            }
         }
         this.updateLight(param1,_loc3_);
      }
      
      private function updateLight(param1:String, param2:Boolean) : void
      {
         if(param2)
         {
            viewer.setBtnLight({
               "state":"add",
               "type":param1
            });
         }
         else
         {
            viewer.setBtnLight({
               "state":"remove",
               "type":param1
            });
         }
      }
   }
}

