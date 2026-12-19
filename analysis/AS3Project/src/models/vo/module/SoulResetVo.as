package models.vo.module
{
   import com.game.utils.VoBasic;
   import modules.utils.Unify;
   
   public class SoulResetVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:Number;
      
      public var itemId:String;
      
      public var itemNum:String;
      
      public var consumeSpirit:Number;
      
      public var ticketReset:String;
      
      public var ticketSingleReset:String;
      
      public function SoulResetVo()
      {
         super();
      }
      
      public function get washItemAll() : Object
      {
         return Unify.getWashItem(ticketReset);
      }
      
      public function get washItemOne() : Object
      {
         return Unify.getWashItem(ticketSingleReset);
      }
   }
}

