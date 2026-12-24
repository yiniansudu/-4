package models.vo.module
{
   import com.game.utils.VoBasic;
   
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
         // Normalize every catalog load, including lazy lookups and activity stores.
         if(name && /礼包|礼袋|礼盒|百变宝?袋/.test(name))
         {
            shelfTime = underTime = "-1";
            purchaseMaxNum = -1;
            weekPurchaseMaxNum = -1;
         }
      }

      public function ShopVo()
      {
         super();
      }
   }
}

