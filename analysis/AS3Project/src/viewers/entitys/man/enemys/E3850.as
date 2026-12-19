package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.constants.ManType;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3850 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      public function E3850()
      {
         super();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         var _loc1_:Number = 10000;
         if(this.userVo.configVo.param2 && this.userVo.configVo.param2.lifeTime)
         {
            _loc1_ = Number(this.userVo.configVo.param2.lifeTime);
            this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
            this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
            this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
         }
         this.setLifeTime(_loc1_);
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
         if(this._parent)
         {
            this._parent.userVo.updateHP(param1,false);
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.roleDmgRatio;
         }
         else if(_attackUserVo && _attackUserVo.type == ManType.HORSE)
         {
            _loc4_ *= this.horseRatio;
         }
         return _loc4_;
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 100)
         {
            this.destory();
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

