package viewers.entitys.weapons
{
   import com.game.engine.character.ActionState;
   import models.vo.ManConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class LuoyanEntity extends MagicWeaponEntity
   {
      
      private var _skill2:Object = {};
      
      private var _waitTime:int;
      
      private var currCd:int;
      
      private var _switchCd:int;
      
      private var state:int = 1;
      
      private var _currSkill:SkillConfigVO;
      
      public function LuoyanEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currCd > 0)
         {
            currCd -= param1;
            if(currCd <= 0)
            {
               change();
               currCd += this._switchCd;
            }
         }
         super.advanceTime(param1);
      }
      
      private function change() : void
      {
         if(state == 1)
         {
            state = 2;
         }
         else if(state == 2)
         {
            state = 1;
         }
         if(!this.getIsAttacking())
         {
            this.armature.animation.gotoAndPlay("idle" + state);
         }
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = _skillConfigVo;
         if(param1 == 72)
         {
            _loc2_ = this._skillConfigVo2;
         }
         return _loc2_;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         this.display.visible = false;
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         if(this.getManconfig().param && !this.getManconfig().param2)
         {
            this.getManconfig().param2 = JSON.parse(this.getManconfig().param);
         }
         this._switchCd = 2000;
         if(this.getManconfig().param2)
         {
            this._switchCd = this.getManconfig().param2.switchCd;
         }
         this.currCd = this._switchCd;
         state = 1;
      }
      
      override public function skill(param1:int) : void
      {
         if(state == 1)
         {
            param1 = 71;
         }
         else if(state == 2)
         {
            param1 = 72;
         }
         super.skill(param1);
      }
      
      override protected function onSkill() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         _currSkill = _skillConfigVo;
         if(currentActionState == 72)
         {
            _currSkill = _skillConfigVo2;
         }
         var _loc5_:SkillConfigVO = _currSkill.clone();
         var _loc3_:Object = JSON.parse(_loc5_.param);
         if(_master)
         {
            _loc2_ = [];
            _loc1_ = [];
            if(_loc3_ is Array)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  if(_loc3_[_loc4_].type == "summon")
                  {
                     _loc3_[_loc4_].campId = this.userVo.campId;
                  }
                  if(_loc3_[_loc4_].type == "addBuff" || _loc3_[_loc4_].type == "move")
                  {
                     _loc2_.push(_loc3_[_loc4_]);
                  }
                  else
                  {
                     _loc1_.push(_loc3_[_loc4_]);
                  }
                  _loc4_++;
               }
            }
            _loc5_.param = JSON.stringify(_loc2_);
            PlayerEntity(_master).releaseSkc(_loc5_,true);
            _loc5_ = _currSkill.clone();
            _loc5_.param = JSON.stringify(_loc1_);
            this.releaseSkc(_loc5_,true);
         }
      }
      
      override protected function canReleaseSkillParam() : Boolean
      {
         return false;
      }
      
      override protected function getTextureActionName(param1:int) : String
      {
         if(param1 == 1)
         {
            if(state == 0 || state == 1)
            {
               return "idle1";
            }
            if(state == 2)
            {
               return "idle2";
            }
         }
         return ActionState.getName(param1);
      }
   }
}

