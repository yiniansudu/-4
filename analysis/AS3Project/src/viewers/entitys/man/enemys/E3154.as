package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3154 extends MonsterEntity
   {
      
      private var _effect3_2:SkillEntity;
      
      private var _effect3_1:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3154()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect3_1 && _effect3_1.deleted == false)
         {
            this.bodyPosition.x = _effect3_1.bodyPosition.x;
         }
         if(_effect3_2 && _effect3_2.deleted)
         {
            if(currentActionState == 73)
            {
            }
            toIdle();
            _effect3_2 = null;
         }
         super.advanceTime(param1);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         var _loc1_:SkillConfigVO = skillConfigVo;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect3_1")
         {
            _effect3_1 = _loc14_;
            _effect3_1.body.shapes.at(0).filter.collisionGroup = 128;
         }
         return _loc14_;
      }
      
      private function addeff3_2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo3.subs[0];
         _effect3_2 = addSKillEntity("effect3_2",_loc1_,this.position.clone(),false,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         var _loc5_:SkillConfigVO = skillConfigVo;
         var _loc1_:Vector2D = this.position.clone();
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc4_)
         {
            _loc4_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         }
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
         }
         _loc1_.x -= this.direction * 90;
         if(_loc1_.x <= screenRange.x + 50)
         {
            _loc1_.x = screenRange.x + 50;
         }
         else if(_loc1_.x >= screenRange.x + screenRange.width - 50)
         {
            _loc1_.x = screenRange.x + screenRange.width - 50;
         }
         var _loc3_:Vector2D = _loc1_.subtract(this.position);
         _loc5_.shootTime = Math.abs(_loc3_.x) / _loc5_.shootSpeedX * 1000 / 3;
         var _loc2_:Number = 495 + _loc5_.shootTime;
         GameFrame.juggler.delayCall(addeff3_2,_loc2_);
      }
   }
}

