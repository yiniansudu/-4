package modules.mall.model
{
   import flash.filesystem.File;
   import flash.filesystem.FileMode;
   import flash.filesystem.FileStream;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.PropVo;
   import models.vo.module.RewardVo;

   internal final class OfflineGiftBagFilter
   {
      private static const CONFIG_PATH:String = "config/OfflineGiftBagFilter.json";

      private var itemRewards:Object = {};
      private var resolvedRewards:Object = {};
      private var allowedGoods:Object;
      internal var hideUnknownRewards:Boolean;

      public function OfflineGiftBagFilter()
      {
         var settings:Object = readSettings();
         if(!settings)
         {
            return;
         }
         hideUnknownRewards = settings.hideUnknownRewards === true;
         var ids:Array = settings.visibleGoodsIds as Array;
         if(ids == null)
         {
            return;
         }
         var goods:Object = {};
         for each(var value:Object in ids)
         {
            if(!(value is Number) || positiveInt(value) == 0)
            {
               return;
            }
            goods[int(value)] = true;
         }
         allowedGoods = goods;
      }

      internal function allowsGoods(id:int) : Boolean
      {
         return allowedGoods == null || allowedGoods.hasOwnProperty(id);
      }

      internal static function explorerOrder() : Array
      {
         var settings:Object = readSettings("config/OfflineGiftBagExplorer.json");
         var ids:Array = settings ? settings.visibleGoodsIds as Array : null;
         if(!ids || !ids.length)
         {
            return null;
         }
         for each(var value:Object in ids)
         {
            if(!(value is Number) || int(value) <= 0 || Number(value) != int(value))
            {
               return null;
            }
         }
         return ids;
      }

      private static function readSettings(path:String = CONFIG_PATH) : Object
      {
         try
         {
            var config:File = File.applicationDirectory.resolvePath(path);
            if(!config.exists || config.isDirectory || config.size > 4096)
            {
               return null;
            }
            var stream:FileStream = new FileStream();
            stream.open(config,FileMode.READ);
            try
            {
               return JSON.parse(stream.readUTFBytes(stream.bytesAvailable));
            }
            finally
            {
               stream.close();
            }
         }
         catch(error:Error)
         {
            return null;
         }
         return null;
      }

      internal function hasKnownContents(gift:MallVo) : Boolean
      {
         if(gift.giveId && gift.giveId != "-1" && gift.giveId != "0")
         {
            if(!gift.giveNum || !areKnownItems(gift.giveId.split(";"),gift.giveNum.split(";")))
            {
               return false;
            }
         }
         if(!itemRewards.hasOwnProperty(gift.itemId))
         {
            itemRewards[gift.itemId] = hasKnownPackageRewards(gift.itemId);
         }
         return itemRewards[gift.itemId];
      }

      private function hasKnownPackageRewards(itemId:int) : Boolean
      {
         var prop:PropVo = ItemVoManager.getIns().getPropVoById(itemId);
         if(!prop || !prop.rewardId)
         {
            return false;
         }
         // Choice boxes and role-specific packages must resolve all configured outcomes.
         for each(var entry:String in prop.rewardId.split(";"))
         {
            var rewardId:int = positiveInt(entry);
            if(rewardId == 0)
            {
               return false;
            }
            if(!resolvedRewards.hasOwnProperty(rewardId))
            {
               resolvedRewards[rewardId] = isKnownReward(ItemVoManager.getIns().getRewardById(rewardId));
            }
            if(!resolvedRewards[rewardId])
            {
               return false;
            }
         }
         return true;
      }

      private function isKnownReward(reward:RewardVo) : Boolean
      {
         if(!reward || !areKnownItems(reward.itemIds,reward.nums))
         {
            return false;
         }
         return reward.itemIds.length > 0 || reward.spirit > 0 || reward.pointTicket > 0 || reward.exp > 0
            || reward.jjcMoney > 0 || reward.petjjcMoney > 0 || reward.fishProgress > 0
            || reward.progress > 0 || reward.returnScore > 0 || reward.baoQuan > 0;
      }

      private function areKnownItems(ids:Array, amounts:Array) : Boolean
      {
         if(!ids || !amounts || ids.length != amounts.length)
         {
            return false;
         }
         var manager:ItemVoManager = ItemVoManager.getIns();
         for(var i:int = 0; i < ids.length; i++)
         {
            var id:int = positiveInt(ids[i]);
            if(id == 0 || positiveInt(amounts[i]) == 0)
            {
               return false;
            }
            var name:Object = manager.getPropAttribute(id,"name");
            if(name == null || !/\S/.test(String(name)))
            {
               return false;
            }
         }
         return true;
      }

      private function positiveInt(value:Object) : int
      {
         var number:Number = Number(value);
         return number > 0 && number == int(number) ? int(number) : 0;
      }
   }
}
