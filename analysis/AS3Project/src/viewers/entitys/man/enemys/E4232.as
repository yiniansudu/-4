package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.objects.AnimationData;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4232 extends MonsterEntity
   {
      
      private var _isdieSkill:Boolean;
      
      public function E4232()
      {
         super();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override public function canCollide() : Boolean
      {
         if(this._isdieSkill)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function toDie() : void
      {
         var _loc2_:Vector.<AnimationData> = undefined;
         var _loc3_:int = 0;
         var _loc1_:Number = NaN;
         if(!_isdieSkill)
         {
            _isdieSkill = true;
            this.idle();
            BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
            this.userVo.canNotAddBuff = true;
            this.userVo.isWuDi = true;
            this.toSkill(101);
            EventManager.emit("evt_release_skill");
            _loc2_ = this._armature.animation.animationDataList;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_].name == "dieskill")
               {
                  _loc1_ = _loc2_[_loc3_].duration;
                  GameFrame.juggler.delayCall(__sss,_loc1_);
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(this._isdieSkill)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      private function __sss() : void
      {
         if(_isdieSkill)
         {
            super.toDie();
            if(this.display)
            {
               this.display.visible = false;
            }
         }
      }
      
      override protected function onDieAfterVel() : void
      {
      }
   }
}

