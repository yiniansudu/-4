package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3179 extends MonsterEntity
   {
      
      private var _effect5_1:SkillEntity;
      
      private var _effect5_2:SkillEntity;
      
      public function E3179()
      {
         super();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _nowAnimation.loop = true;
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         if(_effect5_1)
         {
            _effect5_1.destory();
         }
         if(_effect5_2)
         {
            _effect5_2.destory();
         }
         _effect5_1 = null;
         _effect5_2 = null;
      }
      
      override protected function onMoveEnd() : void
      {
         if(_actionState != 75)
         {
            super.onMoveEnd();
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 75)
         {
            if(_nowAnimation.currentFrame >= 5)
            {
               addEff5_1();
            }
            if(_effect5_1 && _effect5_1.deleted)
            {
               addEff5_2();
            }
            if(_effect5_2 && _effect5_2.deleted)
            {
               toIdle();
            }
         }
      }
      
      override public function toIdle() : void
      {
         if(_effect5_2 && _effect5_2.deleted == false)
         {
            return;
         }
         super.toIdle();
      }
      
      override protected function clearShoot() : void
      {
         if(currentActionState == 73)
         {
            return;
         }
         super.clearShoot();
      }
      
      private function addEff5_1() : void
      {
         if(_effect5_1)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo5.subs[0];
         _loc1_ = _loc1_.clone();
         _loc1_.x = 177;
         _loc1_.y = -95;
         _effect5_1 = addSKillEntity("effect5_1",_loc1_,this.position,false,this.userVo.campId);
      }
      
      private function addEff5_2() : void
      {
         if(_effect5_2)
         {
            return;
         }
         this._body.velocity.x = 0;
         var _loc1_:SkillConfigVO = _skillConfigVo5.subs[1];
         _effect5_2 = addSKillEntity("effect51",_loc1_,this.position,false,this.userVo.campId);
      }
   }
}

