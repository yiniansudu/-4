package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class WanWanEntity extends HorseEntity
   {
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var _nowMc:MovieClip;
      
      private var _nowEffect:MovieClip;
      
      private var url:String;
      
      private var mc_getup:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_attack1:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var mc_hurtStand:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect1_1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
      private var mc_jumpNormal:MovieClip;
      
      private var mc_jumpTwo:MovieClip;
      
      private var mc_jumpDown:MovieClip;
      
      private var mc_jumpAttack:MovieClip;
      
      private var _xis:Vector.<Object> = new Vector.<Object>();
      
      private var _xi:Boolean;
      
      private var _fan:Boolean;
      
      private var _skill1Rotation:Number;
      
      private var grayFilter:ColorMatrixFilter = new ColorMatrixFilter([0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0,0,0,1,0]);
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skill3:Boolean;
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_2:SkillEntity;
      
      private var _isR:Boolean;
      
      private var mc:MovieClip;
      
      public function WanWanEntity()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         url = _loc3_.getManNormalURL();
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_getup");
         mc_getup = new _loc1_();
         scaleMc(mc_getup);
         super.onNormalTextureReady();
         start();
      }
      
      private function start() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_idle");
         if(!mc_idle)
         {
            mc_idle = new _loc1_();
            scaleMc(mc_idle);
         }
         _loc1_ = AssetManager.getIns().getClass(url,"mc_getup");
         mc_getup = new _loc1_();
         scaleMc(mc_getup);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new _loc1_();
         scaleMc(mc_walk);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_attack1");
         mc_attack1 = new _loc1_();
         scaleMc(mc_attack1);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_effect1");
         mc_effect1 = new _loc1_();
         mc_effect1.stop();
         scaleMc(mc_effect1);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_effect1_1");
         mc_effect1_1 = new _loc1_();
         mc_effect1_1.stop();
         scaleMc(mc_effect1_1);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_effect2");
         mc_effect2 = new _loc1_();
         mc_effect2.stop();
         scaleMc(mc_effect2);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_effect3");
         mc_effect3 = new _loc1_();
         mc_effect3.stop();
         scaleMc(mc_effect3);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_effect4");
         mc_effect4 = new _loc1_();
         mc_effect4.stop();
         scaleMc(mc_effect4);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_hurtStand");
         mc_hurtStand = new _loc1_();
         mc_hurtStand.play();
         _loc1_ = AssetManager.getIns().getClass(url,"mc_jumpNormal");
         mc_jumpNormal = new _loc1_();
         mc_jumpNormal.stop();
         scaleMc(mc_jumpNormal);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_jumpTwo");
         mc_jumpTwo = new _loc1_();
         mc_jumpTwo.stop();
         scaleMc(mc_jumpTwo);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_jumpDown");
         mc_jumpDown = new _loc1_();
         mc_jumpDown.stop();
         scaleMc(mc_jumpDown);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_jumpAttack");
         mc_jumpAttack = new _loc1_();
         mc_jumpAttack.stop();
         scaleMc(mc_jumpAttack);
      }
      
      private function scaleMc(param1:MovieClip) : void
      {
         param1.scaleX = this.direction;
         param1.mouseChildren = param1.mouseEnabled = false;
         param1.cacheAsBitmap = true;
      }
      
      private function changeAction(param1:int) : void
      {
         var _loc2_:Class = null;
         if(deleted || isDie)
         {
            return;
         }
         if(_nowMc)
         {
            _nowMc.gotoAndStop(1);
            if(_nowMc.parent && _nowMc.parent.contains(_nowMc))
            {
               _nowMc.parent.removeChild(_nowMc);
            }
         }
         if(this._nowEffect)
         {
            _nowEffect.gotoAndStop(1);
            if(_nowEffect.parent && _nowEffect.parent.contains(_nowEffect))
            {
               _nowEffect.parent.removeChild(_nowEffect);
            }
            this._nowEffect = null;
         }
         if(param1 == 71)
         {
            _nowMc = mc_effect1;
            this._nowEffect = mc_effect1_1;
         }
         else if(param1 == 72)
         {
            _nowMc = mc_effect2;
         }
         else if(param1 == 73)
         {
            _nowMc = mc_effect3;
         }
         else if(param1 == 74)
         {
            _nowMc = mc_effect4;
         }
         else if(param1 == 41)
         {
            _nowMc = mc_attack1;
            if(_nowMc["dir_1"])
            {
               _nowMc["dir_1"].visible = false;
               if(this.direction == 1)
               {
                  _nowMc["dir_1"].visible = true;
                  _nowMc["dir_1"].gotoAndPlay(1);
               }
            }
            if(_nowMc["dir_1_1"])
            {
               _nowMc["dir_1_1"].visible = false;
               if(this.direction == -1)
               {
                  _nowMc["dir_1_1"].visible = true;
                  _nowMc["dir_1_1"].scaleX = -1;
                  _nowMc["dir_1_1"].gotoAndPlay(1);
               }
            }
         }
         else if(param1 == ActionState.GET_UP)
         {
            _nowMc = mc_getup;
         }
         else if(param1 == 1)
         {
            _nowMc = mc_idle;
         }
         else if(param1 == 2)
         {
            _nowMc = mc_walk;
         }
         else if(param1 == 5)
         {
            _nowMc = mc_hurtStand;
            _skillConfigVo = null;
         }
         else if(param1 == 6)
         {
            _nowMc = mc_jumpNormal;
         }
         else if(param1 == 7)
         {
            _nowMc = mc_jumpTwo;
         }
         else if(param1 == 8)
         {
            _nowMc = mc_jumpDown;
         }
         else if(param1 == 61)
         {
            _nowMc = mc_jumpAttack;
            if(_nowMc["dir_1"])
            {
               _nowMc["dir_1"].visible = false;
               if(this.direction == 1)
               {
                  _nowMc["dir_1"].visible = true;
                  _nowMc["dir_1"].gotoAndPlay(1);
               }
            }
            if(_nowMc["dir_1_1"])
            {
               _nowMc["dir_1_1"].visible = false;
               if(this.direction == -1)
               {
                  _nowMc["dir_1_1"].visible = true;
                  _nowMc["dir_1_1"].scaleX = -1;
                  _nowMc["dir_1_1"].gotoAndPlay(1);
               }
            }
         }
         if(!_nowMc)
         {
            if(!mc_idle)
            {
               _loc2_ = AssetManager.getIns().getClass(url,"mc_idle");
               mc_idle = new _loc2_();
            }
            _nowMc = mc_idle;
         }
         if(_nowMc)
         {
            _nowMc.gotoAndPlay(1);
            scaleMc(_nowMc);
            Sprite(this._display.getChildAt(0)).addChild(_nowMc);
         }
         if(_nowEffect)
         {
            _nowEffect.gotoAndPlay(1);
            scaleMc(_nowEffect);
            _nowEffect.scaleX = 1;
            BattleMap.Ins.addChild1(_nowEffect);
            _nowEffect.x = this.position.x;
            _nowEffect.y = this.position.y;
         }
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         this.changeAction(_actionState);
      }
      
      override public function updateDirection(param1:int) : void
      {
         if(param1 == 0)
         {
            return;
         }
         if(_direction != param1)
         {
            _direction = param1;
            if(_nowMc)
            {
               _nowMc.scaleX = param1;
            }
            if(_nowAnimation)
            {
               _nowAnimation.scaleX = param1;
            }
         }
      }
      
      override protected function die() : void
      {
         advanceTime(33);
         if(_nowAnimation)
         {
            _nowAnimation.destroy();
            _nowAnimation = null;
         }
         GameFrame.juggler.remove(this);
         if(_nowMc)
         {
            if(_nowMc.parent && _nowMc.parent.contains(_nowMc))
            {
               _nowMc.parent.removeChild(_nowMc);
            }
            _nowMc = null;
         }
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_dead");
         mc_dead = new _loc1_();
         scaleMc(mc_dead);
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_nowMc)
         {
            _loc2_ = _nowAnimation.currentFrame + 1;
            _nowMc.gotoAndStop(_loc2_);
         }
         if(_nowEffect)
         {
            _loc2_ = _nowAnimation.currentFrame + 1;
            _nowEffect.gotoAndStop(_loc2_);
            _nowEffect.x = this.position.x;
            _nowEffect.y = this.position.y;
         }
         super.advanceTime(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc2_:int = 0;
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         super.skill2();
         var _loc1_:Number = 165;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            GameFrame.juggler.delayCall(addeff2_1,_loc1_,this._skillConfigVo2.clone(),this.position);
            _loc1_ += 330;
            _loc2_++;
         }
      }
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         param1.shootSpeedX = param1.shootSpeedY = 0;
         param1.shootTime = 5000;
         param2 = param2.clone();
         addSKillEntity("effect2_1",param1,param2,true,this.userVo.campId,2,2,2,this.layerIndex - 1);
      }
      
      override protected function skill4() : void
      {
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
      }
      
      private function addSkill4() : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc6_:Vector2D = this.position.clone();
         var _loc1_:Array = MathUtil.randNum(0,5);
         var _loc5_:Number = BattleModelManager.getIns().viewPort.x;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(_loc1_[_loc3_] < 3)
            {
               _loc2_ = _skillConfigVo4.clone();
               _loc4_ = _loc5_ + Math.random() * 1000 + -200;
               addeff4_1(_loc2_,new Vector2D(_loc4_,-120 * Math.random() + BattleModelManager.getIns().viewPort.y));
            }
            _loc3_++;
         }
      }
      
      private function addeff4_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(!param1.assetLink || param1.assetLink.length < 1)
         {
            throw new Error(param1.name + "assetLink=null");
         }
         var _loc3_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:String = ActionState.getName(param1);
         var _loc4_:int = 0;
         if(_direction == -1)
         {
            _loc4_ = 1;
         }
         _loc3_ = ActionState.getName(1);
         return _assetDict["hb"][_loc3_][_loc4_];
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param2)
         {
            param2.x = 40 * this.direction;
            param2.y = -60;
         }
      }
      
      override protected function onUpdateBuffEffectDir(param1:BuffEffectEntity) : void
      {
         if(param1)
         {
            param1.x = 40 * param1.scaleX;
            param1.y = -60;
         }
      }
      
      override public function destory() : void
      {
         if(this._nowEffect)
         {
            if(_nowEffect.parent && _nowEffect.parent.contains(_nowEffect))
            {
               _nowEffect.parent.removeChild(_nowEffect);
            }
            this._nowEffect = null;
         }
         super.destory();
      }
   }
}

