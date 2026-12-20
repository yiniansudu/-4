package viewers.container
{
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.ClickRoleHead;
   import models.managers.LevelModelManager;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.RequestVO;
   import modules.activity.model.ActivityModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ToolBarViewerMediator extends Mediator
   {
      
      public static const NAME:String = "ToolBarViewerMediator";
      
      private var _viewer:ToolBarViewer;
      
      private var currentBackpack:int = 1;
      
      private var arrow:MovieClip;
      
      private var btnContainer:Sprite;
      
      public function ToolBarViewerMediator(param1:Object = null)
      {
         super("ToolBarViewerMediator",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGoToTown",Const.OPEN_CLOSE_MODULE,Const.ADD_BUTTON_LIGHT,Const.REMOVE_BUTTON_LIGHT,"nfPlayerInfoChange","NF_UPDATE_SHOUCHONG_BTN",Const.UPDATE_RECORD_NEW,Const.UPDATE_BUTTON_LIGHT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:LevelConfigVO = null;
         var _loc2_:Boolean = false;
         var _loc3_:PlayerInfoVO = null;
         switch(param1.getName())
         {
            case Const.UPDATE_RECORD_NEW:
               Unify.doSafeLev2(_viewer.mc);
               break;
            case "nfGoToTown":
               if(UserModelManager.getIns().townID == 0)
               {
                  _viewer.hide(false);
               }
               else
               {
                  _viewer.hide(true);
               }
               _viewer.initPlayerHead();
               if(UserModelManager.getIns().townID != 2)
               {
                  _loc4_ = LevelModelManager.getIns().getLevelByID(17);
                  if(_loc4_)
                  {
                     _loc2_ = _loc4_.getCanEnter(false);
                     if(!(_loc4_.passNum == 0 && _loc2_ == false))
                     {
                        if(_loc4_.passNum == 0 && _loc2_)
                        {
                        }
                     }
                  }
               }
               break;
            case Const.OPEN_CLOSE_MODULE:
               _viewer.showHide(param1.getBody().boo);
               break;
            case Const.ADD_BUTTON_LIGHT:
               _viewer.setBtnLight({
                  "state":"add",
                  "type":param1.getBody()
               });
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo();
               break;
            case Const.REMOVE_BUTTON_LIGHT:
               if(param1.getBody() == null)
               {
                  _viewer.setBtnLight({"state":"removeAll"});
                  break;
               }
               _viewer.setBtnLight({
                  "state":"remove",
                  "type":param1.getBody()
               });
               break;
            case "nfPlayerInfoChange":
               _viewer.updateHead();
               break;
            case Const.UPDATE_BUTTON_LIGHT:
               _viewer.updateToolLight(String(param1.getBody()));
         }
      }
      
      private function addArrow() : void
      {
         var _loc1_:Class = null;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos[0].taskId == 1)
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().taskListVo.taskInfoVos[0].taskState == 1)
                  {
                     _loc1_ = AssetManager.getIns().getClass("town1","newGuideArrow");
                     if(arrow == null)
                     {
                        arrow = new _loc1_();
                        _viewer.addChild(arrow);
                        arrow.x = _viewer.getButton("btn_rw").x + 35;
                        arrow.y = _viewer.getButton("btn_rw").y;
                     }
                  }
               }
            }
         }
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as ToolBarViewer;
         TownSaveButtonSkin.applyTo(_viewer.mc);
         btnContainer = new Sprite();
         _viewer.addChild(btnContainer);
         _viewer.getButton("btn_fh").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_sc").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_jn").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_hd").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_ldl").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_fb").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_zq").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_rw").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_bb").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_cj").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_cw").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_cb").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_fk").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_bs").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_hy").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_lt").addEventListener("click",onBtnBackClick);
         _viewer.getButton("btn_zxjz").addEventListener("click",onBtnBackClick);
         _viewer.p1mc.newAddEventListener("event-up",openBackpack);
         _viewer.p2mc.newAddEventListener("event-up",openBackpack);
      }
      
      private function addBtnLight() : void
      {
         if(ActivityModelManager.getIns().checkHasNewActivity())
         {
            _viewer.setBtnLight({
               "state":"add",
               "type":"activity"
            });
         }
         if(ActivityModelManager.getIns().checkHasNewGroup())
         {
            _viewer.setBtnLight({
               "state":"add",
               "type":"group"
            });
         }
      }
      
      private function openBackpack(param1:MoonEvent) : void
      {
         _viewer.showHide(false);
         var _loc3_:McButton = param1.currentTarget as McButton;
         var _loc2_:int = _loc3_.name == "p1" ? 1 : 2;
         UserModelManager.getIns().getCurretPlayerInfo().pNum = _loc2_;
         ClickRoleHead.pNum = _loc2_;
         facade.sendNotification("CMD_CREATE_BACKPACK");
      }
      
      protected function onBtnBackClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = null;
         var _loc5_:LevelConfigVO = null;
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc4_:String;
         switch(_loc4_ = _loc3_.name)
         {
            case "btn_fh":
               if(Unify.hasCdTime("ToolBarViewerMediator",5))
               {
                  return;
               }
               NewGuidManager.getIns().clear();
               facade.sendNotification("CMD_CLEAR_DATA");
               facade.sendNotification("nfGoToTown");
               facade.sendNotification("CMD_REFRESH_RECORD_TIME");
               facade.sendNotification("nfShowGameMenu");
               _loc2_ = new RequestVO("connector.entryHandler.recordLeave",null);
               facade.sendNotification("cmdRequestServer",_loc2_);
               break;
            case "btn_jn":
               _viewer.showHide(false);
               facade.sendNotification("CMD_CREATE_SKILL");
               NewGuidManager.getIns().next();
               break;
            case "btn_zq":
               _viewer.showHide(false);
               facade.sendNotification("CMD_CREATE_HORSE");
               break;
            case "btn_ldl":
               _viewer.showHide(false);
               facade.sendNotification("CMD_CREATE_REFINE");
               break;
            case "btn_fb":
               _viewer.showHide(false);
               facade.sendNotification("CMD_CREATE_MAGICWEAPON");
               break;
            case "btn_hd":
               if(Unify.isOpen)
               {
                  facade.sendNotification("CMD_CREATE_ACTIVITY");
                  _viewer.setBtnLight({
                     "state":"remove",
                     "type":"activity"
                  });
                  ActivityModelManager.getIns().writeActivityIds();
               }
               break;
            case "btn_rw":
               facade.sendNotification("CMD_CREATE_TASK");
               if(arrow)
               {
                  _viewer.removeChild(arrow);
                  arrow = null;
               }
               NewGuidManager.getIns().next();
               break;
            case "btn_sc":
               facade.sendNotification("CMD_CREATE_MALL");
               break;
            case "btn_bb":
               _viewer.showHide(false);
               facade.sendNotification("CMD_CREATE_BACKPACK");
               break;
            case "btn_cw":
               _viewer.showHide(false);
               facade.sendNotification("CMD_CREATE_PET");
               break;
            case "btn_fk":
               facade.sendNotification("CMD_CREATE_GROUPFORUM");
               _viewer.setBtnLight({
                  "state":"remove",
                  "type":"group"
               });
               ActivityModelManager.getIns().writeGroupIds();
               break;
            case "btn_cj":
               facade.sendNotification("CMD_CREATE_ACHIEVE");
               break;
            case "btn_cb":
               facade.sendNotification("CMD_CREATE_WING");
               break;
            case "btn_bs":
               facade.sendNotification("CMD_TEACHER_STUDENT");
               break;
            case "btn_hy":
               facade.sendNotification("CMD_CREATE_EVERYDAY_ACTIVE");
               break;
            case "btn_lt":
               facade.sendNotification("CMD_CREATE_BODYSTRONG");
               break;
            case "btn_zxjz":
               _loc5_ = LevelModelManager.getIns().getLevelByID(46);
               if(_loc5_.passNum > 0)
               {
                  facade.sendNotification("CMD_CREATE_SWORD");
                  break;
               }
               CreateComponent.createAutoWarnBar("需要通关" + _loc5_.name + "后开启");
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

