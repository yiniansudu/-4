package viewers.entitys.weapons
{
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class ZhuoQuEntity extends MagicWeaponEntity
   {
      
      private var _nowTarget:MonsterEntity;
      
      private var _targets:Array = [];
      
      public function ZhuoQuEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewZhaoHuan(this._master,[3013]);
         if(_loc1_)
         {
            _nowTarget = _loc1_[0] as MonsterEntity;
            if(_nowTarget)
            {
               _loc2_ = CommonConfig.zhuoQuSummonSurvivalTime.split(";");
               _nowTarget.toZhaoHuan(this._master as PlayerEntity,this.userVo.level * Number(_loc2_[1]));
            }
            else
            {
               _nowTarget = _loc1_[1] as MonsterEntity;
               if(_nowTarget)
               {
                  BuffModelManager.getIns().createBuff([4000901],[],1,_nowTarget.userVo);
               }
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
   }
}

