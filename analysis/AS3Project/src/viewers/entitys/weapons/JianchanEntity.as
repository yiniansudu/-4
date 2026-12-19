package viewers.entitys.weapons
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.PetUserVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.pets.PetEntity;
   
   public class JianchanEntity extends MagicWeaponEntity
   {
      
      public function JianchanEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         var _loc6_:Vector2D = null;
         var _loc4_:Object = null;
         var _loc3_:SkillConfigVO = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:Entity = getPet();
         if(_loc1_)
         {
            _loc6_ = _loc1_.position.clone();
            _loc4_ = [{
               "arrow":1,
               "alone":0,
               "nextSkillId":0,
               "shootFrame":0,
               "dir":1,
               "shootTime":0,
               "gravMassScale":0,
               "destroyDelay":0,
               "stayGround":0,
               "assetLink":["effect1_2"],
               "layerIndex":90,
               "shootThrough":1,
               "syncAcState":0,
               "collideWallBomb":0,
               "type":"bullet",
               "shootSpeedX":0,
               "x":0,
               "y":0,
               "shootSpeedY":0
            }];
            if(this.getManconfig().param && !this.getManconfig().param2)
            {
               this.getManconfig().param2 = JSON.parse(this.getManconfig().param);
            }
            _loc3_ = this.skillConfigVo.clone();
            _loc3_.param = JSON.stringify(_loc4_);
            this.releaseSkc(_loc3_,true,_loc6_);
            _loc2_ = [8600100 + this.userVo.level,8600200 + this.userVo.level,8600300 + this.userVo.level];
            if(this.getManconfig().param2 && this.getManconfig().param2.to_pet_buffs)
            {
               _loc2_ = [];
               _loc5_ = 0;
               while(_loc5_ < getManconfig().param2.to_pet_buffs.length)
               {
                  _loc2_.push(getManconfig().param2.to_pet_buffs[_loc5_] * 100 + this.userVo.level);
                  _loc5_++;
               }
            }
            BuffModelManager.getIns().createBuff(_loc2_,null,1,_loc1_.userVo,this._master.userVo);
         }
      }
      
      private function getPet() : Entity
      {
         var _loc3_:PetUserVO = null;
         var _loc2_:* = null;
         var _loc4_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc1_:Entity = null;
         try
         {
            _loc3_ = this._master.userVo.currentPet as PetUserVO;
            if(_loc3_)
            {
               return BattleModelManager.getIns().getPlayerByEntityId(_loc3_.entitieId);
            }
            if(!_loc3_)
            {
               if(this.userVo.campId == 1)
               {
                  _loc4_ = BattleModelManager.getIns().getCamp1();
               }
               else if(this.userVo.campId == 2)
               {
                  _loc4_ = BattleModelManager.getIns().getCamp2();
               }
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc1_ = _loc4_[_loc5_] as PetEntity;
                  if(_loc1_ && _loc1_.getType() == "pet")
                  {
                     return _loc1_;
                  }
                  _loc5_++;
               }
            }
         }
         catch(error:Error)
         {
         }
         return null;
      }
   }
}

