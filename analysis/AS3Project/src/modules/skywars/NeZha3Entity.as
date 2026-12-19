package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.skills.nz2.NZ2Attack1;
   
   public class NeZha3Entity extends SWManEntity
   {
      
      private static const FRAME_RATIO:Array = [30,33,36,39,42];
      
      private var _keyPressFrame:int;
      
      private var attack1_0:SkillEntity;
      
      private var _effect1_1:SkillEntity;
      
      private var effect1_3:SkillEntity;
      
      public function NeZha3Entity()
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
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "attack1_1" || param1 == "attack1_2" || param1 == "attack1_3" || param1 == "attack1_4" || param1 == "attack1_5")
         {
            param10 = NZ2Attack1;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "attack1_0")
         {
            this.attack1_0 = _loc14_;
         }
         else if(param1 == "effect1_1")
         {
            this._effect1_1 = _loc14_;
         }
         else if(param1 == "effect1_3")
         {
            this.effect1_3 = _loc14_;
         }
         return _loc14_;
      }
      
      private function toAtt1() : void
      {
         var _loc1_:SkillConfigVO = null;
         _keyPressFrame = 30;
         if(attack1_0)
         {
            attack1_0.destory();
            attack1_0 = null;
         }
         if(skillConfigVo.subs && skillConfigVo.subs.length > 0)
         {
            _loc1_ = skillConfigVo.subs[0];
         }
         else
         {
            _loc1_ = skillConfigVo.clone();
         }
         _loc1_.param = getparam({
            "x":_loc1_.x,
            "y":_loc1_.y,
            "shootTime":_loc1_.shootTime / 2,
            "shootSpeedX":_loc1_.shootSpeedX,
            "shootFrame":_loc1_.shootFrame,
            "assetLink":_loc1_.assetLink
         },0);
         releaseSkc(_loc1_,true);
      }
      
      private function getparam(param1:Object, param2:Number) : String
      {
         return JSON.stringify([{
            "x":param1.x || 0,
            "y":param1.y || 0,
            "shootFrame":param1.shootFrame || 1,
            "shootTime":param1.shootTime || 1111,
            "collideWallBomb":0,
            "type":"bulletAngle",
            "shootSpeedX":param1.shootSpeedX || 1111,
            "assetLink":param1.assetLink || ["attack1_2"],
            "arrow":1,
            "alone":1,
            "dir":1,
            "angle":param2,
            "layerIndex":-1
         }]);
      }
      
      override public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc5_:SkillConfigVO = skillConfigVo;
         var _loc4_:Number = NaN;
         if(param1 == 41)
         {
            toAtt1();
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
         if(_effect1_1)
         {
            _effect1_1.destory();
            _effect1_1 = null;
         }
      }
      
      private function addEff2_1(param1:int) : void
      {
         var _loc2_:SkillConfigVO = skillConfigVo;
         if(_loc2_.subs && _loc2_.subs.length > 0)
         {
            _loc2_ = _loc2_.subs[0];
         }
         releaseSkc(_loc2_,true);
      }
      
      override protected function getSkillControl(param1:String) : Class
      {
         if(currentActionState == 71)
         {
         }
         return super.getSkillControl(param1);
      }
      
      override public function destory() : void
      {
         super.destory();
         clearEff();
      }
      
      private function clearEff() : void
      {
         if(_effect1_1)
         {
            _effect1_1.destory();
            _effect1_1 = null;
         }
         if(effect1_3)
         {
            effect1_3.destory();
            effect1_3 = null;
         }
      }
      
      override protected function GotoPlay(param1:String) : void
      {
         super.GotoPlay(param1);
      }
   }
}

