package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3092 extends MonsterEntity
   {
      
      private var _effect4_1:SkillEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff1_1:SkillEntity;
      
      private var _eff1_2:SkillEntity;
      
      private var _eff2_2:SkillEntity;
      
      private var _eff3_1:SkillEntity;
      
      public function E3092()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_nowAnimation && _actionState == 71)
         {
            if(_nowAnimation.currentFrame >= 30)
            {
               addeff11();
            }
            if(_nowAnimation.currentFrame >= 34)
            {
               addeff12();
            }
         }
         else if(_nowAnimation && _actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 31)
            {
               addeff22();
            }
         }
         else if(_nowAnimation && _actionState == 73)
         {
            if(_nowAnimation.currentFrame >= 12)
            {
               addeff3();
            }
         }
         if(_eff3_1 && _eff3_1.deleted == false)
         {
            this.bodyPosition.x = _eff3_1.position.x;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         _eff1_1 = null;
         _eff1_2 = null;
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(_eff2_2)
         {
            BattleModelManager.getIns().removeEntityByUid(_eff2_2.Id,true);
         }
         _eff2_2 = null;
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         if(_eff3_1)
         {
            BattleModelManager.getIns().removeEntityByUid(_eff3_1.Id,true);
         }
         _eff3_1 = null;
         super.skill3();
      }
      
      private function addeff11() : void
      {
         if(_eff1_1)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.skillConfigVo;
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += 73;
         _eff1_1 = addSKillEntity("effect1_1",_loc1_,_loc2_,false,this.userVo.campId);
         _loc2_ = this.position.clone();
         _loc2_.x += -73;
         _eff1_1 = addSKillEntity("effect1_1",_loc1_,_loc2_,false,this.userVo.campId);
      }
      
      private function addeff12() : void
      {
         if(_eff1_2)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.skillConfigVo;
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += 205;
         _eff1_2 = addSKillEntity("effect1_1",_loc1_,_loc2_,false,this.userVo.campId);
         _loc2_ = this.position.clone();
         _loc2_.x += -205;
         _eff1_2 = addSKillEntity("effect1_1",_loc1_,_loc2_,false,this.userVo.campId);
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         if(_eff2_2)
         {
            _eff2_2.destory();
         }
         _eff2_2 = null;
      }
      
      private function addeff22() : void
      {
         var _loc3_:int = 0;
         if(_eff2_2)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo2;
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.x = _loc4_.x + direction * 397;
         _loc4_.y += -367;
         _eff2_2 = addSKillEntity("effect2_2",_loc2_,_loc4_,true,0);
         var _loc1_:Array = [415,306,245,475,361,581,529];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addeff21,_loc3_ * 99,_loc1_[_loc3_]);
            _loc3_++;
         }
      }
      
      private function addeff21(param1:int) : void
      {
         var _loc2_:SkillConfigVO = _skillConfigVo2;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += direction * param1;
         addSKillEntity("effect2_1",_loc2_,_loc3_,false,this.userVo.campId);
      }
      
      private function addeff3() : void
      {
         if(_eff3_1)
         {
            return;
         }
         var _loc1_:SkillConfigVO = this.skillConfigVo;
         _loc1_.back = true;
         var _loc2_:Vector2D = this.position.clone();
         _eff3_1 = addSKillEntity("effect3_1",_loc1_,_loc2_,true,this.userVo.campId);
      }
   }
}

