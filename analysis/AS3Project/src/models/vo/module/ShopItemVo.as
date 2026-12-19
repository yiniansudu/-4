package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class ShopItemVo extends VoBasic
   {
      
      public var id:int;
      
      public var itemId:int;
      
      public var level:String;
      
      public var visibleAfterDungeonId:int;
      
      public var hideAfterDungeonId:int;
      
      public var num:int;
      
      public var consumeSpirit:int;
      
      public var consumePointTicket:int;
      
      public function ShopItemVo()
      {
         super();
      }
   }
}

