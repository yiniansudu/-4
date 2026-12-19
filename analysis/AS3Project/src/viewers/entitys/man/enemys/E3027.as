package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManResourceManager;
   import models.vo.AttackInfoVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3027 extends MonsterEntity
   {
      
      private var _target:PlayerEntity;
      
      public var isFriend:Boolean;
      
      public function E3027()
      {
         super();
      }
      
      public function setTarget(param1:Entity, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         this._target = param1 as PlayerEntity;
         this._userVo = this._target.userVo;
         this._manConfigVo = param1.userVo.configVo;
         _buff_ba_ti = true;
         var _loc3_:int = 10000;
         if(param2 > 0)
         {
            _loc3_ = 12500 + 250 * param2;
         }
         if(_loc3_ > 15000)
         {
            _loc3_ = 15000;
         }
         GameFrame.juggler.delayCall(setToDie,_loc3_);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.deleted)
         {
            return;
         }
         if(this._target)
         {
            if(this._target.isDie)
            {
               this.goToDie();
            }
            else
            {
               super.advanceTime(param1);
            }
         }
         else
         {
            super.advanceTime(param1);
         }
      }
      
      override public function canCollide() : Boolean
      {
         if(this._target && (_target.isWudiAction() || _target.isHide || _target.isUnbeatable))
         {
            if(RoleConfigVO(this._target.manConfigVo) && RoleConfigVO(this._target.manConfigVo).kuileiAttackInWudi == false)
            {
               return false;
            }
         }
         return super.canCollide();
      }
      
      override protected function onHurt() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.onHurt();
         if(this.userVo.hp <= 0)
         {
            if(this._target)
            {
               if(this._target.manConfigVo && RoleConfigVO(this._target.manConfigVo) && RoleConfigVO(this._target.manConfigVo).boss == 1)
               {
                  this._target.goToDieNoKillBySelf();
               }
               else
               {
                  this._target.goToDie();
               }
            }
         }
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         if(this._userVo && this._userVo.propertyVo)
         {
            param1 *= this._userVo.propertyVo.reduce_m3027_damge;
         }
         return param1;
      }
      
      override public function setToDie() : void
      {
         _userVo = this._oldUservo;
         BuffModelManager.getIns().removeEntityBuffs(this._oldUservo.entitieId);
         BattleModelManager.getIns().removeEntityByUid(this.Id,true);
         GameFrame.juggler.remove(this);
      }
      
      override protected function onSetAttackInfo(param1:AttackInfoVO) : void
      {
         super.onSetAttackInfo(param1);
         param1.pos = this._target.display.localToGlobal(new Point(0,-120));
         param1.bySuckBlood = 0;
      }
      
      override public function destory() : void
      {
         super.destory();
      }
      
      override public function toDie() : void
      {
         if(_isDie)
         {
            return;
         }
         clearShoot();
         die();
         onDie();
         onDieAfterVel();
         hide(0.5);
      }
      
      override public function canDeadByEdge() : Boolean
      {
         return false;
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         ManResourceManager.getIns().buildResourceByMan(_oldUservo.charID,param1,true);
         setAssets(ManResourceManager.getIns().getResourceByManId(_oldUservo.charID));
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         if(param1.userVo.isFriend)
         {
            this.isFriend = true;
         }
      }
      
      override public function updateFashion() : void
      {
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(_attackUserVo && _attackUserVo.isMagic)
         {
            if(_attackUserVo.charID == 499120101 || _attackUserVo.charID == 499120102)
            {
               return false;
            }
         }
         return super.CollideBeforeCan();
      }
   }
}

