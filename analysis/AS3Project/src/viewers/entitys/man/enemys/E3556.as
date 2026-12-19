package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3556 extends MonsterEntity
   {
      
      private var _dl:Boolean;
      
      private var _buffMcs:Object = {};
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var assetItem:Object;
      
      public function E3556()
      {
         super();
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
         _loc5_.y = -100;
         _loc5_.x = Math.random() * this.screenRange.width;
         var _loc3_:PlayerEntity = this.getHatredEntity();
         if(_loc3_)
         {
            _loc2_ = _loc3_.position.subtract(_loc5_);
            _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         }
         var _loc1_:SkillEntity = addSKillEntity("effect3_1",_loc4_,_loc5_,true,this.userVo.campId);
         _loc1_.updateDirection(1);
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,19002901))
         {
            if(param1.config.type == 42)
            {
               return;
            }
         }
         super.addBuff(param1,param2);
         if(param1.config.type == 19)
         {
            _dl = true;
         }
      }
      
      override protected function get needCalDamgRateOnHurtMan() : Boolean
      {
         var _loc1_:Array = null;
         if(_attackSkillConfigvo)
         {
            _loc1_ = [2157900,2158000,6002600,6002700,6002800];
            if(_loc1_.indexOf(_attackSkillConfigvo.id) > -1)
            {
               return false;
            }
         }
         return true;
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         if(_dl)
         {
            getRideBuffByActionState("dl",_actionState);
         }
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         super.onNormalLoadedAfter(param1);
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         getRes();
         assetItem = AssetManager.getIns().getAsset(_normalUrl);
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
            try
            {
               _loc6_ = assetItem.loaderInfo.applicationDomain.getDefinition(_loc4_) as Class;
            }
            catch(error:Error)
            {
               throw new Error(_loc4_);
            }
            _loc3_ = new _loc6_();
            this._buffMcs[_loc4_] = _loc3_;
         }
         _loc3_.gotoAndPlay(1);
         _nowAnimation.addChild(_loc3_);
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 19)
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

