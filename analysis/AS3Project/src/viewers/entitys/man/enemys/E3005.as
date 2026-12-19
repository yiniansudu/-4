package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3005 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      public function E3005()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 15)
            {
               addEff2_1();
            }
            if(_effect2_1 && _effect2_1.deleted == false)
            {
               this._body.position.x = _effect2_1.position.x;
            }
            if(_effect2_1 && _effect2_1.deleted && !_effect2_2)
            {
               updateDisplay();
               addEff2_2();
            }
            else if(_effect2_2 && _effect2_2.deleted)
            {
               toIdle();
            }
         }
      }
      
      private function addEff2_2() : void
      {
         var _loc1_:SkillConfigVO = skillConfigVo.clone();
         _loc1_.shootFrame = -1;
         _loc1_.shootTime = -1;
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,this.position,false,this.userVo.campId);
      }
      
      private function addEff2_1() : void
      {
         if(_effect2_1)
         {
            return;
         }
         var _loc3_:SkillConfigVO = skillConfigVo.clone();
         _loc3_.shootFrame = 0;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc4_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc2_)
         {
            _loc4_ = _loc2_.position.clone();
         }
         var _loc1_:Vector2D = this.position.subtract(_loc4_);
         _loc3_.shootSpeedX = Math.abs(_loc1_.x) / (_loc3_.shootTime / 1000) / 3;
         _effect2_1 = addSKillEntity("effect2_1",_loc3_,this.position,true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         if(_effect2_2)
         {
            BattleModelManager.getIns().removeEntityByUid(_effect2_2.Id,false);
            _effect2_2.destory();
         }
         _effect2_2 = null;
         super.skill2();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
   }
}

