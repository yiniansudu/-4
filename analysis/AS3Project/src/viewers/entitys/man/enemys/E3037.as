package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3037 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_1BodyPos:Vec2;
      
      private var _attack1_2:SkillEntity;
      
      public function E3037()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.advanceTime(param1);
         if(_effect2_1 && _actionState == 41)
         {
            if(_effect2_1.deleted)
            {
               _loc2_ = skillConfigVo.clone();
               _loc2_.shootTime = 0;
               _loc2_.shootThrough = 1;
               _attack1_2 = addSKillEntity("attack1_2",_loc2_,this.position.clone(),false,this.userVo.campId);
               _effect2_1 = null;
            }
            else
            {
               this.bodyPosition.x = _effect2_1.bodyPosition.x;
            }
         }
         if(_attack1_2)
         {
            if(_attack1_2.deleted)
            {
               if(_effect2_1)
               {
                  _effect2_1.destory();
               }
               _effect2_1 = null;
               toIdle();
               _attack1_2 = null;
            }
         }
      }
      
      override protected function onHurt() : void
      {
         if(_attack1_2)
         {
            _attack1_2.destory();
            _attack1_2 = null;
         }
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         super.onHurt();
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(_actionState == 41)
         {
            if(param1.config.type == 17 || param1.config.type == 171)
            {
               return;
            }
         }
         super.addBuff(param1,param2);
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Vector2D = null;
         var _loc16_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         if(param1 == "arrow1")
         {
            _loc14_ = this.position.clone();
            _loc16_ = this.userVo.getHatredEntity();
            if(!_loc16_)
            {
               _loc16_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            }
            if(_loc16_)
            {
               _loc14_ = _loc16_.position.clone();
            }
            _loc14_.x -= this.direction * 90;
            _loc15_ = _loc14_.subtract(this.position);
            param2.shootTime = Math.abs(_loc15_.x) / param2.shootSpeedX * 1000 / 3;
            _effect2_1 = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
            return _effect2_1;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
   }
}

