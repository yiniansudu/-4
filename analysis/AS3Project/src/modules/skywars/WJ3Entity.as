package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   
   public class WJ3Entity extends SWManEntity
   {
      
      private static const ArrOffsetRoation:Array = [0,-30,30,-15,15];
      
      private var _keyPressFrame:int;
      
      private var _eff1Speed:Number;
      
      public function WJ3Entity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 71)
         {
            if(nowAnimation && nowAnimation.currentFrame > 44)
            {
               _buff_ba_ti2 = true;
            }
            if(nowAnimation && nowAnimation.currentFrame > 149 && _keyPressFrame == 0)
            {
               toEffect11();
            }
         }
      }
      
      override public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc10_:int = 0;
         var _loc8_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc7_:SkillConfigVO = skillConfigVo;
         var _loc9_:Number = NaN;
         if(currentActionState == 41)
         {
            _loc7_.arrow = _currentAttackIndex - 41 + 1;
         }
         if(_loc7_.arrow > 0)
         {
            _loc5_ = (_loc7_.arrow - 1) * _loc7_.arrowDisAngle;
            _loc6_ = -_loc5_ / 2;
            _loc10_ = 0;
            while(_loc10_ < _loc7_.arrow)
            {
               _loc8_ = _loc7_.clone();
               _loc4_ = param3.clone();
               _loc4_.angle = _loc4_.angle + ArrOffsetRoation[_loc10_] / 180 * 3.141592653589793;
               addSkillEntity(_loc8_,param2,_loc4_,null);
               _loc6_ += _loc8_.arrowDisAngle;
               _loc10_++;
            }
         }
         else
         {
            addSkillEntity(_loc7_,param2,param3,null);
         }
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_actionState == 41)
         {
         }
         super.updateAnimation(param1);
      }
      
      override protected function onKeyUp(param1:uint) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         super.onKeyUp(param1);
         if(currentActionState == 71)
         {
            if(userVo)
            {
               _loc3_ = userVo.keyBoard.getKeyCodeByAction(71);
            }
            if(_loc3_ > 0)
            {
               _loc2_ = keyboard.getKeyName(_loc3_);
               if(keyboard.justReleased(_loc2_))
               {
                  toEffect11();
               }
            }
         }
      }
      
      override protected function skill1() : void
      {
         _keyPressFrame = 0;
         getSkillConfigVo(71).shootFrame = -1;
         super.skill1();
      }
      
      private function toEffect11() : void
      {
         _buff_ba_ti2 = false;
         if(_keyPressFrame != 0)
         {
            return;
         }
         _keyPressFrame = nowAnimation.currentFrame;
         var _loc1_:Number = 45;
         if(nowAnimation.currentFrame < _loc1_)
         {
            toIdle();
         }
         else if(nowAnimation.currentFrame > _loc1_)
         {
            nowAnimation.gotoFrame(150);
            addEff1_1(_keyPressFrame);
         }
      }
      
      private function addEff1_1(param1:int) : void
      {
         var _loc3_:* = null;
         var _loc6_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc5_:SkillConfigVO = skillConfigVo.clone();
         _loc5_.shootFrame = 1;
         if(isNaN(_eff1Speed))
         {
            _eff1Speed = _loc5_.shootSpeedX;
         }
         _loc5_.shootSpeedX = 0;
         _loc5_.suckBloodFactor = param1 / 200;
         _loc5_.backLashFactor = param1 / 200;
         var _loc7_:Vector2D = this.position.clone();
         addSkillEntity(_loc5_,_loc7_,Vector2D.right,null);
         var _loc4_:Number = NaN;
         _loc4_ = 0;
         _loc6_ = 0;
         while(_loc6_ < 20)
         {
            _loc5_ = skillConfigVo.clone();
            _loc5_.shootFrame = 0;
            _loc5_.assetLink = ["attack1_1"];
            _loc5_.y = BattleModelManager.getIns().getRandom() > 0.5 ? 1 : -1;
            _loc5_.y *= BattleModelManager.getIns().getRandom() * 50;
            _loc5_.shootSpeedX = _eff1Speed;
            _loc5_.suckBloodFactor = param1 / 200;
            _loc5_.backLashFactor = param1 / 200;
            _loc2_ = Vector2D.right;
            addSkillEntity(_loc5_,_loc7_,_loc2_,null,_loc4_);
            _loc4_ += 200;
            _loc6_++;
         }
      }
   }
}

