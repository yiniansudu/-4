package modules.batch.model
{
   import models.proxys.RequestProxy;
   
   public class BatchProxy extends RequestProxy
   {
      
      public static const NAME:String = "BatchProxy";
      
      private var removeIds:Array;
      
      public function BatchProxy(param1:String = null, param2:Object = null)
      {
         super("BatchProxy",param2);
      }
      
      public function doUse(param1:Object) : void
      {
         sendMessage("scene.playerHandler.useItem1",doUseBack,param1);
      }
      
      protected function doUseBack(param1:Object) : void
      {
         param1.removeItems = [{
            "id":param1.itemId,
            "num":1
         }];
         param1.addItems = param1.items;
         this.updateSaveData(param1);
         facade.sendNotification("BATCH_SHOW",param1);
      }
      
      public function doMake(param1:Object) : void
      {
         removeIds = param1.itemIds;
         sendMessage("scene.equipHandler.composite2",doMakeBack,param1);
      }
      
      protected function doMakeBack(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < removeIds.length)
         {
            _loc2_.push({
               "id":removeIds[_loc3_],
               "num":1
            });
            _loc3_++;
         }
         this.updateSaveData({"removeItems":_loc2_});
         if(param1.isSuccess)
         {
            if(param1.item.hasOwnProperty("entityId"))
            {
               param1.items = [{"item":param1.item}];
            }
            else
            {
               param1.items = [param1.item];
            }
            param1.addItems = param1.items;
            this.updateSaveData(param1);
         }
         facade.sendNotification("BATCH_SHOW",param1);
      }
      
      override public function updateSaveData(param1:Object) : void
      {
         facade.sendNotification("CMD_ADD_REMOVE_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM_BAG");
      }
   }
}

