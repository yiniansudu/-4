package viewers.container
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.constants.Const;
   import models.managers.ClickRoleHead;
   import models.managers.DateModelManager;
   import models.managers.NewGuidManager;
   import models.managers.PlatformManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.RecordVO;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.systemset.model.SystemData;
   import modules.systemset.model.SystemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import platforms.PlatformModelManager;
   
   public class GameMenuViewerMediator extends Mediator
   {
      
      public static const NAME:String = "GameMenuViewerMediator";
      
      private var _viewer:GameMenuViewer;
      
      private var savePanel:MovieClip;
      
      private var saveNum:int;
      
      private var recordVo:RecordVO;
      
      public function GameMenuViewerMediator(param1:Object = null)
      {
         super("GameMenuViewerMediator",param1);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:int = 0;
         super.onRegister();
         _viewer = viewComponent as GameMenuViewer;
         _viewer.getButton1("btn_forum").addEventListener("click",onClick);
         _viewer.getButton1("btn_help").addEventListener("click",onClick);
         _viewer.getButton1("btn_start").addEventListener("click",onClick);
         _viewer.getButton1("btn_about").addEventListener("click",onClick);
         _viewer.getButton1("btn_quit").addEventListener("click",onClick);
         _viewer.getButton1("btn_year12").addEventListener("click",onClick);
         _viewer.getButton2("btn_singleton").addEventListener("click",onClick);
         _viewer.getButton2("btn_double").addEventListener("click",onClick);
         _viewer.getButton2("btn_cancel").addEventListener("click",onClick);
         _viewer.getYear12()["btn_close_year12"].addEventListener("click",onClick);
         savePanel = _viewer.getSavePanel();
         savePanel["close_save_btn"].addEventListener("click",onClick);
         savePanel["btn_set_secondpassword"].addEventListener("click",onClick);
         savePanel["btn_notice"].addEventListener("click",onClick);
         _loc1_ = 1;
         while(_loc1_ <= _viewer.total)
         {
            savePanel["save_" + _loc1_]["clear_save_btn"].addEventListener("click",onClick);
            savePanel["save_" + _loc1_]["start_save_btn"].addEventListener("click",onClick);
            savePanel["save_" + _loc1_]["mc_num"].addEventListener("mouseOver",onMouseOver);
            _loc1_++;
         }
         _viewer.getActivatePanel()["btn_sure_activate"].addEventListener("click",onClick);
         _viewer.getActivatePanel()["btn_close_activate"].addEventListener("click",onClick);
         _viewer.getActivatePanel()["btn_hqjhm"].addEventListener("click",onClick);
         if(GameData.isDebug)
         {
            SimpleTextLog.getIns().log("GameData.isLogin1=" + GameData.isLogin);
            if(PlatformModelManager.IsInstance)
            {
            }
            SimpleTextLog.getIns().log("GameData.isLogin2=" + GameData.isLogin);
            if(GameData.isLogin == false)
            {
               CreateComponent.createAutoWarnBar("正在登陆",5,28,true);
               PlatformManager.getIns().login();
            }
            if(GameData.isActivate == 0)
            {
               _viewer.openActivatePanel();
            }
            else if(GameData.isLogin && GameData.isActivate == 1)
            {
               _viewer.setSavePanel();
               _viewer.openSavePanel();
            }
         }
         this.checkOnlyShowRecord();
      }
      
      protected function checkOnlyShowRecord() : void
      {
         if(GameData.onlyShowRecord)
         {
            start();
            _viewer.getModule1().visible = false;
         }
      }
      
      protected function start() : void
      {
         SimpleTextLog.getIns().log("GameData.isLogin1=" + GameData.isLogin);
         if(PlatformModelManager.IsInstance)
         {
         }
         SimpleTextLog.getIns().log("GameData.isLogin2=" + GameData.isLogin);
         if(GameData.isLogin == false)
         {
            CreateComponent.createAutoWarnBar("正在登陆",5,28,true);
            PlatformManager.getIns().login();
         }
         if(GameData.isActivate == 0)
         {
            _viewer.openActivatePanel();
         }
         else if(GameData.isLogin && GameData.isActivate == 1)
         {
            _viewer.setSavePanel();
            _viewer.openSavePanel();
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "nfGetPlayerInfoComplete":
               CreateComponent.closeAutoWarnBar();
               _viewer.setSavePanel();
               _viewer.openSavePanel();
               break;
            case Const.OPNE_ACTIVATE_ACCOUNT_VIEW:
               CreateComponent.closeAutoWarnBar();
               _viewer.openActivatePanel();
               break;
            case "cmdCloseServer":
               _viewer.closeSavePanel();
               _viewer.showButton(1);
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               _loc2_ = param1.getBody();
               if(_loc2_ && typeof _loc2_ === "object" && _loc2_.cbType == "clear_save_btn")
               {
                  createRemoveWarnBar();
               }
               break;
            case "INFO_INIT_COMPLETE":
               if(recordVo.active != 0)
               {
                  openActivity();
               }
               break;
            case "nfShowGameMenu":
               ClickRoleHead.playerInfo = null;
               this.checkOnlyShowRecord();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGetPlayerInfoComplete",Const.OPNE_ACTIVATE_ACCOUNT_VIEW,"cmdCloseServer","NF_SECOND_PASSWORD_COMPLETE","INFO_INIT_COMPLETE","nfShowGameMenu"];
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById([75,74][_loc3_.totalFrames - _loc3_.currentFrame]);
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),_loc3_);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:RequestVO = null;
         var _loc2_:String = null;
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc3_.name)
         {
            case "btn_start":
               ClickRoleHead.playerInfo = null;
               if(Unify.hasCdTime("GameMenuViewerMediator",5))
               {
                  return;
               }
               this.start();
               break;
            case "btn_sure_activate":
               if(_viewer.cdkey.length < 15)
               {
                  CreateComponent.createAutoWarnBar("",3,22);
                  return;
               }
               _loc4_ = {
                  "activateCode":_viewer.cdkey,
                  "token":GameData.token
               };
               _loc5_ = new RequestVO("connector.activateHandler.activateUser",_loc4_,backFunction);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case "btn_close_activate":
               _viewer.closeActivatePanel();
               break;
            case "btn_hqjhm":
               Unify.openWebByUrl("https://my.4399.com/forums-thread-tagid-82186-id-45528307.html");
               break;
            case "btn_forum":
               Unify.openWebByUrl("https://my.4399.com/forums-mtag-tagid-82186.html");
               break;
            case "btn_help":
               facade.sendNotification("CMD_CREATE_GAMEHELP");
               break;
            case "btn_about":
               CreateComponent.createAutoWarnBar("造梦工作室");
               break;
            case "btn_quit":
               PlatformManager.getIns().logout();
               break;
            case "btn_cancel":
               _viewer.showButton(1);
               GameData.playerIsInGameMenu = true;
               break;
            case "btn_singleton":
               facade.sendNotification("CMD_CREATE_NEW_PLAY",{
                  "type":1,
                  "saveNum":saveNum
               });
               _viewer.showButton(1);
               break;
            case "btn_double":
               facade.sendNotification("CMD_CREATE_NEW_PLAY",{
                  "type":2,
                  "saveNum":saveNum
               });
               _viewer.showButton(1);
               break;
            case "close_save_btn":
               _viewer.closeSavePanel();
               if(GameData.onlyShowRecord)
               {
                  GameData.stage.dispatchEvent(new Event("clear"));
               }
               break;
            case "clear_save_btn":
               saveNum = int(_loc3_.parent.name.split("_")[1]) - 1;
               trace("isPassword=" + UserModelManager.getIns().getRootPlayInfo().isPassword);
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD",{"cbType":"clear_save_btn"},"input");
                  break;
               }
               createRemoveWarnBar();
               break;
            case "start_save_btn":
               saveNum = int(_loc3_.parent.name.split("_")[1]) - 1;
               UserModelManager.getIns().rootRecordIndex = saveNum;
               recordVo = UserModelManager.getIns().getRecord()[saveNum];
               RecordNewManager.getIns().setRid(recordVo._id);
               if(recordVo.active == 3)
               {
                  if(recordVo.status.endTime == -1)
                  {
                     CreateComponent.createAutoWarnBar("由于您多次使用第三方软件，该存档将被封印在五指山下五百年");
                  }
                  else
                  {
                     _loc2_ = DateModelManager.getIns().getFullDateTimeHz(recordVo.status.endTime);
                     CreateComponent.createAutoWarnBar("由于您涉及使用第三方软件，该存档将被封停至：" + _loc2_);
                  }
                  return;
               }
               if(recordVo.active == 0)
               {
                  _viewer.showButton(2);
                  _viewer.closeSavePanel();
               }
               else
               {
                  CreateComponent.createAutoWarnBar("正在读取存档",-1,29,true);
                  facade.sendNotification("cmdEnterRecord",recordVo);
                  _viewer.closeSavePanel();
               }
               GameData.systemData = new SystemData(UserModelManager.getIns().getRootPlayInfo()._id + "zmxy4data_" + "0.2" + saveNum);
               GameData.playerIsInGameMenu = false;
               break;
            case "btn_set_secondpassword":
               facade.sendNotification("CMD_SECOND_PASSWORD",null,"set");
               break;
            case "btn_notice":
               facade.sendNotification("CMD_CREATE_NOTICE");
               break;
            case "btn_year12":
               _viewer.getYear12().visible = true;
               break;
            case "btn_close_year12":
               _viewer.getYear12().visible = false;
         }
      }
      
      private function openActivity() : void
      {
         var _loc3_:Boolean = false;
         var _loc1_:SystemVo = GameData.systemData.readSo();
         var _loc2_:int = DateModelManager.getIns().getServeDate().day;
         if(_loc1_.saveData["openActivity"] == null)
         {
            _loc1_.saveData["openActivity"] = _loc2_;
            GameData.systemData.writeSo(_loc1_);
            _loc3_ = true;
         }
         else if(_loc1_.saveData["openActivity"] != _loc2_)
         {
            _loc1_.saveData["openActivity"] = _loc2_;
            GameData.systemData.writeSo(_loc1_);
            _loc3_ = true;
         }
         if(NewGuidManager.getIns().getContinue() || NewGuidManager.getIns().getContinue2())
         {
            _loc3_ = false;
         }
         if(NewGuidManager.getIns().isDoing)
         {
            _loc3_ = false;
         }
         if(_loc3_ == true)
         {
         }
      }
      
      private function createRemoveWarnBar() : void
      {
         var _loc1_:WarnBar = CreateComponent.createWarnBar("如果你确定要删除");
         _loc1_.label = TipsManager.white("如果你确定要删除此档，请在输入框") + "<br>" + TipsManager.white("内输入") + TipsManager.red("“确认删除”") + TipsManager.white("四个字");
         _loc1_.newAddEventListener("sure",onWarnHandler);
         _loc1_.setSize(470,260);
         _loc1_.setInput(390,280,150);
         _loc1_.sureContent = "确认删除";
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:RequestVO = null;
         GameData.isActivate = param1.isActivate;
         if(param1.isActivate == 1)
         {
            _loc2_ = {
               "activateCode":_viewer.cdkey,
               "token":GameData.token
            };
            _loc3_ = new RequestVO("connector.entryHandler.auth",_loc2_,handReceiveOnRequest);
            facade.sendNotification("cmdRequestServer",_loc3_);
            _viewer.closeActivatePanel();
         }
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         facade.sendNotification("cmdLoginInServer",param1.user);
      }
      
      private function onWarnHandler(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWarnHandler);
         _loc2_ = null;
         trace("clear number " + saveNum);
         var _loc3_:RequestVO = new RequestVO("connector.roleHandler.deleteRecord",{"rid":saveNum},deleteIsSucceed);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function deleteIsSucceed(param1:Object) : void
      {
         if(param1.code == 200)
         {
            UserModelManager.getIns().removeRecordByIndex(saveNum);
            _viewer.setSavePanel();
            GameData.systemData = new SystemData(UserModelManager.getIns().getRootPlayInfo()._id + "zmxy4data_" + "0.2" + saveNum);
            GameData.systemData.delSo();
         }
      }
      
      protected function onContinueGameClick(param1:MouseEvent) : void
      {
         facade.sendNotification("nfGoToTown");
      }
      
      override public function onRemove() : void
      {
         var _loc1_:int = 0;
         _viewer.getButton1("btn_forum").removeEventListener("click",onClick);
         _viewer.getButton1("btn_help").removeEventListener("click",onClick);
         _viewer.getButton1("btn_start").removeEventListener("click",onClick);
         _viewer.getButton1("btn_about").removeEventListener("click",onClick);
         _viewer.getButton1("btn_quit").removeEventListener("click",onClick);
         _viewer.getButton2("btn_singleton").removeEventListener("click",onClick);
         _viewer.getButton2("btn_double").removeEventListener("click",onClick);
         _viewer.getButton2("btn_cancel").removeEventListener("click",onClick);
         savePanel["close_save_btn"].removeEventListener("click",onClick);
         savePanel["btn_set_secondpassword"].removeEventListener("click",onClick);
         _loc1_ = 1;
         while(_loc1_ <= _viewer.total)
         {
            savePanel["save_" + _loc1_]["clear_save_btn"].removeEventListener("click",onClick);
            savePanel["save_" + _loc1_]["start_save_btn"].removeEventListener("click",onClick);
            savePanel["save_" + _loc1_]["mc_num"].removeEventListener("mouseOver",onMouseOver);
            _loc1_++;
         }
         if(_viewer.getActivatePanel())
         {
            _viewer.getActivatePanel()["btn_sure_activate"].removeEventListener("click",onClick);
            _viewer.getActivatePanel()["btn_close_activate"].removeEventListener("click",onClick);
            _viewer.getActivatePanel()["btn_hqjhm"].removeEventListener("click",onClick);
         }
         savePanel = null;
         _viewer.destroy();
         AssetManager.getIns().getAssetByName("ui").destory();
      }
   }
}

