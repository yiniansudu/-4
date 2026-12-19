package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.skills.nz1.NeZha1Skill3;
   import viewers.entitys.man.skills.nz1.NeZha1Skill4;
   
   public class E4166 extends MonsterEntity
   {
      
      private var _effect1SkyNum:int;
      
      private var _skill3:NeZha1Skill3;
      
      private var skill3Cfg:Object;
      
      private var skill4Cfg:Object;
      
      private var skill5Cfg:Object;
      
      private var isOpenSkill4:Boolean;
      
      private var powerNum:int;
      
      private var _skill4Time:int;
      
      private var isShowSkill4:Boolean;
      
      private var effect4_1:NeZha1Skill4;
      
      private var _effect1_3:SkillEntity;
      
      private var _isReleaseeffect1_4:Boolean;
      
      public function E4166()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill3Cfg = this.userVo.configVo.param2.skill3;
               this.skill4Cfg = this.userVo.configVo.param2.skill4;
               this.skill5Cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!skill3Cfg)
         {
            skill3Cfg = {
               "w":500,
               "h":50,
               "persAng":2 * 3.141592653589793,
               "offset":[0,-50]
            };
         }
         if(!skill5Cfg)
         {
            skill5Cfg = {"powerMax":100};
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = null;
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 711)
         {
            _loc1_ = 71;
            return getSkillConfigVo(_loc1_).subs[0];
         }
         if(_actionState == 721)
         {
            _loc1_ = 72;
            _loc2_ = _manConfigVo.skills[ActionState.getName(_loc1_)];
            return _loc2_.subs[0];
         }
         if(_actionState == 751)
         {
            _loc1_ = 75;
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
         else if(param1 == 721)
         {
            param1 = 72;
         }
         else if(param1 == 751)
         {
            param1 = 75;
         }
         return super.getMp(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(currentActionState != 71)
         {
            if(_onGround)
            {
               _effect1SkyNum = 0;
               if(currentActionState == 711)
               {
                  if(_nowAnimation.currentFrame < 20 && _nowAnimation.currentFrame > 5)
                  {
                     _nowAnimation.gotoFrame(21);
                     if(_effect1_3)
                     {
                        _effect1_3.destory();
                        _effect1_3 = null;
                     }
                  }
               }
            }
            if(currentActionState == 711)
            {
               if(_nowAnimation.currentFrame > 20)
               {
                  _releaseeffect1_4(skillConfigVo.subs[0]);
               }
            }
         }
         if(_skill3)
         {
            _skill3.advanceTime(param1);
         }
         if(effect4_1)
         {
            effect4_1.advanceTime(param1);
         }
         if(isOpenSkill4)
         {
            _skill4Time += param1;
            if(_skill4Time >= 1000)
            {
               _skill4Time -= 1000;
            }
         }
      }
      
      private function _releaseeffect1_4(param1:SkillConfigVO) : void
      {
         if(_isReleaseeffect1_4)
         {
            return;
         }
         _isReleaseeffect1_4 = true;
         addSKillEntity(param1.assetLink[0],param1,this.position.clone(),false,this.userVo.campId);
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
         else if(_loc3_ == 74)
         {
            if(effect4_1 && effect4_1.getCanAddPower())
            {
               effect4_1.setCanAddPower(false);
               return;
            }
         }
         super.onKeyDown(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect3_1")
         {
            if(!_skill3)
            {
               _skill3 = new NeZha1Skill3(this,getSkillConfigVo(73),new Point(skill3Cfg.offset[0],skill3Cfg.offset[1]),skill3Cfg.w,skill3Cfg.h,skill3Cfg.persAng);
            }
            _skill3.addSkillEntity(_loc14_,this.direction);
         }
         else if(param1 == "effect1_3")
         {
            _effect1_3 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function toSkill(param1:int) : void
      {
         var _loc2_:Boolean = false;
         if(param1 == 71)
         {
            _loc2_ = getKeydirs(21);
            if(_loc2_ && !_onGround)
            {
               param1 = 711;
               _isReleaseeffect1_4 = false;
            }
         }
         else if(param1 == 72)
         {
            if(skill2Awake1)
            {
               param1 = 721;
            }
         }
         else if(param1 == 75)
         {
            if(this.userVo.getPower() >= this.skill5Cfg.powerMax)
            {
               param1 = 751;
            }
         }
         super.toSkill(param1);
         if(currentActionState == 751)
         {
            _powerAddHis = {};
            this.userVo.addPower(-10000);
         }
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
      
      override protected function skill3() : void
      {
         super.skill3();
         if(_skill3)
         {
            _skill3.destroy();
            _skill3 = null;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!effect4_1)
         {
            effect4_1 = new NeZha1Skill4(this,this.skill4Cfg);
         }
         effect4_1.setCanAddPower(true,true);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      public function get isSkill4Open() : Boolean
      {
         if(effect4_1)
         {
            return effect4_1.getCanAddPower();
         }
         return false;
      }
      
      public function get skill5PowerPercent() : Number
      {
         var _loc1_:Number = Number(this.skill5Cfg.powerMax);
         return Math.min(this.userVo.getPower() / _loc1_,1);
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
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
         super.getWingTexture(param1,param2);
         if(param2 && _wingEntity)
         {
            param2.addChildAt(_wingEntity.display,0);
            if(BitmapSprite(param2))
            {
               BitmapSprite(param2).addWing(_wingEntity);
               _wingEntity.advanceTime(this.direction,BitmapSprite(param2));
            }
         }
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 711 || _actionState == 721 || _actionState == 751)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(currentActionState == 75 || currentActionState == 751)
         {
            return true;
         }
         if(currentActionState == 41 || currentActionState == 42 || currentActionState == 43 || currentActionState == 44)
         {
            return true;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override protected function getonKeyDirNoDirect() : Boolean
      {
         if(currentActionState == 75)
         {
            return _nowAnimation.currentFrame < 23 || _nowAnimation.currentFrame > 30;
         }
         if(currentActionState == 751)
         {
            return _nowAnimation.currentFrame < 25 || _nowAnimation.currentFrame > 33;
         }
         if(currentActionState == 41 || currentActionState == 42 || currentActionState == 43 || currentActionState == 44)
         {
            return true;
         }
         return super.getonKeyDirNoDirect();
      }
      
      override protected function updateDirectionInAttacking(param1:int) : void
      {
         super.updateDirectionInAttacking(param1);
         if(!getonKeyDirNoDirect())
         {
            updateDirection(param1);
         }
      }
      
      override public function toDie() : void
      {
         super.toDie();
      }
      
      public function get skill2Awake1() : Boolean
      {
         return getSkillConfigVo(72).id == 1113120;
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_skill3)
         {
            _skill3.destroy();
         }
         _skill3 = null;
         if(effect4_1)
         {
            effect4_1.destroy();
         }
         effect4_1 = null;
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function getIsSameSkillByAc(param1:int, param2:int) : Boolean
      {
         if(param1 == 751 && param2 == 75)
         {
            return true;
         }
         return super.getIsSameSkillByAc(param1,param2);
      }
   }
}

