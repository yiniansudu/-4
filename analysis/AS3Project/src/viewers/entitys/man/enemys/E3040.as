package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3040 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3040()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect2_1 && _effect2_1.deleted == false)
         {
            this.bodyPosition.x = _effect2_1.position.x;
            updateDisplay();
         }
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 25)
            {
               addeffect2_2();
            }
         }
      }
      
      private function addeffect2_2() : void
      {
         if(_effect2_2)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo.subs[0];
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2 && skillConfigVo)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _effect2_2 = null;
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         var _loc3_:SkillConfigVO = _skillConfigVo2;
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc2_)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:Vector2D = _loc2_.position.subtract(this.position);
         _loc3_.shootSpeedX = Math.abs(_loc1_.x) / (_loc3_.shootTime / 1000) / 3;
         _effect2_1 = addSKillEntity("effect2_1",_loc3_,this.position.clone(),false,this.userVo.campId);
         _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
   }
}

