package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   
   public class TS3Entity extends SWManEntity
   {
      
      private static const FRAME_RATIO:Array = [30,36,45,51,60];
      
      private var _keyPressFrame:int;
      
      public function TS3Entity()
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
         var _loc7_:SkillConfigVO = null;
         var _loc6_:Entity = null;
         var _loc5_:Array = null;
         var _loc4_:Vector2D = null;
         if(param1 == 41)
         {
            _loc7_ = skillConfigVo;
            _loc5_ = BattleModelManager.getIns().getManInNearViewByY(this,[3013,3027]);
            if(_loc5_.length > 0)
            {
               _loc6_ = _loc5_[0];
               _loc4_ = _loc6_.position.clone();
               _loc4_.y = _loc4_.y - 20;
               param3 = _loc4_.subtract(this.position);
            }
         }
         super.RelaseSkill(param1,param2,param3);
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
         var _loc1_:Number = 49;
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
         var _loc2_:SkillConfigVO = skillConfigVo;
         _loc2_.circleSize = 300;
         _loc2_.shootFrame = 1;
         _loc2_.suckBloodFactor = param1 / 30;
         _loc2_.backLashFactor = param1 / 30;
         RelaseSkill(71,this.position.clone(),Vector2D.right);
      }
      
      override protected function getSKillMask() : int
      {
         if(currentActionState == 71)
         {
            return this.userVo.campId == 1 ? 0x80 | 0x0800 | 0x100000 : 1 | 0x0800 | 0x080000;
         }
         return this.userVo.campId == 1 ? 0x80 | 0x0800 : 1 | 0x0800;
      }
      
      override protected function getSkillControl(param1:String) : Class
      {
         if(currentActionState == 71)
         {
            return XISkillControl;
         }
         return getDefaultSkillControl();
      }
   }
}

