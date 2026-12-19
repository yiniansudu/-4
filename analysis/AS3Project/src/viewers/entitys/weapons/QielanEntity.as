package viewers.entitys.weapons
{
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.RoleEntity;
   
   public class QielanEntity extends MagicWeaponEntity
   {
      
      private var currDuration:Number;
      
      private var currCd:int;
      
      public function QielanEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.currDuration > 0)
         {
            this.currDuration -= param1;
            this.currCd -= param1;
            if(this.currCd <= 0)
            {
               this.currCd += this.getManconfig().param2.cd;
               createEff();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function onSkill() : void
      {
         if(this.getManconfig().param && !this.getManconfig().param2)
         {
            this.getManconfig().param2 = JSON.parse(this.getManconfig().param);
         }
         if(this.getManconfig().param2.hit)
         {
            this.userVo.hit = this.getManconfig().param2.hit;
         }
         this.currDuration = this.getManconfig().param2.duration;
         this.currCd = this.getManconfig().param2.cd;
         createEff();
      }
      
      private function createEff() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:RoleEntity = null;
         if(this.getManconfig().param2 && this.getManconfig().param2.buffs)
         {
            _loc1_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_] as RoleEntity;
               try
               {
                  BuffModelManager.getIns().createBuff(this.getManconfig().param2.buffs,null,1,_loc2_.userVo,this.userVo);
               }
               catch(error:Error)
               {
               }
               _loc3_++;
            }
         }
      }
   }
}

