package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3225 extends MonsterEntity
   {
      
      private var _followed:Boolean;
      
      private var _totalFollowDamage:int = 0;
      
      private var _hurtMan:PlayerEntity;
      
      private var _totalFollowTime:int = 0;
      
      public function E3225()
      {
         super();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:Vector2D = null;
         super.attacked(param1,param2);
         if(_followed && (isDie == false && deleted == false))
         {
            _totalFollowDamage += param2;
            if(_totalFollowDamage >= 10000 || _totalFollowTime >= 10000)
            {
               _followed = false;
               _loc4_ = new Vector2D(this._hurtMan.position.x - this._hurtMan.direction * 200,0);
               if(_loc4_.x < 50)
               {
                  _loc4_.x = this._hurtMan.position.x + this._hurtMan.direction * 200;
               }
               else if(_loc4_.x > this.screenRange.x + this.screenRange.width - 50)
               {
                  _loc4_.x = this._hurtMan.position.x + this._hurtMan.direction * 200;
               }
               this.bodyPosition.x = _loc4_.x;
               isReadyCanAI = true;
               return;
            }
         }
         if(_followed == false && currentActionState == 72)
         {
            _hurtMan = param1;
            _followed = true;
            _totalFollowDamage = 0;
            isReadyCanAI = false;
            _totalFollowTime = 0;
            this.setLayerIndex(110);
            BattleMap.Ins.swapManLayerChild();
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:int = currentActionState;
         super.onAnimationPlayComplete();
         if(_loc1_ == 72 && _followed)
         {
            toAttack(72);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_followed)
         {
            this.updateDirection(_hurtMan.direction);
            this.bodyPosition.setxy(_hurtMan.position.x - _hurtMan.direction * 70,_hurtMan.position.y - 100);
            _totalFollowTime += param1;
         }
         super.advanceTime(param1);
      }
   }
}

