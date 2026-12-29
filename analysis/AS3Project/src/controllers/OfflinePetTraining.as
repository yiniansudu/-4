package controllers
{
   import models.managers.UserModelManager;

   internal final class OfflinePetTraining
   {
      private static const TICKET_ID:int = 143300002;
      private static const FIRST_DUNGEON:int = 7002;
      private static const LAST_DUNGEON:int = 7005;

      public static function ticketCountForCopy(request:Object) : int
      {
         if(!request || request.route != "scene.copyHandler.createSinglePlayerCopy" ||
            !request.param || int(request.param.mid) < FIRST_DUNGEON ||
            int(request.param.mid) > LAST_DUNGEON)
         {
            return -1;
         }
         return ticketCount(LocalServerMethod.curSave);
      }

      public static function finishEntry(request:Object, response:Object, countBefore:int) : Object
      {
         if(!response || response.code != 200 || countBefore < 0)
         {
            return response;
         }
         if(countBefore < 1)
         {
            return {code:500,error:"万灵馆挑战券不足"};
         }

         var countAfter:int = ticketCount(LocalServerMethod.curSave);
         var spent:int = countBefore - countAfter;
         if(spent < 1)
         {
            // The recovered server library starts these dungeons but does not
            // debit their configured ticket. Apply that transaction to the
            // same local save before the client accepts the battle response.
            LocalServerEquipHandler.addItem(TICKET_ID,-1);
            spent = 1;
         }
         if(!response.hasOwnProperty("itemId") || !response.hasOwnProperty("count"))
         {
            response.itemId = TICKET_ID;
            response.count = spent;
         }
         return response;
      }

      public static function claim(request:Object) : Object
      {
         if(!request || int(request.dungeonId) < FIRST_DUNGEON ||
            int(request.dungeonId) > LAST_DUNGEON || !request.rewardData ||
            !request.rewardData.itemIds || !request.rewardData.nums ||
            request.rewardData.itemIds.length != request.rewardData.nums.length)
         {
            return {code:500,error:"万灵馆奖励数据无效"};
         }

         var pending:Array = [];
         var i:int = 0;
         while(i < request.rewardData.itemIds.length)
         {
            var itemId:int = int(request.rewardData.itemIds[i]);
            var count:int = int(request.rewardData.nums[i]);
            if(itemId <= 0 || count <= 0)
            {
               return {code:500,error:"万灵馆奖励数据无效"};
            }
            pending.push({id:itemId,count:count});
            i++;
         }
         if(pending.length == 0)
         {
            return {code:500,error:"万灵馆奖励为空"};
         }

         // The original reward command only updates the live backpack. Persist
         // the grant into the active save before returning the UI delta. The
         // generic local addItem helper returns a display delta for this item
         // but does not reliably append it to this route's active save.
         var save:Object = LocalServerMethod.curSave;
         if(!save || !save.itemsBag || !save.itemsBag.items)
         {
            return {code:500,error:"万灵馆奖励存档不可用"};
         }
         var bag:Object = UserModelManager.getIns().getCurretPlayerInfo().itemsBag;
         var emptySlots:int = int(bag.hasEmptyNum);
         var requiredSlots:int = 0;
         for each(var pendingCheck:Object in pending)
         {
            if(!LocalServerPlayerHandler.getObjFromArrayById(
               "id",String(pendingCheck.id),save.itemsBag.items,false))
            {
               requiredSlots++;
            }
         }
         if(requiredSlots > emptySlots)
         {
            return {code:500,error:"背包栏位不足，万灵馆奖励未领取"};
         }
         var items:Array = [];
         for each(var pendingItem:Object in pending)
         {
            var stored:Object = LocalServerPlayerHandler.getObjFromArrayById(
               "id",String(pendingItem.id),save.itemsBag.items,false);
            if(stored)
            {
               stored.count = int(stored.count) + int(pendingItem.count);
            }
            else
            {
               save.itemsBag.items.push({id:int(pendingItem.id),count:int(pendingItem.count)});
            }
            items.push({itemType:"item",id:int(pendingItem.id),count:int(pendingItem.count)});
         }
         return {code:200,items:items,showTips:true};
      }

      private static function ticketCount(save:Object) : int
      {
         if(!save || !save.itemsBag || !save.itemsBag.items)
         {
            return 0;
         }
         var item:Object = LocalServerPlayerHandler.getObjFromArrayById(
            "id",String(TICKET_ID),save.itemsBag.items,false);
         return item ? int(item.count) : 0;
      }
   }
}
