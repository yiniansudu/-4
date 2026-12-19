package viewers.entitys.man
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.skills.SkillControl;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.skills.yt2.Skill4;
   
   public class Ytu2Entity extends RoleEntity
   {
      
      private var _skill4:Skill4;
      
      private var _effect1SkyNum:int;
      
      public function Ytu2Entity()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = userVo.keyBoard.getActionByKey(param1);
         if(_loc3_ == 71)
         {
            if(_effect1SkyNum > 1)
            {
               _loc2_ = getKeydirs(21);
               if(!_loc2_)
               {
                  return;
               }
            }
         }
         super.onKeyDown(param1);
      }
      
      override public function get canManipulate() : Boolean
      {
         if(currentActionState == 71)
         {
            SimpleTextLog.getIns().log2("_nowAnimation.currentFrame=" + _nowAnimation.currentFrame);
         }
         if(currentActionState == 71 && _nowAnimation && _nowAnimation.currentFrame >= 17)
         {
            return true;
         }
         return super.canManipulate;
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(currentActionState == 71 && _nowAnimation && _nowAnimation.currentFrame >= 17)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      override public function skill(param1:int) : void
      {
         if(param1 == currentActionState && currentActionState == 71)
         {
            toIdle();
         }
         super.skill(param1);
      }
      
      override protected function toSkill(param1:int) : void
      {
         var _loc2_:Boolean = false;
         if(param1 == 71)
         {
            _loc2_ = getKeydirs(21);
            if(_loc2_)
            {
               param1 = 711;
            }
         }
         super.toSkill(param1);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 711)
         {
            _loc1_ = 71;
            return getSkillConfigVo(_loc1_).subs[0];
         }
         return super.skillConfigVo;
      }
      
      override protected function getMp(param1:int) : int
      {
         if(param1 == 711)
         {
            param1 = 71;
         }
         return super.getMp(param1);
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 711)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(onGround == false)
         {
            resetFloor();
         }
         _effect1SkyNum = _effect1SkyNum + 1;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(_skill4)
         {
            _skill4.destroy();
            _skill4 = null;
         }
         _skill4 = new Skill4(this);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:SkillControl = null;
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_skill4)
         {
            _skill4.advanceTime(param1);
         }
         if(currentActionState != 71)
         {
            if(_onGround)
            {
               _effect1SkyNum = 0;
               if(currentActionState == 711)
               {
                  if(_nowAnimation.currentFrame < 9)
                  {
                     _loc2_ = 10 - _nowAnimation.currentFrame;
                     _nowAnimation.gotoFrame(10);
                     this.skillControls;
                     _loc4_ = 0;
                     while(_loc4_ < this.skillControls.length)
                     {
                        _loc3_ = this.skillControls[_loc4_];
                        if(_loc3_ && _loc3_.getCurrManActionState() == this.currentActionState)
                        {
                           _loc3_.forward(_loc2_);
                        }
                        _loc4_++;
                     }
                  }
               }
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Entity = null;
         if(param1 == "effect4_2" || param1 == "effect4_3")
         {
            _loc15_ = _skill4.getTarget();
            if(_loc15_)
            {
               param3.setXY(_loc15_.position.x,_loc15_.position.y);
            }
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect4_2" || param1 == "effect4_3")
         {
            _skill4.addSKillEntity(_loc14_);
         }
         return _loc14_;
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(skill5Awake2 && currentActionState == 75)
         {
            return true;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override protected function getonKeyDirNoDirect() : Boolean
      {
         if(skill5Awake2 && currentActionState == 75)
         {
            return false;
         }
         return super.getonKeyDirNoDirect();
      }
      
      override public function toDie() : void
      {
         super.toDie();
         if(_skill4)
         {
            _skill4.destroy();
            _skill4 = null;
         }
      }
      
      private function getKeydirs(param1:uint) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:int = userVo.keyBoard.getKeyCodeByAction(param1);
         if(_loc3_ > 0)
         {
            _loc2_ = keyboard.getKeyName(_loc3_);
            if(_loc2_ && keyboard.justPressed(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      override protected function updateKeyVelocity(param1:Vec2) : void
      {
         super.updateKeyVelocity(param1);
         if(_moveKeyPressed && currentActionState == 75 && param1.x != 0)
         {
            updateDirection(keyControl.directionLR);
         }
      }
      
      public function get skill5Awake2() : Boolean
      {
         return getSkillConfigVo(75).id == 1112250;
      }
   }
}

