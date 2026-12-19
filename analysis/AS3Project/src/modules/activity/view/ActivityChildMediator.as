package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.BuffSceneManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ActivityChildMediator extends Mediator
   {
      
      protected var _viewer:ActivityChildView;
      
      protected var container:Sprite;
      
      public function ActivityChildMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         initViewer();
      }
      
      protected function initViewer() : void
      {
         _viewer = new ActivityChildView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("ACCEPT_REWARD",onSendMessage);
         _viewer.newAddEventListener("CLOSE_ACTIVITY_CHILD",onSendMessage);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         closeMyself();
      }
      
      protected function closeMyself() : void
      {
         _viewer.removeFromParent();
         facade.sendNotification("SHOW_MAIN_PANEL");
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:RequestVO = null;
         if(param1.type == "ACCEPT_REWARD")
         {
            if(param1.data.type == 0)
            {
               _loc2_ = "scene.playerHandler.rewardGiftByCdKey";
            }
            else if(param1.data.type == 2)
            {
               _loc2_ = "scene.playerHandler.rewardGiftByFree";
            }
            else if(param1.data.type == 6)
            {
               _loc2_ = "scene.playerHandler.rewardGiftByFree";
            }
            else if(param1.data.type == 10)
            {
               _loc2_ = "scene.playerHandler.rewardGiftByCdKey";
            }
            _loc3_ = new RequestVO(_loc2_,param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
         else if(param1.type == "CLOSE_ACTIVITY_CHILD")
         {
            closeMyself();
         }
      }
      
      protected function backFunction(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:UpdateVo = null;
         if(param1.hasOwnProperty("buffs"))
         {
            CreateComponent.createAutoWarnBar("领取成功");
            BuffSceneManager.getIns().data = param1;
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
         else
         {
            _loc2_ = int(param1.propId);
            _loc3_ = new UpdateVo();
            _loc3_.itemVo = new ItemVo();
            _loc3_.itemVo.id = _loc2_;
            _loc3_.itemVo.count = 1;
            _loc3_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
            CreateComponent.createAutoWarnBar("礼包领取成功，请查看背包中得到的宝箱!",3,13);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVITY_CHILD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ACTIVITY_CHILD" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("ACCEPT_REWARD",onSendMessage);
         _viewer.newRemoveEventListener("CLOSE_ACTIVITY_CHILD",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

