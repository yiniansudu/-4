package viewers.entitys.weapons
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class ZuDIanEntity extends MagicWeaponEntity
   {
      
      private var _nowTarget:Entity;
      
      private var _cd:Number = 0;
      
      private var _effect1_3:SkillEntity;
      
      public function ZuDIanEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         GameFrame.juggler.delayCall(addef11,264);
      }
      
      private function addef11() : void
      {
         var _loc1_:* = null;
         var _loc2_:Vector2D = this.position.clone();
         _skillConfigVo.shootTime = 10000;
         if(false && (GameData.uid == 100 || GameData.uid == 1110671826 || GameData.uid == 10087 || GameData.uid == 199596142 || GameData.uid == 667177428 || GameData.uid == 1636265898 || GameData.uid == 1636256898 || GameData.uid == 99181269))
         {
            _skillConfigVo.shootTime = 600000;
            _skillConfigVo.skillDefault = 1000;
            _skillConfigVo.skillAdd = 1000;
         }
         else if(GameData.uid == 99181269)
         {
            _skillConfigVo.shootTime = 30000;
            _skillConfigVo.skillDefault = 10;
         }
         _skillConfigVo.shootSpeedX = 0;
         _skillConfigVo.skillScope = [-40,40];
         _skillEntity = addSKillEntity("effect1_1",_skillConfigVo,_loc2_,true,this.userVo.campId,1,125,16,this.layerIndex,_loc1_);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         super.advanceTime(param1);
         if(!_skillEntity)
         {
            return;
         }
         if(_skillEntity && _skillEntity.deleted)
         {
            _skillEntity = null;
            return;
         }
         if(_skillEntity)
         {
            if(_master && _master.isDie || !_master)
            {
               _skillEntity.destory();
               _skillEntity = null;
               return;
            }
         }
         if(_nowTarget && (_nowTarget.isDie || _nowTarget.deleted || _nowTarget.Enabled == false))
         {
            _nowTarget = null;
         }
         if(!_nowTarget)
         {
            _cd = 0;
            _nowTarget = BattleModelManager.getIns().getManInNearViewBossFrist(_skillEntity,[3013]);
         }
         _cd -= param1;
         if(_nowTarget)
         {
            moveToTarget(_nowTarget);
            _loc2_ = BattleModelManager.getIns().checkInRance(_skillEntity.position,getNowTargetPos(_nowTarget),_skillEntity.direction,_skillConfigVo.skillScope,0);
            if(_loc2_)
            {
               addef12();
            }
         }
      }
      
      private function addef12() : void
      {
         var _loc1_:* = null;
         if(_cd > 0)
         {
            return;
         }
         _cd = 1000;
         var _loc3_:Vector2D = this._skillEntity.position.clone();
         var _loc2_:SkillConfigVO = _skillConfigVo.clone();
         _loc2_.shootTime = 0;
         _loc2_.shootSpeedX = 0;
         addSKillEntity("effect1_2",_loc2_,_loc3_,false,this.userVo.campId,1,125,16,this.layerIndex,_loc1_);
         _effect1_3 = addSKillEntity("effect1_3",_loc2_,_loc3_,false,0,1,125,16,this.layerIndex,_loc1_);
      }
      
      private function moveToTarget(param1:Entity) : void
      {
         var _loc2_:Vector2D = getNowTargetPos(param1).subtract(_skillEntity.position);
         var _loc4_:Number = Math.abs(_master.body.velocity.length / 3 * 0.95);
         if(_loc4_ == 0)
         {
            _loc4_ = 10;
         }
         var _loc3_:Number = _loc2_.length;
         var _loc5_:Vector2D = _loc2_;
         _loc5_ = _loc5_.multiply(0.1);
         if(_loc5_.length > _loc3_)
         {
            _loc5_.x = _loc5_.y = 0;
         }
         _skillEntity.bodyPosition.x += _loc5_.x;
         _skillEntity.bodyPosition.y += _loc5_.y;
         if(_effect1_3 && _effect1_3.deleted == false)
         {
            _effect1_3.bodyPosition.x = _skillEntity.bodyPosition.x;
            _effect1_3.bodyPosition.y = _skillEntity.bodyPosition.y;
         }
      }
      
      private function getNowTargetPos(param1:Entity) : Vector2D
      {
         var _loc2_:Vector2D = param1.position.clone();
         _loc2_.x += param1.direction * RoleConfigVO(ManEntity(param1).manConfigVo).targetCenter.x;
         _loc2_.y -= RoleConfigVO(ManEntity(param1).manConfigVo).targetCenter.y;
         return _loc2_;
      }
   }
}

