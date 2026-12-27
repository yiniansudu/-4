package models.vo.module
{
   import com.game.utils.VoBasic;
   import com.ywxgame.models.manager.RechargeManager;
   import modules.utils.Unify;
   
   public class ShopVo extends VoBasic
   {
      
      public var id:int;
      
      public var itemId:int;
      
      public var type:int;
      
      public var num:int;
      
      public var changeID:String;
      
      public var purchaseNum:String;
      
      public var consumeSpirit:int;
      
      public var consumeYB:int;
      
      public var jjcMoney:int;
      
      public var petjjcMoney:int;
      
      public var yuanxiaoMoney:int;
      
      public var baoQuan:int;
      
      public var needDevote:int;
      
      public var xinYuanBi:int;
      
      public var beiKe:int;
      
      public var bonusPoints:int;
      
      public var plantPoints:int;
      
      public var itemType:int;
      
      public var usefulLife:int;
      
      public var name:String;
      
      public var unionLevel:int;
      
      public var weekPurchaseMaxNum:int;
      
      public var purchaseMaxNum:int;
      
      public var integral:int;
      
      public var dungeonId:String;
      
      public var visibleAfterDungeonId:String;
      
      public var hideAfterDungeonId:int;
      
      public var shelfTime:String = "2014/12/29-16:43:11";
      
      public var underTime:String = "2018/12/29-16:43:11";
      
      public var canMoreBuy:int = 1;
      
      public var giveId:String;
      
      public var giveNum:String;
      
      public var extGem:String;
      
      public var extNum:String;
      
      public var activeId:int;
      
      public var tipId:int;
      
      override public function buildFormXML(xml:XML) : void
      {
         super.buildFormXML(xml);
         // The three arena rings also sell for tickets as equipment. The coin
         // listings incorrectly declare them as stackable items.
         if(type == 2 && itemId >= 255000010 && itemId <= 255000012) itemType = 2;
         if(itemId == 199400011) name = "一袋年兽牙礼包";
         // Normalize every catalog load, including lazy lookups and activity stores.
         if(offlineGift)
         {
            shelfTime = underTime = "-1";
            purchaseMaxNum = -1;
            weekPurchaseMaxNum = -1;
         }
      }

      public function get offlineGift() : Boolean
      {
         return name != null && /礼包|礼袋|礼盒|百变.*(袋|宝盒)/.test(name);
      }

      // The recharge shop has an additional tier counter, independent of the
      // common daily/weekly limits. Use the same tier for display and billing.
      public function get voucherLimit() : int
      {
         if(offlineGift) return -1;
         var balances:Object = RechargeManager.getIns().activityRechargeGem;
         var paid:int = balances ? int(balances[activeId]) : 0;
         return int(extNum.split(";")[Unify.getIndexByArrayAndValue(extGem.split(";"),paid)]);
      }

      public function ShopVo()
      {
         super();
      }
   }
}

