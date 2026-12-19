package modules.warehouse.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.UpdateVo;
   import modules.warehouse.utils.WarehouseConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class OpenGridMediator extends Mediator
   {
      
      private var _viewer:OpenGridView;
      
      private var container:Sprite;
      
      public function OpenGridMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new OpenGridView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_ks").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:RequestProxy = new RequestProxy();
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc4_:String = _loc2_.name;
         if("btn_ks" === _loc4_)
         {
            if(WarehouseConst.rewardStatus == 1)
            {
               _viewer.alert(365);
            }
            else if(_viewer.cvo && _viewer.cvo.hasItem)
            {
               _loc3_.sendMessage("scene.playerThirdHandler.openWareHouseCount",onBackFun,_viewer.param);
            }
            else
            {
               _loc3_.alert(0,"道具不足");
            }
         }
      }
      
      private function onBackFun(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.removeItems[0].id,param1.removeItems[0].count,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         if(param1.type == 1)
         {
            UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemCount = param1.totalCount;
         }
         _viewer.playEffect(param1.type);
         _viewer.initOpenPack();
         _viewer.update();
         facade.sendNotification("UPDATE_GRID");
      }
      
      private function onClick(param1:MouseEvent) : void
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
         return ["OPEN_OPEN_GRID"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_OPEN_GRID" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_ks").removeEventListener("click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

