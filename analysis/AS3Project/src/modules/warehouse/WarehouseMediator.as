package modules.warehouse
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.MediatorBasic;
   import modules.utils.Unify;
   import modules.warehouse.view.OpenGridMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WarehouseMediator extends MediatorBasic
   {
      
      private var _viewer:WarehouseModule;
      
      public function WarehouseMediator(param1:String = null, param2:Object = null)
      {
         NAME = "WarehouseMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as WarehouseModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_fl").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         _viewer.visible = false;
         var _loc1_:RequestVO = new RequestVO("scene.playerSecondHandler.getWareHouseInfo",{},backGetData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new OpenGridMediator("OPEN_GRID_MEDIATOR",_viewer));
      }
      
      private function backGetData(param1:Object) : void
      {
         trace(param1);
         _viewer.visible = true;
         UserModelManager.getIns().getCurretPlayerInfo().warehouseBag = new BagVO();
         UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.buildFromObject(param1.itemWareHouse);
         _viewer.initData();
      }
      
      protected function backFunction(param1:Object) : void
      {
         if(param1.type == 3)
         {
            facade.sendNotification("OPEN_OPEN_GRID",param1.data);
            return;
         }
         var _loc3_:ItemVo = param1.data as ItemVo;
         var _loc4_:int = int(param1.type);
         var _loc2_:Object = {
            "operateType":_loc4_,
            "itemId":_loc3_.id,
            "type":1
         };
         var _loc5_:RequestVO = new RequestVO("scene.playerSecondHandler.operateWareHourse",_loc2_,onBackUpdate);
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      private function onBackUpdate(param1:Object) : void
      {
         if(param1.operateType == 1)
         {
            UserModelManager.getIns().getCurretPlayerInfo().itemsBag.removeItemById(param1.addItemId,param1.count);
            UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.addItemById(param1.addItemId,param1.count);
         }
         else if(param1.operateType == 2)
         {
            UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.removeItemById(param1.addItemId,param1.count);
            UserModelManager.getIns().getCurretPlayerInfo().itemsBag.addItemById(param1.addItemId,param1.count);
         }
         _viewer.update();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_GRID" === _loc2_)
         {
            _viewer.update();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_GRID"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc3_:RequestProxy = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_fl":
               _loc3_ = new RequestProxy();
               _loc3_.sendMessage("scene.playerThirdHandler.itemWareHouseMigrateCount",callBack,{});
         }
      }
      
      protected function callBack(param1:Object) : void
      {
         var _loc2_:int = param1.totalCount - UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemCount;
         Unify.alert(0,Unify.tip(366,_loc2_));
         RecordNewManager.getIns().itemWareHouseMigrate = param1.itemWareHouseMigrate;
         UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemCount = param1.totalCount;
         _viewer.update();
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("OPEN_GRID_MEDIATOR");
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_fl").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

