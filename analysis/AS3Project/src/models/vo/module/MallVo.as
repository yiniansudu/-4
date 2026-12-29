package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class MallVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var label:int;
      
      public var recommend:int;
      
      public var itemId:int;
      
      public var discount:Number;
      
      public var consumeYB:int;
      
      public var consumeSpirit:int;
      
      public var originalPrice:int;
      
      public var vip:int;
      
      public var usefulLife:int;
      
      public var shelfTime:String;
      
      public var underTime:String;
      
      public var itemType:int;
      
      public var mallType:int;
      
      public var purchaseMaxNum:int;

      public var offlineGiftSale:Boolean;
      
      public var p2Show:int;
      
      public var roleLevel:int;
      
      public var order:int;
      
      public var dungeonId:String;
      
      public var visibleAfterDungeonId:int;
      
      public var hideAfterDungeonId:int;
      
      public var roleType:String;
      
      public var giveId:String;
      
      public var giveNum:String;
      
      override public function buildFormXML(xml:XML) : void
      {
         super.buildFormXML(xml);
         // Preserve the established no-expiry behavior for gift products.
         if(mallType == 1 || (name && /礼包|礼袋|礼盒|百变宝?袋/.test(name)))
         {
            shelfTime = underTime = "-1";
         }
         // Product purchase counts are not a gameplay limit in the offline build.
         // Keep other shelf and eligibility rules intact.
         purchaseMaxNum = -1;
      }

      public function MallVo()
      {
         super();
      }
   }
}

