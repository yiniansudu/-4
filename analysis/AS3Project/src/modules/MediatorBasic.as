package modules
{
   import flash.events.MouseEvent;
   import models.GameData;
   import models.constants.Const;
   import models.managers.ModuleManager;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MediatorBasic extends Mediator implements IModule
   {
      
      protected var NAME:String = "";
      
      protected var nameList:Array;
      
      protected var _data:Object;
      
      protected var canStartGame:Boolean = true;
      
      public function MediatorBasic(param1:String = null, param2:Object = null)
      {
         createNameList();
         super(param1,param2);
         NAME = param1;
         viewer.backRoleChangeFun = backRoleChangeFun;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         initStartupCommand();
         pauseGame();
      }
      
      protected function createNameList() : void
      {
         nameList = ["NF_START_BATTLE",Const.CLOSE_MODULE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if(Const.CLOSE_MODULE === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      protected function initStartupCommand() : void
      {
      }
      
      protected function backRoleChangeFun(param1:int) : void
      {
         facade.sendNotification("CHANGE_ROLE_HEAD",param1);
      }
      
      protected function get viewer() : ModuleBasic
      {
         return viewComponent as ModuleBasic;
      }
      
      public function get moduleName() : String
      {
         return NAME;
      }
      
      public function removeMySelf() : void
      {
         MenuManager.getIns().removeMenu();
         TipsManager.getIns().removeTips();
         facade.removeMediator(NAME);
      }
      
      protected function pauseGame() : void
      {
         if(GameData.playerIsInTown == false)
         {
            facade.sendNotification("cmdPauseResumeGame",1,NAME);
         }
      }
      
      protected function startGame() : void
      {
         if(GameData.playerIsInTown == false)
         {
            facade.sendNotification("cmdPauseResumeGame",0);
         }
         else
         {
            facade.sendNotification(Const.OPEN_CLOSE_MODULE,{"boo":true});
         }
      }
      
      protected function addSimpleteButtonEvent() : void
      {
         var _loc1_:int = 0;
         this.removeSimpleteButtonEvent();
         _loc1_ = 0;
         while(_loc1_ < viewer.simpleteButtons.length)
         {
            viewer.simpleteButtons[_loc1_].addEventListener("click",onBtnClick);
            _loc1_++;
         }
      }
      
      protected function removeSimpleteButtonEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < viewer.simpleteButtons.length)
         {
            viewer.simpleteButtons[_loc1_].removeEventListener("click",onBtnClick);
            _loc1_++;
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         this.buttonHandler(param1.currentTarget.name);
      }
      
      protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            this.removeMySelf();
         }
      }
      
      public function setInitData(param1:Object) : void
      {
         _data = param1;
         viewer.setInitData(param1);
      }
      
      override public function onRemove() : void
      {
         _data = null;
         ModuleManager.getIns().remove(this);
         var _loc2_:Object = ModuleManager.getIns().module;
         var _loc1_:int = 0;
         for(var _loc3_:String in _loc2_)
         {
            _loc1_++;
            Unify.log("key：" + _loc3_);
         }
         if(_loc1_ == 0)
         {
            startGame();
         }
         super.onRemove();
      }
   }
}

