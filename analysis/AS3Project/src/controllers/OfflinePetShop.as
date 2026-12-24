package controllers
{
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopVo;
   import modules.shop.model.ShopModelManager;

   internal final class OfflinePetShop
   {
      // Only tag our own weekly entries. Do not reset another shop's or a legacy counter.
      public static function refreshWeek(save:Object) : void
      {
         if(!save) return;
         if(!save.shopBuyNum) save.shopBuyNum = {};
         if(!save.weekBuyGoodsNum) save.weekBuyGoodsNum = [];
         var now:Date = new Date();
         var monday:Date = new Date(now.fullYear,now.month,now.date - (now.day + 6) % 7);
         for each(var entry:Object in save.weekBuyGoodsNum)
         {
            if(entry.petShopWeek != null && Number(entry.petShopWeek) < monday.time)
            {
               entry.num = 0;
               entry.petShopWeek = monday.time;
            }
         }
      }

      public static function buy(request:Object) : Object
      {
         var manager:ShopModelManager = ShopModelManager.getIns();
         var offer:ShopVo = manager.getShopVoById(request.goodsId);
         if(!offer || offer.type != ShopModelManager.SHOP_DCSD) return null;
         var n:int = int(request.num);
         if(manager.shopType != offer.type || manager.newShopVos.indexOf(offer) < 0 ||
            offer.itemType != 1 || !ItemVoManager.getIns().getPropVoById(offer.itemId) ||
            n != request.num || n < 1 || n > 99 || (offer.canMoreBuy != 1 && n > 1))
            return {code:500,error:"商品或购买数量无效"};
         var save:Object = LocalServerMethod.curSave;
         refreshWeek(save);
         var used:int = int(save.shopBuyNum[offer.id]);
         var weekly:Object;
         if(offer.weekPurchaseMaxNum > 0)
         {
            weekly = LocalServerPlayerHandler.getObjFromArrayById("itemId",String(offer.itemId),save.weekBuyGoodsNum,false);
            if((weekly ? int(weekly.num) : 0) + n > offer.weekPurchaseMaxNum)
               return {code:500,error:"超过本周限购数量"};
         }
         if(offer.purchaseMaxNum > 0 && used + n > offer.purchaseMaxNum)
            return {code:500,error:"超过限购数量"};
         var ticket:int = int(offer.changeID);
         var cost:int = int(offer.purchaseNum) * n;
         if(ticket > 0)
         {
            var item:Object = LocalServerPlayerHandler.getObjFromArrayById("id",String(ticket),save.itemsBag.items,false);
            if(!item || cost < 1 || item.count < cost) return {code:500,error:"兑换券不足"};
            LocalServerEquipHandler.addItem(ticket,-cost);
         }
         else if(offer.petjjcMoney > 0)
         {
            if(int(save.petArenaCoin) < offer.petjjcMoney * n) return {code:500,error:"斗宠积分不足"};
            save.petArenaCoin -= offer.petjjcMoney * n;
         }
         else if(offer.consumeSpirit > 0)
         {
            if(int(save.spirit) < offer.consumeSpirit * n) return {code:500,error:"灵魂不足"};
            save.spirit -= offer.consumeSpirit * n;
         }
         else if(offer.consumeYB > 0)
         {
            if(int(LocalHold.saveInfo[9].gem) < offer.consumeYB * n) return {code:500,error:"点券不足"};
            LocalHold.saveInfo[9].gem -= offer.consumeYB * n;
         }
         else return {code:500,error:"没有有效价格"};

         var added:Object = LocalServerEquipHandler.addItem(offer.itemId,n * offer.num);
         added.itemType = "item";
         if(offer.weekPurchaseMaxNum > 0)
         {
            if(!weekly)
            {
               weekly = {itemId:offer.itemId,num:0,petShopWeek:new Date().time};
               save.weekBuyGoodsNum.push(weekly);
            }
            weekly.num += n;
         }
         if(offer.purchaseMaxNum > 0) save.shopBuyNum[offer.id] = used + n;
         return {code:200,goodsId:offer.id,goodsNum:int(save.shopBuyNum[offer.id]),addItem:added,
            num:added.count,itemId:offer.itemId,petArenaCoin:save.petArenaCoin,spirit:save.spirit,
            gem:LocalHold.saveInfo[9].gem,weekBuyGoodsNum:save.weekBuyGoodsNum};
      }
   }
}
