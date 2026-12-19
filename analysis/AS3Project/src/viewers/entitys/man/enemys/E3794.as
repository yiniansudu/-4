package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3794 extends MonsterEntity
   {
      
      private var _delayCall:DelayedCall;
      
      public function E3794()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         this._armature.getBone("monsterHead").visible = false;
         this._armature.getBone("effectHead").visible = false;
      }
      
      public function bossComIn(param1:Boolean) : void
      {
         this._armature.getBone("monsterHead").visible = param1;
         this._armature.getBone("effectHead").visible = param1;
      }
      
      override public function setToDie() : void
      {
         this.Enabled = false;
         if(_delayCall)
         {
            return;
         }
         this.armature.animation.gotoAndPlay("dead1");
         _actionState = 0;
         var _loc1_:Number = 5000;
         if(this.userVo.configVo.param2)
         {
            _loc1_ = Number(this.userVo.configVo.param2.reAppearCD);
         }
         this._armature.getBone("monsterHead").visible = false;
         this._armature.getBone("effectHead").visible = false;
         _delayCall = GameFrame.juggler.delayCall(this.reAppear,_loc1_);
      }
      
      private function reAppear() : void
      {
         _delayCall = null;
         this.userVo.isCanNotSubtractHp = false;
         this.userVo.canAddHp = true;
         this.userVo.isDie = false;
         this.userVo.setHP(this.userVo.hpMax);
         clearStiff();
         isReadyCanAI = false;
         _isAttack = false;
         this.Enabled = true;
         this.onNormalTextureReady();
      }
   }
}

