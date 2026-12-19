package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class Ytu3Entity extends SWManEntity
   {
      
      private static const FRAME_RATIO:Array = [30,33,36,39,42];
      
      private var _keyPressFrame:int;
      
      public function Ytu3Entity()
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
         var _loc9_:int = 0;
         var _loc4_:Vector2D = null;
         var _loc8_:SkillConfigVO = skillConfigVo;
         var _loc7_:Number = NaN;
         if(param1 == 41)
         {
            _loc8_.arrow = 1;
         }
         if(_loc8_.arrow > 0)
         {
            _loc5_ = (_loc8_.arrow - 1) * _loc8_.arrowDisAngle;
            _loc6_ = -_loc5_ / 2;
            _loc9_ = 0;
            while(_loc9_ < _loc8_.arrow)
            {
               _loc4_ = param3.clone();
               _loc4_.angle = _loc4_.angle + _loc6_ / 180 * 3.141592653589793;
               addSkillEntity(_loc8_,param2,_loc4_,null,_loc7_);
               _loc6_ += _loc8_.arrowDisAngle;
               _loc7_ = 495;
               if(_currentAttackIndex > 41)
               {
                  _loc7_ = 231;
               }
               _loc9_++;
            }
         }
         else
         {
            addSkillEntity(_loc8_,param2,param3,null);
         }
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_actionState == 41)
         {
            param1 = int(FRAME_RATIO[_currentAttackIndex - 41]);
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
         var _loc1_:Number = 44;
         if(nowAnimation.currentFrame < _loc1_)
         {
            toIdle();
         }
         else if(nowAnimation.currentFrame > _loc1_)
         {
            nowAnimation.gotoFrame(150);
            addEff2_1(_keyPressFrame);
         }
      }
      
      private function addEff2_1(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = skillConfigVo;
         _loc2_.shootFrame = 1;
         _loc2_.suckBloodFactor = param1 / 70;
         _loc2_.backLashFactor = param1 / 70;
         if(_loc2_.subs && _loc2_.subs.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.subs.length)
            {
               _loc2_.subs[_loc3_].suckBloodFactor = param1 / 70;
               _loc2_.subs[_loc3_].backLashFactor = param1 / 70;
               _loc3_++;
            }
         }
         RelaseSkill(71,this.position.clone(),Vector2D.right);
      }
      
      override protected function getSkillControl(param1:String) : Class
      {
         if(currentActionState == 71)
         {
            return YtuSkillControl;
         }
         return super.getSkillControl(param1);
      }
   }
}

