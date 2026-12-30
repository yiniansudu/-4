package controllers
{
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.collect.model.CollectModelManager;

   internal final class OfflineCollect
   {
      public static function canReceive(id:int, count:int) : Boolean
      {
         var bag:Object = LocalServerMethod.curSave.itemsBag;
         if(count < 1 || !ItemVoManager.getIns().getPropVoById(id)) return false;
         for each(var item:Object in bag.items)
            if(item.id == id) return Number(item.count) + count <= int.MAX_VALUE;
         // StartGameCmd normalizes the live capacity. Old saves can still say 25.
         return bag.items.length < UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemCount;
      }

      public static function handle(route:String, req:Object) : Object
      {
         var save:Object = LocalServerMethod.curSave;
         // StartGameCmd and recharge both use the shared account wallet.
         var account:Object = LocalHold.saveInfo[9];
         var balance:Number = account ? Number(account.gem) : NaN;
         var price:int = CommonConfig.collectPointTicket;
         var insufficient:Object = {code:500,error:"点券不足"};
         var now:Date = new Date();
         var today:Number = new Date(now.fullYear,now.month,now.date).time;
         if(!save.collectInfo || !(save.collectInfo.slots is Array)) save.collectInfo = {slots:[null,null,null]};
         var slots:Array = save.collectInfo.slots;
         if(!save.hasOwnProperty("collectPower") || (save.collectDay && today > save.collectDay))
            save.collectPower = CommonConfig.collectPower;
         if(!save.collectDay || today > save.collectDay) save.collectDay = today;
         var items:ItemVoManager = ItemVoManager.getIns();
         var result:Object = {code:200,serverTime:now.time,collectInfo:save.collectInfo,data:[]};
         var invalid:Object = {code:500,error:"采集状态已变化，请重新打开采集界面"};
         var i:int;
         var cfg:Object;
         var n:int;
         if(route == "scene.playerSecondHandler.addCollectPower")
         {
            var prop:Object = items.getPropVoById(req.itemId);
            var item:Object = LocalServerPlayerHandler.getObjFromArrayById("id",String(req.itemId),save.itemsBag.items,false);
            if(!prop || items.getPropPropType(req.itemId) != 65 || !(prop.attributV1 > 0) || !item || item.count < 1)
               return {code:500,error:"体力道具不足"};
            if(save.collectPower >= CommonConfig.collectPower) return {code:500,error:"体力已满"};
            LocalServerEquipHandler.addItem(req.itemId,-1);
            save.collectPower = Math.min(CommonConfig.collectPower,save.collectPower + prop.attributV1);
            result.itemId = req.itemId;
         }
         else if(route == "scene.copyHandler.collectData")
         {
            if(req.q != 1)
            {
               for each(var unlocked:Object in CollectModelManager.getIns().collectVos)
                  if(unlocked.id == req.id) cfg = unlocked;
               n = int(req.num);
               if(!cfg || n != req.num || n < 1 || n > 60 || cfg.collectTime <= 0 || cfg.collectPower <= 0) return invalid;
               var paid:Boolean = req.payWithTickets === true;
               if(!paid && save.collectPower < n * cfg.collectPower) return {code:500,error:"采集体力不足"};
               for(i = 0; i < 3 && slots[i]; ++i) {}
               if(i == 3) return {code:500,error:"三个采集栏均已占用，请先完成或停止采集"};
               var entry:Object = {id:cfg.id,num:n,endTime:now.time + 1000 * n * cfg.collectTime};
               if(paid)
               {
                  if(price <= 0) return invalid;
                  if(!isFinite(balance) || balance < n * price) return insufficient;
                  entry.ticketPrice = price;
                  account.gem = balance - n * price;
               }
               else save.collectPower -= n * cfg.collectPower;
               slots[i] = entry;
            }
         }
         else
         {
            i = int(req.index);
            if(i < 0 || i >= 3 || req.index != i || !slots[i]) return invalid;
            var job:Object = slots[i];
            cfg = items.getCollectVoById(job.id);
            if(!cfg || cfg.collectTime <= 0 || job.num < 1 || job.num > 60 || !isFinite(job.endTime)) return invalid;
            var left:int = Math.min(job.num,Math.max(0,Math.ceil((job.endTime - now.time) / (1000 * cfg.collectTime))));
            var cost:Number = 0;
            var ticketRefund:Number = 0;
            var refund:int = 0;
            n = job.num;
            if(req.type == 2)
            {
               if(left > 0) return {code:500,error:"采集尚未完成"};
            }
            else if(req.isSubGem == 1)
            {
               if(job.hasOwnProperty("ticketPrice"))
               {
                  if(int(job.ticketPrice) <= 0 || job.ticketPrice != int(job.ticketPrice)) return invalid;
               }
               else
               {
                  if(price <= 0) return invalid;
                  cost = left * price;
                  if(cost && (!isFinite(balance) || balance < cost)) return insufficient;
               }
            }
            else if(req.isSubGem == 0)
            {
               // Jobs without a recorded ticket price were paid with stamina.
               if(job.hasOwnProperty("ticketPrice"))
               {
                  if(int(job.ticketPrice) <= 0 || job.ticketPrice != int(job.ticketPrice) || !isFinite(balance)) return invalid;
                  ticketRefund = left * job.ticketPrice;
                  if(balance + ticketRefund > int.MAX_VALUE) return invalid;
               }
               else refund = left * cfg.collectPower;
               n -= left;
            }
            else return invalid;
            var count:int = n * cfg.collectNum;
            if(VipModelManager.getIns().vipVo.id >= 5) count *= 1 + VipModelManager.getIns().getVIPVoById(5).collectNumAdd;
            if(count > 0)
            {
               if(!canReceive(cfg.propId,count)) return {code:500,error:"请先清理背包，采集材料已保留"};
               LocalServerEquipHandler.addItem(cfg.propId,count);
               result.data.push({id:cfg.propId,count:count});
            }
            if(cost || ticketRefund) account.gem = balance - cost + ticketRefund;
            if(refund) save.collectPower = Math.min(CommonConfig.collectPower,save.collectPower + refund);
            slots[i] = null;
         }
         result.collectPower = save.collectPower;
         if(isFinite(balance)) result.gem = account.gem;
         return result;
      }
   }
}
