package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.vo.SkillConfigVO;
   
   public class BaiYuanEntity extends HorseEntity
   {
      
      private var _skill1MaxTimes:Array = [0,466.6666666666667,633.3333333333333,966.6666666666666];
      
      private var _skill1CurrTime:Number = 0;
      
      private var _skill1DownTime:Number = 0;
      
      public function BaiYuanEntity()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         _skill1CurrTime = 0;
         super.skill1();
         this._skill1DownTime = GameFrame.time;
         SimpleTextLog.getIns().log2("set _skill1DownTime=" + _skill1DownTime);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         SimpleTextLog.getIns().log2("onAnimationPlayComplete=" + currentActionState);
         if(_actionState == 71)
         {
            _isAttack = true;
            this.playAni(711,true);
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         if(deleted)
         {
            return;
         }
         if(_actionState == ActionState.GET_UP || currentActionState == 71 || currentActionState == 711)
         {
            return;
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:uint) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         super.onKeyUp(param1);
         SimpleTextLog.getIns().log2("currentActionState=" + currentActionState,"keyCode=" + param1);
         if(currentActionState == 71 || currentActionState == 711)
         {
            SimpleTextLog.getIns().log2("_skill1DownTime=" + _skill1DownTime);
            _skill1CurrTime = GameFrame.time - _skill1DownTime;
            SimpleTextLog.getIns().log2("_skill1CurrTime2=" + _skill1CurrTime);
            if(userVo)
            {
               _loc3_ = userVo.keyBoard.getKeyCodeByAction(71);
            }
            if(_loc3_ > 0)
            {
               _loc2_ = keyboard.getKeyName(_loc3_);
               if(keyboard.justReleased(_loc2_))
               {
                  this.toIdle();
                  skill(712);
               }
            }
         }
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:int = 0;
         if(param1 == 712)
         {
            _loc3_ = _manConfigVo.skills[ActionState.getName(71)];
            _loc2_ = _skill1MaxTimes.length - 1;
            while(_loc2_ >= 0)
            {
               if(this._skill1CurrTime >= _skill1MaxTimes[_loc2_])
               {
                  return _loc3_.subs[_loc2_];
               }
               _loc2_--;
            }
            return _loc3_;
         }
         return super.getSkillConfigVo(param1);
      }
      
      override protected function getMp(param1:int) : int
      {
         return 0;
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(_actionState == 711)
         {
            return false;
         }
         return super.canUpdateKeyVelocity();
      }
   }
}

