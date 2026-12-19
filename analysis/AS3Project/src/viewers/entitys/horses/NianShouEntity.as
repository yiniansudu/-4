package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import models.vo.HorseConfigVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class NianShouEntity extends HorseEntity
   {
      
      private var _dl:Boolean;
      
      private var _buffMcs:Object = {};
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _isJo:Boolean;
      
      public function NianShouEntity()
      {
         super();
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         if(_dl)
         {
            getRideBuffByActionState("dl",_actionState);
         }
      }
      
      override protected function skill3() : void
      {
         var _loc1_:int = 0;
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            GameFrame.juggler.delayCall(addeffect3_1,500 * _loc1_);
            _loc1_++;
         }
      }
      
      private function addeffect3_1() : void
      {
         var _loc2_:Vector2D = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.y = this.position.y - 590;
         _loc5_.x = BattleModelManager.getIns().stagePort.x + Math.random() * BattleModelManager.getIns().stagePort.width;
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc3_)
         {
            _loc3_ = BattleModelManager.getIns().getManInNearView(this,[]) as PlayerEntity;
         }
         if(_loc3_)
         {
            _loc2_ = _loc3_.position.subtract(_loc5_);
            _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         }
         var _loc1_:SkillEntity = addSKillEntity("effect3_1",_loc4_,_loc5_,true,this.userVo.campId);
         _loc1_.updateDirection(1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 61)
         {
            if(onGround)
            {
               if(nowAnimation && _isJo == false)
               {
                  _isJo = true;
                  nowAnimation.gotoAndPlay(17);
                  addjumpeff2();
               }
            }
            else if(nowAnimation && nowAnimation.currentFrame >= 10 && _isJo == false)
            {
               nowAnimation.gotoAndStop(10);
            }
         }
         else
         {
            _isJo = false;
         }
      }
      
      override public function handInWater(param1:Body) : void
      {
         super.handInWater(param1);
         if(currentActionState == 61)
         {
            if(nowAnimation && _isJo == false)
            {
               _isJo = true;
               nowAnimation.gotoAndPlay(17);
               addjumpeff2();
            }
         }
      }
      
      private function addjumpeff2() : void
      {
         var _loc1_:SkillConfigVO = _skillConfigVo;
         if(_loc1_)
         {
            if(_loc1_.subs.length > 0)
            {
               addSKillEntity("jumpattack1_1",_loc1_.subs[0],this.position.clone(),false,this.userVo.campId);
            }
         }
      }
      
      private function getRideBuffByActionState(param1:String, param2:int) : void
      {
         var _loc3_:MovieClip = null;
         var _loc6_:Class = null;
         var _loc5_:String = ActionState.getName(param2);
         if(param2 == ActionState.SLEEP)
         {
            return;
         }
         var _loc4_:String = param1 + "_" + _loc5_;
         _loc3_ = this._buffMcs[_loc4_];
         if(!_loc3_)
         {
            _loc6_ = assetItem.loaderInfo.applicationDomain.getDefinition(_loc4_) as Class;
            _loc3_ = new _loc6_();
            this._buffMcs[_loc4_] = _loc3_;
         }
         _loc3_.gotoAndPlay(1);
         if(HorseConfigVO(_manConfigVo).behind == 1)
         {
            _nowAnimation.addChildAt(_loc3_,0);
         }
         else
         {
            _nowAnimation.addChild(_loc3_);
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.type == 19 && param1.config.id == 19003001)
         {
            _dl = true;
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 19 && param1.config.id == 19003001)
         {
            _dl = false;
         }
         removeMc();
      }
      
      private function removeMc() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Array = [];
         if(_dl == false)
         {
            _loc1_.push("dl");
         }
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            for(var _loc3_:String in this._buffMcs)
            {
               _loc2_ = this._buffMcs[_loc3_];
               if(_loc2_)
               {
                  _loc2_.stop();
                  if(_loc3_.indexOf(_loc1_[_loc4_]) > -1)
                  {
                     if(_loc2_.parent && _loc2_.parent.contains(_loc2_))
                     {
                        _loc2_.parent.removeChild(_loc2_);
                     }
                  }
               }
            }
            _loc4_++;
         }
      }
   }
}

