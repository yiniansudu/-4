package modules.createRole
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.constants.Const;
   import models.managers.ModuleManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateRoleMediator extends MediatorBasic
   {
      
      private var _viewer:CreateRoleModule;
      
      private var data:Object;
      
      public function CreateRoleMediator(param1:String = null, param2:Object = null)
      {
         NAME = "CreateRoleMediator";
         super(NAME,param2);
         param2.backFunction = createTest;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "cmdCloseServer":
               removeMySelf();
               break;
            case "NF_CREATE_BATTLE_SUCCESS":
               facade.removeMediator(NAME);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["cmdCloseServer","NF_CREATE_BATTLE_SUCCESS"];
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as CreateRoleModule;
         _viewer.getBtn("backBtn").addEventListener("click",onSendMessage);
         _viewer.getBtn("resetBtn").addEventListener("click",onSendMessage);
         _viewer.getBtn("startBtn").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_ == _viewer.getBtn("backBtn"))
         {
            facade.removeMediator(NAME);
         }
         else if(_loc2_ == _viewer.getBtn("resetBtn"))
         {
            _viewer.reset();
         }
         else if(_loc2_ == _viewer.getBtn("startBtn"))
         {
            if(_viewer.isSelectComplete)
            {
               data = {"rid":_viewer.getSaveNum()};
               data.isNewPlayer = true;
               if(_viewer.data.length == 1)
               {
                  data.roleId1 = _viewer.data[0];
               }
               else
               {
                  data.roleId1 = _viewer.data[0];
                  data.roleId2 = _viewer.data[1];
               }
               CreateRoleModule.roleId = _viewer.data[0];
               _loc3_ = new RequestVO("connector.roleHandler.createRecord",data,createIsSucceed);
               facade.sendNotification("cmdRequestServer",_loc3_);
            }
            else
            {
               CreateComponent.createAutoWarnBar("",3,8);
            }
         }
      }
      
      private function createTest(param1:int) : void
      {
         data = {"rid":_viewer.getSaveNum()};
         data.isNewPlayer = true;
         data.roleId1 = param1;
         if(_viewer.data.length == 1)
         {
            data.roleId2 = _viewer.data[0];
         }
         CreateRoleModule.roleId = data.roleId1;
         var _loc2_:RequestVO = new RequestVO("connector.roleHandler.createRecord",data,createIsSucceed);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function createIsSucceed(param1:Object) : void
      {
         UserModelManager.getIns().getRecord()[UserModelManager.getIns().rootRecordIndex]._id = param1.record._id;
         RecordNewManager.getIns().setRid(param1.record._id);
         Unify.sendNotification(Const.CMD_GAME_SOUND_CHANGE,GameData.systemData.readSo().gameSound);
         _viewer.createCartoon();
         _viewer.cartoonmc.addEventListener("click",onNextCartoon);
      }
      
      protected function onNextCartoon(param1:MouseEvent) : void
      {
         if(_viewer.cartoonmc)
         {
            if(_viewer.cartoonmc.currentFrame == _viewer.cartoonmc.totalFrames)
            {
               RecordNewManager.getIns().setClientStoreNull();
               facade.sendNotification("CMD_CREATE_NEW_PLAY_COMPLETE",data);
               _viewer.cartoonmc.removeEventListener("click",onNextCartoon);
            }
            else
            {
               _viewer.cartoonmc.nextFrame();
            }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("backBtn").removeEventListener("click",onSendMessage);
         _viewer.getBtn("resetBtn").removeEventListener("click",onSendMessage);
         _viewer.getBtn("startBtn").removeEventListener("click",onSendMessage);
         if(_viewer.cartoonmc)
         {
            _viewer.cartoonmc.removeEventListener("click",onNextCartoon);
         }
         _viewer.destroy();
         ModuleManager.getIns().remove(this);
      }
   }
}

