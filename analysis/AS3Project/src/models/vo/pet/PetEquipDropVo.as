package models.vo.pet
{
   import com.game.utils.VoBasic;
   import models.configs.LevelConfigVO;
   import models.vo.module.ItemVoManager;
   
   public class PetEquipDropVo extends VoBasic
   {
      
      public var id:Number;
      
      public var dungeonId:Number;
      
      public var itemId:Number;
      
      public var onePower:Number;
      
      public var allPower:Number;
      
      public var petNum:Number;
      
      public var icon:String;
      
      public var tip1:String;
      
      public var tip2:String;
      
      public var tip3:String;
      
      public var tip4:String;
      
      public var tip5:String;
      
      public var tip6:String;
      
      public function PetEquipDropVo()
      {
         super();
      }
      
      public function get remainNum() : Number
      {
         var _loc1_:LevelConfigVO = levelVo;
         return _loc1_.remainNum;
      }
      
      public function get ticket() : Number
      {
         return levelVo.ticket;
      }
      
      public function get levelVo() : LevelConfigVO
      {
         return ItemVoManager.getIns().getLevelById(dungeonId);
      }
   }
}

