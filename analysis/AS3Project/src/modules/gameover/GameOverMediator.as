package modules.gameover
{
   import com.game.utils.Filters;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.EveryWeekManager;
   import models.managers.LevelModelManager;
   import models.managers.ModuleManager;
   import models.managers.MusicManager;
   import models.managers.NewGuidManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.DungeonTreasureVo;
   import modules.MediatorBasic;
   import modules.activity.controller.AgainFightCmd;
   import modules.arena.model.ArenaModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameOverMediator extends MediatorBasic
   {
      
      private var _viewer:GameOverModule;
      
      private var openType:String;
      
      public function GameOverMediator(param1:String = null, param2:Object = null)
      {
         NAME = "GameOverMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         var _loc5_:int = 0;
         var _loc9_:Object = null;
         var _loc7_:RequestVO = null;
         _loc5_ = 0;
         var _loc6_:String = null;
         _loc9_ = null;
         _loc7_ = null;
         var _loc2_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:RequestVO = null;
         _viewer = viewComponent as GameOverModule;
         super.onRegister();
         if(_viewer.hasBtn("btn_cxtz"))
         {
            _viewer.getBtn("btn_cxtz").addEventListener("click",onSendMessage);
         }
         if(_viewer.hasBtn("btn_wybq"))
         {
            _viewer.getBtn("btn_wybq").addEventListener("click",onSendMessage);
         }
         if(_viewer.hasBtn("btn_ckgl"))
         {
            _viewer.getBtn("btn_ckgl").addEventListener("click",onSendMessage);
         }
         _viewer.getBtn("btn_fhdt").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            if(_viewer.hasBtn("btn_cxtz") && _viewer.hasBtn("btn_wybq") && !_viewer.isWin)
            {
               _viewer.getBtn("btn_cxtz").x = -48;
            }
            if(_viewer.hasBtn("btn_cxtz") && _viewer.isWin)
            {
               _viewer.getBtn("btn_cxtz").parent.removeChild(_viewer.getBtn("btn_cxtz"));
            }
            if(_viewer.hasBtn("btn_wybq") && _viewer.getBtn("btn_wybq").parent)
            {
               _viewer.getBtn("btn_wybq").parent.removeChild(_viewer.getBtn("btn_wybq"));
            }
         }
         if(BattleModelManager.getIns().isTeam)
         {
            if(_viewer.hasBtn("btn_cxtz"))
            {
               _viewer.getBtn("btn_cxtz").parent.removeChild(_viewer.getBtn("btn_cxtz"));
            }
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.id == 1)
         {
            if(!_viewer.isWin && NewGuidManager.getIns().getCurr() && NewGuidManager.getIns().getCurr().id < 7)
            {
               if(_viewer.hasBtn("btn_cxtz"))
               {
                  _viewer.getBtn("btn_cxtz").parent.removeChild(_viewer.getBtn("btn_cxtz"));
               }
               if(_viewer.hasBtn("btn_wybq"))
               {
                  _viewer.getBtn("btn_wybq").parent.removeChild(_viewer.getBtn("btn_wybq"));
               }
               if(_viewer.hasBtn("btn_ckgl"))
               {
                  _viewer.getBtn("btn_ckgl").parent.removeChild(_viewer.getBtn("btn_ckgl"));
               }
               if(_viewer.hasBtn("btn_fhdt"))
               {
                  _viewer.getBtn("btn_fhdt").x = 382;
               }
            }
         }
         var _loc8_:String = ResourceManager.getIns().getAssetURLByName("sound");
         var _loc3_:String = "win";
         if(_viewer.isWin)
         {
            MusicManager.getIns().playSoundEffect(_loc8_,_loc3_);
         }
         else
         {
            _loc3_ = "lose";
            MusicManager.getIns().playSoundEffect(_loc8_,_loc3_);
         }
         if(BattleModelManager.getIns().levelInfo.isPKSelf())
         {
            _loc5_ = _viewer.isWin == true ? 1 : 2;
            _loc9_ = {"isSuccess":_loc5_};
            _loc7_ = new RequestVO("scene.rankHandler.robotBattle",_loc9_,pkBackFunction);
            facade.sendNotification("cmdRequestServer",_loc7_);
            _viewer.visible = false;
         }
         else if(BattleModelManager.getIns().levelInfo.isPK())
         {
            _loc5_ = _viewer.isWin == true ? 1 : 2;
            _loc6_ = BattleModelManager.getIns().pkEndData.pkRecordId;
            _loc9_ = {
               "isSuccess":_loc5_,
               "pkRecordId":_loc6_
            };
            if(BattleModelManager.getIns().pkEndData.isfightBack)
            {
               _loc9_.isfightBack = 1;
            }
            _loc7_ = new RequestVO(ArenaModelManager.ARENA_END_FIGHT,_loc9_,pkBackFunction);
            facade.sendNotification("cmdRequestServer",_loc7_);
            _viewer.visible = false;
         }
         else if(BattleModelManager.getIns().levelInfo.isQC())
         {
            _viewer.showQCView();
            _viewer.getBtn("btn_fh").addEventListener("click",onSendMessage);
         }
         else if(BattleModelManager.getIns().levelInfo.isPetPk())
         {
            _loc2_ = _viewer.isWin == true ? 1 : 2;
            _loc4_ = {
               "isSuccess":_loc2_,
               "pkRecordId":BattleModelManager.getIns().pkEndData.pkRecordId
            };
            if(BattleModelManager.getIns().pkEndData.isfightBack)
            {
               _loc4_.isfightBack = 1;
            }
            _loc1_ = new RequestVO("scene.rankPetHandler.endBattle",_loc4_,petPkBackFunction);
            facade.sendNotification("cmdRequestServer",_loc1_);
            _viewer.visible = false;
         }
         else if(BattleModelManager.getIns().levelInfo.isPetTrain())
         {
            _viewer.showPetTrainView();
            _viewer.getBtn("btn_return_petTrain").addEventListener("click",onSendMessage);
         }
         else if(BattleModelManager.getIns().levelInfo.isNewSWXMReward())
         {
            _viewer.showShouweiView();
            _viewer.getBtn("btn_fhdt").addEventListener("click",onSendMessage);
            _viewer.getBtn("btn_reward").addEventListener("click",onSendMessage);
            if(_viewer.hasBtn("btn_cxtz"))
            {
               _viewer.getBtn("btn_cxtz").addEventListener("click",onSendMessage);
            }
            if(_viewer.hasBtn("btn_wybq"))
            {
               _viewer.getBtn("btn_wybq").addEventListener("click",onSendMessage);
            }
            if(_viewer.hasBtn("btn_ckgl"))
            {
               _viewer.getBtn("btn_ckgl").addEventListener("click",onSendMessage);
            }
         }
         else if(BattleModelManager.getIns().levelInfo.isPantao() || BattleModelManager.getIns().levelInfo.isPantao2())
         {
            _viewer.showPanTaoView();
            _viewer.getBtn("btn_fhdt").addEventListener("click",onSendMessage);
            _viewer.getBtn("btn_reward").addEventListener("click",onSendMessage);
            if(_viewer.hasBtn("btn_cxtz"))
            {
               _viewer.getBtn("btn_cxtz").addEventListener("click",onSendMessage);
            }
            if(_viewer.hasBtn("btn_wybq"))
            {
               _viewer.getBtn("btn_wybq").addEventListener("click",onSendMessage);
            }
            if(_viewer.hasBtn("btn_ckgl"))
            {
               _viewer.getBtn("btn_ckgl").addEventListener("click",onSendMessage);
            }
         }
      }
      
      private function backFunction(param1:int) : void
      {
         if(param1 == 0)
         {
            facade.sendNotification("cmdGoToTown");
         }
         else
         {
            facade.removeMediator(NAME);
         }
      }
      
      private function pkBackFunction(param1:Object) : void
      {
         _viewer.visible = true;
         initPkEndData();
         UserModelManager.getIns().getCurretPlayerInfo().arenaCoin = param1.arenaCoin;
         BattleModelManager.getIns().pkEndData.addArenaCoin = param1.addArenaCoin;
         BattleModelManager.getIns().pkEndData.exploitPoint = param1.exploitPoint;
         _viewer.showPKView(BattleModelManager.getIns().pkEndData);
         _viewer.getBtn("btn_fh").addEventListener("click",onSendMessage);
         openType = "CMD_CREATE_ARENA";
         if(BattleModelManager.getIns().pkEndData.isPkSelf)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum > 0)
            {
               UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum--;
            }
         }
      }
      
      private function initPkEndData() : void
      {
         var _loc1_:Object = BattleModelManager.getIns().pkEndData;
         delete _loc1_["addArenaCoin"];
         delete _loc1_["addPetArenaCoin"];
      }
      
      private function petPkBackFunction(param1:Object) : void
      {
         _viewer.visible = true;
         initPkEndData();
         UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin = param1.petArenaCoin;
         BattleModelManager.getIns().pkEndData.addPetArenaCoin = param1.addPetArenaCoin;
         BattleModelManager.getIns().pkEndData.exploitPoint = param1.exploitPoint;
         _viewer.showPKView(BattleModelManager.getIns().pkEndData);
         _viewer.getBtn("btn_fh").addEventListener("click",onSendMessage);
         openType = "CMD_CREATE_PET_PK";
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_SECOND_PASS" === _loc2_)
         {
            facade.removeMediator(NAME);
            facade.sendNotification("cmdGoToTown");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_SECOND_PASS"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var bname:String;
         var levInfo:LevelConfigVO;
         var lev:int;
         var canNotIn:Boolean;
         var url:String;
         var charId:int;
         var warnBar:WarnBar;
         var rvo:RequestVO;
         var item:Array;
         var reward:Object;
         var k:int;
         var e:Event = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         if(BattleModelManager.getIns().levelInfo.isQC())
         {
            if(BattleModelManager.getIns().isP2Pk)
            {
               facade.removeMediator(NAME);
               facade.sendNotification("cmdCreateBattle",1004);
            }
            else if(BattleModelManager.getIns().lasetLevel && BattleModelManager.getIns().lasetLevel.isMutilPlayerMap())
            {
               facade.removeMediator(NAME);
               facade.sendNotification("cmdCreateBattle",BattleModelManager.getIns().lasetLevel.id);
               BattleModelManager.getIns().lasetLevel = null;
            }
            else
            {
               facade.removeMediator(NAME);
               facade.sendNotification("cmdCreateBattle",1007);
            }
            return;
         }
         bname = btn.name;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            if(bname == "btn_fhdt")
            {
               bname = "btn_fh";
            }
         }
         switch(bname)
         {
            case "btn_fhdt":
               facade.removeMediator(NAME);
               facade.sendNotification("cmdGoToTown");
               break;
            case "btn_cxtz":
               levInfo = BattleModelManager.getIns().levelInfo;
               if(levInfo.isSeaWar())
               {
                  replaySeaWar();
                  return;
               }
               if(levInfo.challengeAgainByTicket == 0)
               {
                  facade.removeMediator(NAME);
               }
               if(levInfo.isHide == 1)
               {
                  lev = levInfo.fromId;
                  levInfo = LevelModelManager.getIns().getLevelByID(lev);
                  if(!levInfo)
                  {
                     throw new Error("找不到副本=" + lev);
                  }
               }
               if(levInfo.id == 1014)
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum < 5)
                  {
                     CreateComponent.createAutoWarnBar("你的背包栏位不足，请预留5个空位");
                     return;
                  }
               }
               if(levInfo.isPK())
               {
                  facade.sendNotification("cmdCreatePKBattle",levInfo.id);
               }
               else if(levInfo.isPetPk() == false)
               {
                  if(levInfo.challengeAgainByTicket == 1)
                  {
                     canNotIn = levInfo.getCanEnter_dailyCount(false);
                     if(levInfo.isMiJingHard)
                     {
                        canNotIn = levInfo.getCanEnter_mijingHard(false);
                     }
                     if(!canNotIn)
                     {
                        facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
                        facade.sendNotification("AGAIN_FIGHT",{
                           "noInput":false,
                           "copyId":levInfo.id,
                           "YB":levInfo.ticket,
                           "cb":function():void
                           {
                           },
                           "fail":function():void
                           {
                              facade.removeMediator(NAME);
                              facade.sendNotification("cmdGoToTown");
                           }
                        });
                        facade.removeCommand("AGAIN_FIGHT");
                        return;
                     }
                     facade.removeMediator(NAME);
                  }
                  facade.sendNotification("cmdCreateBattle",levInfo.id);
               }
               break;
            case "btn_wybq":
               facade.sendNotification("CMD_CREATE_GAMEHELP",1);
               break;
            case "btn_fh":
               facade.sendNotification("cmdCreateBattle",1004,openType);
               levInfo = BattleModelManager.getIns().levelInfo;
               if(levInfo && openType && openType != "")
               {
                  levInfo.fromLevelVo = null;
               }
               facade.removeMediator(NAME);
               facade.sendNotification("UPDATE_LIGHT_FIGHT");
               break;
            case "btn_ckgl":
               levInfo = BattleModelManager.getIns().levelInfo;
               if(UserModelManager.getIns().getCurretPlayerInfo().p2)
               {
                  url = levInfo.videoRole;
               }
               else
               {
                  charId = UserModelManager.getIns().getCurretPlayerInfo().p1.charID;
                  url = levInfo["videoRole" + charId];
               }
               if(url == "-1")
               {
                  warnBar = CreateComponent.createWarnBar("没有查找到相关攻略视频，是否前往视频攻略总站？");
                  warnBar.newAddEventListener("sure",(function():*
                  {
                     var onWarnBar:Function;
                     return onWarnBar = function():void
                     {
                        Unify.openWebByUrl("https://news.4399.com/zmxy4/video/");
                     };
                  })());
               }
               else
               {
                  Unify.openWebByUrl(url);
               }
               break;
            case "btn_return_petTrain":
               if(_viewer.isWin)
               {
                  var petTrainLevel:LevelConfigVO = BattleModelManager.getIns().levelInfo;
                  var petTrainReward:Object = BattleModelManager.getIns().petTrainReward[petTrainLevel.id];
                  btn = _viewer.getBtn("btn_return_petTrain");
                  btn.enabled = false;
                  rvo = new RequestVO("scene.playerFourthHandler.petTrainReward",{
                     "dungeonId":petTrainLevel.id,
                     "rewardData":petTrainReward
                  },backTarinReward);
                  rvo.allwayCallBack = function(param1:Object):void
                  {
                     if(btn && btn.parent)
                     {
                        btn.enabled = true;
                     }
                  };
                  facade.sendNotification("cmdRequestServer",rvo);
               }
               else
               {
                  backPetTrain();
               }
               break;
            case "btn_reward":
               if(_viewer.isWin)
               {
                  if(BattleModelManager.getIns().levelInfo.isPantao() || BattleModelManager.getIns().levelInfo.isPantao2())
                  {
                     item = [];
                     if(BattleModelManager.getIns().levelInfo.isPantao())
                     {
                        reward = BattleModelManager.getIns().levelInfo.pantaoBag;
                        143300021;
                        143400004;
                        k = int(reward[1] || 0);
                        while(k > 0)
                        {
                           k = k - 1;
                           item.push(143300021);
                        }
                        k = int(reward[2] || 0);
                        while(k > 0)
                        {
                           k = k - 1;
                           item.push(143400004);
                        }
                     }
                     rvo = new RequestVO("scene.copyHandler.getXianJinDungeonRewards",{
                        "id":BattleModelManager.getIns().levelInfo.id,
                        "pickItems":item
                     },backPanTaoReward);
                  }
                  else
                  {
                     rvo = new RequestVO("scene.copyHandler.getDungeonTreasure",{"id":BattleModelManager.getIns().levelInfo.id},backShouweiReward);
                  }
                  rvo.allwayCallBack = function(param1:*):void
                  {
                     btn.enabled = true;
                  };
                  facade.sendNotification("cmdRequestServer",rvo);
                  btn.enabled = false;
               }
         }
      }
      
      private function replaySeaWar() : void
      {
         facade.sendNotification("cmdCreateBattle",-1,"searWar");
      }
      
      private function backShouweiReward(param1:Object) : void
      {
         _viewer.getBtn("btn_reward").enabled = false;
         facade.sendNotification("CMD_GET_REWARD",param1);
         EveryWeekManager.getIns().initData(param1);
         var _loc2_:DungeonTreasureVo = Unify.vo(BattleModelManager.getIns().levelInfo.id,"DungeonTreasure.xml");
         var _loc3_:int = _loc2_.resetNum - EveryWeekManager.getIns().getDtNum(BattleModelManager.getIns().levelInfo.id);
         TextField(_viewer.getDisplay("txt_remain")).text = String(_loc3_);
      }
      
      private function backPanTaoReward(param1:Object) : void
      {
         if(BattleModelManager.getIns().levelInfo.isPantao() || BattleModelManager.getIns().levelInfo.isPantao2())
         {
            BattleModelManager.getIns().levelInfo.dailyCount++;
            trace("levo.dailyCount",BattleModelManager.getIns().levelInfo.id,BattleModelManager.getIns().levelInfo.dailyCount);
         }
         _viewer.getBtn("btn_reward").enabled = false;
         _viewer.getBtn("btn_reward").filters = [Filters.grayFilter];
         _viewer.getBtn("btn_reward").mouseEnabled = false;
         _viewer.getBtn("btn_cxtz").enabled = true;
         _viewer.getBtn("btn_cxtz").filters = null;
         _viewer.getBtn("btn_cxtz").mouseEnabled = true;
         facade.sendNotification("CMD_GET_REWARD",param1);
         EveryWeekManager.getIns().initData(param1);
      }
      
      private function backPetTrain() : void
      {
         facade.sendNotification("cmdCreateBattle",7001);
         facade.removeMediator(NAME);
      }
      
      private function backTarinReward(param1:Object) : void
      {
         facade.sendNotification("CMD_GET_REWARD",param1);
         backPetTrain();
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         ModuleManager.getIns().remove(this);
      }
      
      public function test1() : void
      {
         var lev:int;
         var levInfo:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         if(levInfo.isSeaWar())
         {
            replaySeaWar();
            return;
         }
         if(levInfo.challengeAgainByTicket == 0)
         {
            facade.removeMediator(NAME);
         }
         if(levInfo.isHide == 1)
         {
            lev = levInfo.fromId;
            levInfo = LevelModelManager.getIns().getLevelByID(lev);
            if(!levInfo)
            {
               throw new Error("找不到副本=" + lev);
            }
         }
         if(levInfo.id == 1014)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum < 5)
            {
               CreateComponent.createAutoWarnBar("你的背包栏位不足，请预留5个空位");
               return;
            }
         }
         if(levInfo.isPK())
         {
            facade.sendNotification("cmdCreatePKBattle",levInfo.id);
         }
         else if(levInfo.isPetPk() == false)
         {
            if(levInfo.challengeAgainByTicket == 1)
            {
               if(!levInfo.getCanEnter_dailyCount(false))
               {
                  facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
                  facade.sendNotification("AGAIN_FIGHT",{
                     "noInput":false,
                     "copyId":levInfo.id,
                     "YB":levInfo.ticket,
                     "cb":function():void
                     {
                     },
                     "fail":function():void
                     {
                        facade.removeMediator(NAME);
                        facade.sendNotification("cmdGoToTown");
                     }
                  });
                  facade.removeCommand("AGAIN_FIGHT");
                  return;
               }
               facade.removeMediator(NAME);
            }
            facade.sendNotification("cmdCreateBattle",levInfo.id);
         }
      }
   }
}

