package viewers.entitys.horses
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.constants.GroupType;
   import models.managers.BuffModelManager;
   import models.skills.SkillMove;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.skills.YueTu2Skill3;
   import viewers.entitys.man.SkillEntity;
   
   public class YueTu2Entity extends HorseEntity
   {
      
      private static const skill2CanMoveFrames:Array = [[11,25],[47,61],[82,99]];
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skill3:YueTu2Skill3;
      
      public function YueTu2Entity()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 72 && skill2CanMove())
         {
         }
         if(_skill3)
         {
            _skill3.advanceTime(param1);
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect3_2")
         {
            param9 = this.layerIndex + 1;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         var _loc3_:int = 0;
         super.handAnyCollided(param1,param2);
         if(param1.group == "wall" || param1.group == GroupType.WALL2 || param1.group == "ground" || param1.group == "floor")
         {
            if(currentActionState == 61)
            {
               _loc3_ = 0;
               while(_loc3_ < this.skillControls.length)
               {
                  if(this.skillControls[_loc3_] is SkillMove)
                  {
                     this.skillControls[_loc3_].flagDel();
                     try
                     {
                        this.releaseSkc(skillConfigVo.subs[0],true);
                     }
                     catch(error:Error)
                     {
                     }
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      private function skill2CanMove() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < skill2CanMoveFrames.length)
         {
            _loc2_ = skill2CanMoveFrames[_loc3_][0] - 1;
            _loc1_ = skill2CanMoveFrames[_loc3_][1] - 1;
            if(_nowAnimation)
            {
               if(_nowAnimation.currentFrame >= _loc2_ && _nowAnimation.currentFrame <= _loc1_)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(currentActionState == 72 && skill2CanMove())
         {
            return true;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override protected function getonKeyDirNoDirect() : Boolean
      {
         if(currentActionState == 72 && skill2CanMove())
         {
            return false;
         }
         return super.getonKeyDirNoDirect();
      }
      
      override protected function cankey() : Boolean
      {
         if(_actionState == 72 && skill2CanMove())
         {
            return true;
         }
         return super.cankey();
      }
      
      override protected function updateKeyVelocity(param1:Vec2) : void
      {
         super.updateKeyVelocity(param1);
         if(_moveKeyPressed && currentActionState == 72 && param1.x != 0 && skill2CanMove())
         {
            updateDirection(keyControl.directionLR);
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(_skill3)
         {
            _skill3.destroy();
         }
         _skill3 = new YueTu2Skill3(this,new Point(0,-50),getSkillConfigVo(73).subs[0]);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _skillConfigVo4 = skillConfigVo;
         GameFrame.juggler.delayCall(skill4_1,396);
      }
      
      private function skill4_1() : void
      {
         var _loc1_:SkillConfigVO = null;
         var _loc2_:Number = NaN;
         for(var _loc3_:String in _manConfigVo.skills)
         {
            _loc1_ = _manConfigVo.skills[_loc3_];
            if(_loc1_ && _loc3_ != "effect4")
            {
               _loc2_ = _loc1_.cd * (this._skillConfigVo4.skillDefault + this._skillConfigVo4.horseSkillAdd * this._skillConfigVo4.getRealLevel);
               SimpleTextLog.getIns().log2("减cd=" + _loc2_);
               _loc1_.nowCD -= _loc2_;
               if(_loc1_.nowCD <= 0)
               {
                  _loc1_.nowCD = 0;
               }
            }
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_skill3)
         {
            _skill3.destroy();
         }
         _skill3 = null;
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:SkillConfigVO = null;
         super.onCreateUVOAtZhaoHuan(param1);
         if(param1)
         {
            _loc2_ = 0.166667;
            _loc4_ = 1;
            param1.hp = this.userVo.hpMax * _loc2_;
            param1.hpMax = param1.hp;
            param1.atk = this.userVo.allatk * _loc4_;
            param1.critical = this.userVo.allcritical * _loc4_;
            param1.dodge = this.userVo.alldodge * _loc4_;
            param1.hit = this.userVo.allhit * _loc4_;
            param1.phyDef = this.userVo.allphyDef * _loc4_;
            param1.toughness = this.userVo.alltoughness * _loc4_;
            param1.lucky = this.userVo.alllucky * _loc4_;
            param1.guardian = this.userVo.allguardian * _loc4_;
            param1.reHP = this.userVo.allreHP * _loc4_;
            param1.protectedData.build(param1.cloneToObject());
            _loc3_ = this.getSkillConfigVo(756);
            if(_loc3_)
            {
               param1.configVo.skills["effect1"].level = _loc3_.level;
               param1.configVo.skills["effect1"].level2 = _loc3_.level2;
               param1.configVo.skills["die"].level = _loc3_.level;
               param1.configVo.skills["die"].level2 = _loc3_.level2;
               param1;
            }
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         BuffModelManager.getIns().createBuff([23002401],null,1,param1.userVo);
      }
   }
}

