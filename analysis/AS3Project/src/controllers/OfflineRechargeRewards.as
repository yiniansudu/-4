package controllers
{
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeAddVo;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;

   public final class OfflineRechargeRewards
   {
      public static const CLAIM_ROUTE:String = "scene.playerFourthHandler.getRechargeAddGift";
      public static const INFO_ROUTE:String = "scene.playerFourthHandler.getRechargeAddInfo";
      private static const TICKET_GRANT:int = 100000;
      public static const CLAIM_HELP:String = "单机版无需充值。下方礼包可重复领取，奖励即时进入背包。";

      public static function grantTickets() : void
      {
         var player:Object = UserModelManager.getIns().getCurretPlayerInfo();
         var account:Object = LocalHold.saveInfo ? LocalHold.saveInfo[9] : null;
         if(!player || !account || !LocalServerMethod.curSave)
         {
            CreateComponent.createAutoWarnBar("请先进入存档再领取点券。");
            return;
         }
         account.gem = int(account.gem) + TICKET_GRANT;
         player.pointTicket = account.gem;
         LocalHold.saveDataAll();
         ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_POINT_TICKET,TICKET_GRANT);
         CreateComponent.createAutoWarnBar("已获得100000点券，当前余额：" + account.gem);
      }

      public static function forDisplay(record:Object) : Object
      {
         // The tier views use giftList to disable fully claimed tiers.
         // Repeatable offline rewards have no claimed state.
         var visibleRecord:Object = {};
         for(var key:String in record)
         {
            visibleRecord[key] = record[key];
         }
         // Fill the UI from the configured top tier without changing the account record.
         var topTier:int = 0;
         for each(var tier:RechargeAddVo in ItemVoManager.getIns().rechargeAddVos)
         {
            if(tier.id < 10 && tier.recharge > topTier)
            {
               topTier = tier.recharge;
            }
         }
         visibleRecord.count = topTier;
         visibleRecord.giftList = {};
         visibleRecord.repeatableOffline = true;
         return visibleRecord;
      }

      public static function claim(selection:Object) : Object
      {
         var save:Object = LocalServerMethod.curSave;
         if(!save || !save.itemsBag || !(save.itemsBag.items is Array))
         {
            return {"code":500,"error":"当前存档的道具背包未载入。"};
         }
         if(!selection || !selection.hasOwnProperty("id") || !selection.hasOwnProperty("index"))
         {
            return {"code":500,"error":"未指定要领取的礼包。"};
         }
         var tierId:int = int(selection.id);
         var slot:int = int(selection.index);
         for each(var tier:RechargeAddVo in ItemVoManager.getIns().rechargeAddVos)
         {
            if(tier.id != tierId || tier.id >= 10 || tier.recharge < 0)
            {
               continue;
            }
            if(slot < 0 || slot >= tier.itemIds.length || slot >= tier.nums.length)
            {
               break;
            }
            var itemId:int = int(tier.itemIds[slot]);
            var count:int = int(tier.nums[slot]);
            if(itemId <= 0 || count <= 0)
            {
               break;
            }
            var item:Object = LocalServerEquipHandler.addItem(itemId,count);
            if(item)
            {
               // The local service updates the save data. The reward command
               // applies this delta to the current backpack and shows the reward.
               return {"code":200,"items":[item]};
            }
            break;
         }
         return {"code":500,"error":"无法找到这个礼包的道具奖励。"};
      }
   }
}
