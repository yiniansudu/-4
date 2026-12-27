package modules.warehouse
{
   import flash.events.Event;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.MediatorBasic;
   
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
         _viewer.backFunction = backFunction;
         _viewer.visible = false;
         var _loc1_:RequestVO = new RequestVO("scene.playerSecondHandler.getWareHouseInfo",{},backGetData);
         facade.sendNotification("cmdRequestServer",_loc1_);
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
      
      private function onSendMessage(param1:Event) : void
      {
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

