package modules.petPk.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetPkChallengeMediator extends Mediator
   {
      
      private var _viewer:PetPkChallengeView;
      
      private var container:Sprite;
      
      private var pkRecordId:String = "";
      
      private var _dataBack:Boolean = true;
      
      public function PetPkChallengeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetPkChallengeView();
         _viewer.getBtn("btn_zh").addEventListener("click",onClick);
         _viewer.getBtn("btn_zh").visible = false;
         _viewer.newAddEventListener("REQUEST_FIGHT",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         CreateComponent.createAutoWarnBar("暂未开启");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc7_:int = 0;
         _viewer.addCover(99999999);
         if(UserModelManager.getIns().getCurretPlayerInfo().petArenaChallengeNum == 0)
         {
            CreateComponent.createAutoWarnBar("次数已经用尽");
            return;
         }
         pkRecordId = param1.data.pkRecordId;
         var _loc3_:Object = param1.data;
         var _loc6_:int = int(PetPkModelManager.getIns().userArenaInfo.isApply);
         var _loc2_:Array = PetPkModelManager.getIns().entityIds;
         if(_loc2_.length < 3)
         {
            facade.sendNotification("OPEN_LAYOUT");
            return;
         }
         var _loc4_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc4_.push({"eId":_loc2_[_loc7_]});
            _loc7_++;
         }
         _loc3_.eIdArray = _loc4_;
         if(_dataBack == false)
         {
            return;
         }
         _dataBack = false;
         var _loc5_:RequestVO = new RequestVO(PetPkModelManager.ARENA_BEGIN_FIGHT,_loc3_,backFightFunction);
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      private function backFightFunction(param1:Object) : void
      {
         _dataBack = true;
         if(_viewer)
         {
            _viewer.removeCover();
         }
         if(param1.hasOwnProperty("type"))
         {
            if(param1.type == 1)
            {
               CreateComponent.createAutoWarnBar("找不到己方参战的宠物");
            }
            else if(param1.type == 2)
            {
               CreateComponent.createAutoWarnBar("找不到对方参战的宠物");
            }
            return;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().petArenaChallengeNum > 0)
         {
            UserModelManager.getIns().getCurretPlayerInfo().petArenaChallengeNum--;
         }
         param1.pkRecordId = pkRecordId;
         facade.sendNotification("CMD_CREATE_PET_PK_BATTLE",param1);
         facade.sendNotification(Const.CLOSE_MODULE);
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
         var _loc2_:RequestVO = new RequestVO(PetPkModelManager.ARENA_RIVAL_INFO,{"recordId":_loc1_},backAllData);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backAllData(param1:Object) : void
      {
         trace(param1);
         _viewer.showView(param1);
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

