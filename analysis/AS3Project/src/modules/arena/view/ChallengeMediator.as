package modules.arena.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.arena.model.ArenaModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ChallengeMediator extends Mediator
   {
      
      private var _viewer:ChallengeView;
      
      private var container:Sprite;
      
      private var pkRecordId:String = "";
      
      private var _dataBack:Boolean = true;
      
      public function ChallengeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new ChallengeView();
         _viewer.getBtn("btn_zh").addEventListener("click",onClick);
         _viewer.newAddEventListener("REQUEST_FIGHT",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         facade.sendNotification("OPEN_FIGHT_FIND");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         _viewer.addCover(99999999);
         if(UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum == 0)
         {
            CreateComponent.createAutoWarnBar("次数已经用尽");
            return;
         }
         if(_dataBack == false)
         {
            return;
         }
         if(param1.data.isRobot)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
            facade.sendNotification("cmdCreatePKBattle",{"pkSelf":true});
            return;
         }
         _dataBack = false;
         pkRecordId = param1.data.pkRecordId;
         var _loc2_:RequestVO = new RequestVO(ArenaModelManager.ARENA_BEGIN_FIGHT,param1.data,backFightFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backFightFunction(param1:Object) : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum > 0)
         {
            UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeNum--;
         }
         param1.pkRecordId = pkRecordId;
         facade.sendNotification("cmdCreatePKBattle",param1);
         facade.sendNotification(Const.CLOSE_MODULE);
         _dataBack = true;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CHALLENGE","CLOSE_VIEW","UPDATE_ARENA_NUM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CHALLENGE":
               requestData();
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
               break;
            case "UPDATE_ARENA_NUM":
               _viewer.updateNum();
         }
      }
      
      private function requestData() : void
      {
         var _loc1_:String = UserModelManager.getIns().getCurretPlayerInfo()._id;
         var _loc2_:RequestVO = new RequestVO(ArenaModelManager.ARENA_RIVAL_INFO,{"recordId":_loc1_},backAllData);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backAllData(param1:Object) : void
      {
         trace(param1);
         if(_viewer)
         {
            _viewer.showView(param1);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_zh").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

