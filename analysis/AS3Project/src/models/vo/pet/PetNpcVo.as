package models.vo.pet
{
   import com.game.utils.VoBasic;
   import models.managers.ManModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   
   public class PetNpcVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:int;
      
      public var dungeonId:int;
      
      public var rewardId:int;
      
      public var gridNum:int;
      
      public var describe:String;
      
      public var dungeonProp:int;
      
      public var iconId:String;
      
      public var petLevel:int;
      
      public var monsterId:String;
      
      public var petPower:String;
      
      public var monsterIds:Array;
      
      public var petIds:Array;
      
      public var petProwers:Array;
      
      public var propIds:Array;
      
      public var propNums:Array;
      
      public function PetNpcVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:MonsterConfigVO = null;
         var _loc3_:int = 0;
         super.buildFormXML(param1);
         monsterIds = [];
         petIds = [];
         petProwers = [];
         var _loc8_:Array = monsterId.split(";");
         petProwers = petPower.split(";");
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc2_ = String(_loc8_[_loc9_]).split(",");
            _loc6_ = [];
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               _loc5_ = ManModelManager.getIns().getManById(_loc2_[_loc7_],"monster") as MonsterConfigVO;
               if(!_loc5_)
               {
                  throw new Error(_loc2_[_loc7_]);
               }
               _loc3_ = int(_loc5_.petId);
               _loc6_.push(_loc3_);
               _loc7_++;
            }
            petIds.push(_loc6_);
            monsterIds.push(_loc2_);
            _loc9_++;
         }
         propIds = [];
         propNums = [];
         var _loc4_:RewardVo = ItemVoManager.getIns().getRewardById(rewardId);
         propIds = propIds.concat(_loc4_.itemIds);
         propNums = propNums.concat(_loc4_.nums);
         propIds.unshift(dungeonProp);
         propNums.unshift(1);
      }
   }
}

