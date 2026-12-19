package modules.collect.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CollectPowerMediator extends Mediator
   {
      
      protected var _viewer:CollectPowerView;
      
      protected var container:Sprite;
      
      public function CollectPowerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         init();
      }
      
      protected function init() : void
      {
         _viewer = new CollectPowerView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY_POWER",onSendMessage);
         _viewer.newAddEventListener("goshop",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(param1.type == "BUY_POWER")
         {
            _loc2_ = new RequestVO("scene.playerSecondHandler.addCollectPower",{"itemId":param1.data},onBackPower);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_CREATE_MALL");
            _viewer.removeFromParent();
         }
      }
      
      protected function onBackPower(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("使用成功");
         UserModelManager.getIns().getCurretPlayerInfo().collectPower = param1.collectPower;
         facade.sendNotification("UPDATE_POWER");
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.itemId,1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.updateProp();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COLLECT_POWER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_COLLECT_POWER" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.initItemVos();
            _viewer.updateProp();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("BUY_POWER",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

