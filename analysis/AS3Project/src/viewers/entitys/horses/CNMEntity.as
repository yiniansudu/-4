package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import flash.display.MovieClip;
   import models.vo.BuffVO;
   import models.vo.HorseConfigVO;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class CNMEntity extends HorseEntity
   {
      
      private var _bp:Boolean;
      
      private var _buffMcs:Object = {};
      
      private var _yj:Boolean;
      
      private var _dl:Boolean;
      
      public function CNMEntity()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         if(_bp)
         {
            getRideBuffByActionState("bp",_actionState);
         }
         if(_dl)
         {
            getRideBuffByActionState("dl",_actionState);
         }
         if(_yj)
         {
            getRideBuffByActionState("yj",_actionState);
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
         if(param1.config.attributeT == "dmgRate")
         {
            _yj = true;
         }
         else if(param1.config.attributeT == "critical")
         {
            _bp = true;
         }
         else if(param1.config.attributeT == "lucky")
         {
            _dl = true;
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.attributeT == "dmgRate")
         {
            _yj = false;
         }
         else if(param1.config.attributeT == "critical")
         {
            _bp = false;
         }
         else if(param1.config.attributeT == "lucky")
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
         if(_yj == false)
         {
            _loc1_.push("yj");
         }
         if(_bp == false)
         {
            _loc1_.push("bp");
         }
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

