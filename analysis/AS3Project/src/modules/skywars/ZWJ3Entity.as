package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class ZWJ3Entity extends SWManEntity
   {
      
      private var _keyPressFrame:int;
      
      public function ZWJ3Entity()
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
         var _loc2_:SkillConfigVO = skillConfigVo;
         _loc2_.shootFrame = 1;
         _loc2_.suckBloodFactor = param1 / 40;
         _loc2_.backLashFactor = param1 / 40;
         RelaseSkill(71,this.position.clone(),Vector2D.right);
      }
      
      override protected function getSkillControl(param1:String) : Class
      {
         if(currentActionState == 71)
         {
            return ZWJSkill1Control;
         }
         return super.getSkillControl(param1);
      }
   }
}

