package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3311 extends MonsterEntity
   {
      
      private var _followed:Boolean;
      
      private var _totalFollowDamage:int = 0;
      
      private var _hurtMan:PlayerEntity;
      
      private var _totalFollowTime:int = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _eff1:SkillEntity;
      
      public function E3311()
      {
         super();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2);
         if(_followed == false)
         {
            if(this._body)
            {
               this.body.velocity.setxy(0,0);
               this.body.gravMass = 0;
            }
            _hurtMan = param1;
            _followed = true;
            isReadyCanAI = false;
            this.setLayerIndex(110);
            BattleMap.Ins.swapManLayerChild();
            toAttack(71);
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:int = currentActionState;
         super.onAnimationPlayComplete();
         if(_loc1_ == 71)
         {
            toAttack(71);
         }
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
         if(_onGround && !_followed)
         {
            this._body.velocity.y = -200;
         }
      }
      
      override protected function standInFloor(param1:Body, param2:Body) : void
      {
         super.standInFloor(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_followed)
         {
            if(_eff1)
            {
               _eff1.destory();
               _eff1 = null;
            }
            if(_hurtMan)
            {
               this.updateDirection(_hurtMan.direction);
               this.bodyPosition.setxy(_hurtMan.position.x - _hurtMan.direction * 50,_hurtMan.position.y - 100);
            }
            _totalFollowTime += param1;
            if(_hurtMan && _hurtMan.isDie)
            {
               _hurtMan = null;
               this.goToDie();
            }
         }
         else if(_eff1 && _eff1.deleted == false)
         {
            _eff1.bodyPosition.setxy(this.position.x,this.position.y);
         }
         super.advanceTime(param1);
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = this.userVo.configVo.skills[ActionState.getName(71)];
            _skillConfigVo1 = _skillConfigVo1.clone();
            _skillConfigVo1.shootTime = 3600000;
            _skillConfigVo1.shootSpeedX = _skillConfigVo1.shootSpeedY = 0;
         }
         addEff1();
      }
      
      private function addEff1() : void
      {
         _eff1 = addSKillEntity("effect1",_skillConfigVo1,this.position.clone(),true,this.userVo.campId);
         _eff1.display.visible = false;
      }
   }
}

