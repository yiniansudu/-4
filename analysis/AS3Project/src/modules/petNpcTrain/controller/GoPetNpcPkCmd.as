package modules.petNpcTrain.controller
{
   import models.managers.BattleModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.pet.PetInfoVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GoPetNpcPkCmd extends SimpleCommand
   {
      
      public function GoPetNpcPkCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:Object = param1.getBody();
         var _loc2_:int = int(_loc6_.dungeonId);
         var _loc4_:Array = _loc6_.monsterIds;
         var _loc10_:int = int(_loc6_.rewardId);
         var _loc3_:Vector.<PetInfoVo> = UserModelManager.getIns().getCurretPlayerInfo().petListVo.petInfoVos.concat();
         var _loc7_:Vector.<PetInfoVo> = new Vector.<PetInfoVo>();
         var _loc12_:Array = RecordNewManager.getIns().petTrain;
         _loc11_ = 0;
         while(_loc11_ < _loc12_.length)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc3_.length)
            {
               if(_loc12_[_loc11_] == _loc3_[_loc9_].petItemVo.entityId)
               {
                  _loc7_.push(_loc3_[_loc9_]);
               }
               _loc9_++;
            }
            _loc11_++;
         }
         if(_loc7_.length < 3)
         {
            CreateComponent.createAutoWarnBar("布阵的宠物可能已经发生变化,请再次检查一下.");
            return;
         }
         var _loc5_:RewardVo = ItemVoManager.getIns().getRewardById(_loc10_);
         var _loc8_:Object = {
            "itemIds":_loc5_.itemIds,
            "nums":_loc5_.nums
         };
         BattleModelManager.getIns().setPetTrainReward(_loc2_,_loc8_);
         BattleModelManager.getIns().setPetTrain1(_loc7_);
         BattleModelManager.getIns().setPetTrain2(_loc4_);
         BattleModelManager.getIns().setMonsterTotal(BattleModelManager.getIns().petTrain2.length);
         facade.sendNotification("cmdCreateBattle",_loc2_);
      }
   }
}

