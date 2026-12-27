package controllers
{
   internal final class OfflineWarehouse
   {
      private static const CAPACITY:int = 100 * 25;

      public static function open() : Object
      {
         var save:Object = LocalServerMethod.curSave;
         if(!save.WareHouse) save.WareHouse = {items:[]};
         var store:Object = save.WareHouse;
         // Never truncate a legacy inventory even if it already exceeds the limit.
         store.itemCount = CAPACITY;
         return {code:200,itemWareHouse:store};
      }

      public static function transfer(request:Object) : Object
      {
         var save:Object = LocalServerMethod.curSave;
         var invalid:Object = {code:500,error:"物品已变化，请重新打开仓库"};
         if(!save.WareHouse || request.type != 1 || (request.operateType != 1 && request.operateType != 2))
            return invalid;
         var deposit:Boolean = request.operateType == 1;
         var from:Object = deposit ? save.itemsBag : save.WareHouse;
         var to:Object = deposit ? save.WareHouse : save.itemsBag;
         var limit:int = deposit ? CAPACITY : int(to.itemCount);
         var index:int = 0;
         while(index < from.items.length && from.items[index].id != request.itemId) ++index;
         if(index == from.items.length) return invalid;
         var item:Object = from.items[index];
         var count:int = item.count;
         if(count <= 0 || count != item.count) return invalid;
         var stack:Object;
         // Match BagVO.addItem: only ordinary stackable items can merge.
         if(/^[18]/.test(String(item.id)))
         {
            for each(var other:Object in to.items)
               if(other.id == item.id) { stack = other; break; }
         }
         if(stack)
         {
            if(int(stack.count) <= 0 || Number(stack.count) + count > int.MAX_VALUE) return invalid;
            stack.count = int(stack.count) + count;
         }
         else
         {
            if(to.items.length >= limit) return {code:500,error:deposit ? "仓库已满" : "背包已满"};
            to.items.push(item);
         }
         from.items.splice(index,1);
         return {code:200,operateType:request.operateType,addItemId:item.id,count:count};
      }
   }
}
