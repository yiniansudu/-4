package models.vo.souls
{
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.module.SoulStoneVo;
   import viewers.entitys.man.RoleEntity;
   
   public class S10050001 extends TakeSoulStone
   {
      
      private var loseHP:Number;
      
      private var lasLost:Number = 0;
      
      public function S10050001(param1:RoleEntity, param2:SoulStoneVo, param3:Object)
      {
         super(param1,param2,param3);
         this.loseHP = 0;
         this.lasLost = this.player.userVo.loseHP || 0;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.cd > 0)
         {
            this.cd -= param1;
            return;
         }
         this.time += param1;
         if(this.time >= this.param.cd)
         {
            onMaxTime(this.param);
            this.cd = this.param.cd;
         }
      }
      
      override protected function onMaxTime(param1:Object) : void
      {
         var _loc2_:int = 0;
         super.onMaxTime(param1);
         this.loseHP = this.player.userVo.loseHP - lasLost;
         this.lasLost = this.player.userVo.loseHP;
         var _loc3_:BuffVO = BuffModelManager.getIns().getManBuffById(player.userVo.entitieId,param1.byBuff);
         if(_loc3_)
         {
            _loc2_ = this.loseHP * _loc3_.config.attributeV1;
            this.value += _loc2_;
            if(this.value > 0)
            {
               BuffModelManager.getIns().createBuff([this.param.addBuff],null,1,this.player.userVo);
            }
         }
      }
      
      override public function onValue0() : void
      {
         super.onValue0();
         BuffModelManager.getIns().delByconfigId(this.player.userVo.entitieId,this.param.addBuff);
      }
   }
}

