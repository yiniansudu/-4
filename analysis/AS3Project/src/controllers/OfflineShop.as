package controllers
{
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopVo;
   import modules.shop.model.ShopModelManager;

   internal final class OfflineShop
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
         if(!offer) return {code:500,error:"商品不存在"};
         // Keep the separate union and multi-material protocols.
         if([0,1,2,4,5,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21,22,23,24,26,27].indexOf(offer.type) < 0)
            return null;
         var items:ItemVoManager = ItemVoManager.getIns();
         var valid:Boolean = (offer.itemType == 1 && items.getPropVoById(offer.itemId) != null) ||
            (offer.itemType == 2 && items.getEquipmentVoById(offer.itemId) != null) ||
            (offer.itemType == 3 && items.getFashionVoById(offer.itemId) != null) ||
            (offer.itemType == 4 && items.getFeatherVoById(offer.itemId) != null);
         var n:int = int(request.num);
         if(manager.shopType != offer.type || manager.newShopVos.indexOf(offer) < 0 ||
            !valid || offer.num <= 0 ||
            n != request.num || n < 1 || n > (offer.type == ShopModelManager.SHOP_BAOJUAN ? 999 : 99) || (offer.canMoreBuy != 1 && n > 1))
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
         var limit:int = offer.type == ShopModelManager.SHOP_BAOJUAN ? offer.voucherLimit : offer.purchaseMaxNum;
         if(limit >= 0 && used + n > limit)
            return {code:500,error:"超过限购数量"};
         var ticket:int = int(offer.changeID);
         var cost:int = int(offer.purchaseNum) * n;
         var account:Object = save;
         var field:String;
         var unit:int;
         var currency:String;
         if(ticket > 0)
         {
            var item:Object = LocalServerPlayerHandler.getObjFromArrayById("id",String(ticket),save.itemsBag.items,false);
            if(!item || cost < 1 || item.count < cost) return {code:500,error:"兑换材料不足"};
         }
         else
         {
            if(offer.petjjcMoney > 0) {field="petArenaCoin"; unit=offer.petjjcMoney; currency="斗宠积分";}
            else if(offer.baoQuan > 0) {field="baoQuan"; unit=offer.baoQuan; currency="宝券";}
            else if(offer.jjcMoney > 0) {field="arenaCoin"; unit=offer.jjcMoney; currency="竞技币";}
            else if(offer.yuanxiaoMoney > 0) {field="yuanxiaoCoin"; unit=offer.yuanxiaoMoney; currency="元宵积分";}
            else if(offer.consumeSpirit > 0) {field="spirit"; unit=offer.consumeSpirit; currency="灵魂";}
            else if(offer.consumeYB > 0) {account=LocalHold.saveInfo[9]; field="gem"; unit=offer.consumeYB; currency="点券";}
            else if(offer.plantPoints > 0) {account=save.composeSeed; field="points"; unit=offer.plantPoints; currency="灵液";}
            else if(offer.xinYuanBi > 0) {field="xinYuanBi"; unit=offer.xinYuanBi; currency="心愿币";}
            else if(offer.beiKe > 0) {field="beiKe"; unit=offer.beiKe; currency="贝壳币";}
            else if(offer.integral > 0) {account=save.integralActivity; field="integral"; unit=offer.integral; currency="活动积分";}
            else if(offer.bonusPoints > 0) {account=save.consumeActivity; field="score"; unit=offer.bonusPoints; currency="消费积分";}
            else return {code:500,error:"没有有效价格"};
            if(!account || !isFinite(Number(account[field])) || Number(account[field]) < Number(unit) * n)
               return {code:500,error:currency + "不足"};
         }

         // Validate first. The SWC grants non-stackables to their own bags.
         var grant:Object = LocalServerUseItemHandler.buyItem(offer.itemType,offer.itemId,n * offer.num);
         var list:Array = [null,grant.itemList,grant.equipList,grant.fashionList,grant.featherList][offer.itemType];
         if(!list || !list[0]) return {code:500,error:"无法发放该商品"};
         var response:Object = {code:200,goodsId:offer.id,itemId:offer.itemId,num:n * offer.num,
            weekBuyGoodsNum:save.weekBuyGoodsNum,showTips:false};
         if(offer.itemType == 1)
         {
            response.addItem = list[0];
            response.addItem.itemType = "item";
         }
         else if(offer.itemType == 2) response.equips = list;
         else if(offer.itemType == 3) response.fashions = list;
         else response.feathers = list;

         if(ticket > 0)
         {
            LocalServerEquipHandler.addItem(ticket,-cost);
            response.removeItems = [{id:ticket,num:cost}];
         }
         else
         {
            account[field] = Number(account[field]) - unit * n;
            if(field == "points") response.plantPoints = account[field];
            else if(field == "score") response.consumeActivity = account;
            else response[field] = account[field];
         }
         if(offer.weekPurchaseMaxNum > 0)
         {
            if(!weekly)
            {
               weekly = {itemId:offer.itemId,num:0,petShopWeek:new Date().time};
               save.weekBuyGoodsNum.push(weekly);
            }
            weekly.num += n;
         }
         if(limit > 0) save.shopBuyNum[offer.id] = used + n;
         response.goodsNum = limit > 0 ? used + n : 0;
         return response;
      }
   }
}
