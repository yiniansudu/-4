package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3657 extends MonsterEntity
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
      
      private var jiaoPos:Array = [-1,0,-1,0,-1,0,-1,0,-1,0,-1,0,-1,0,-1,0];
      
      private var jiaoIndex:int = 0;
      
      private var isToHide:Boolean;
      
      private var skarr:Array = [];
      
      private var __die:Boolean;
      
      public function E3657()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc2_.getManNormalURL();
         super.onNormalTextureReady();
         start();
         this.changeAction(1);
      }
      
      private function start() : void
      {
         var ca:Class = AssetManager.getIns().getClass(url,"mc_idle");
         if(!mc_idle)
         {
            mc_idle = new ca();
            scaleMc(mc_idle);
         }
         ca = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new ca();
         scaleMc(mc_walk);
         ca = AssetManager.getIns().getClass(url,"mc_effect1");
         mc_effect1 = new ca();
         mc_effect1.stop();
         scaleMc(mc_effect1);
         ca = AssetManager.getIns().getClass(url,"mc_effect1_1");
         mc_effect1_1 = new ca();
         mc_effect1_1.stop();
         scaleMc(mc_effect1_1);
         ca = AssetManager.getIns().getClass(url,"mc_effect2");
         mc_effect2 = new ca();
         mc_effect2.stop();
         scaleMc(mc_effect2);
         ca = AssetManager.getIns().getClass(url,"mc_effect3");
         mc_effect3 = new ca();
         mc_effect3.stop();
         scaleMc(mc_effect3);
         ca = AssetManager.getIns().getClass(url,"mc_effect4");
         mc_effect4 = new ca();
         mc_effect4.stop();
         scaleMc(mc_effect4);
         ca = AssetManager.getIns().getClass(url,"mc_hurtStand");
         mc_hurtStand = new ca();
         mc_hurtStand.play();
         mc_effect1.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect2.addFrameScript(mc_effect2.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect3.addFrameScript(mc_effect3.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect4.addFrameScript(mc_effect4.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         isReadyCanAI = true;
         _isR = true;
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
         if(deleted || isDie || !_isR)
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
            Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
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
         var _loc4_:int = 0;
         var _loc2_:SkillEntity = null;
         if(this.__die)
         {
            return;
         }
         this.__die = true;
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
         if(this._nowEffect)
         {
            if(this._nowEffect.parent && this._nowEffect.parent.contains(this._nowEffect))
            {
               this._nowEffect.parent.removeChild(this._nowEffect);
            }
         }
         this._nowEffect = null;
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_dead");
         mc_dead = new _loc1_();
         scaleMc(mc_dead);
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addEventListener("enterFrame",this.onMcdeadEnterFrame);
         _loc1_ = AssetManager.getIns().getClass(url,"mc_dead_eff1");
         var _loc3_:AnimationMovieclip = new AnimationMovieclip(_loc1_,false);
         BattleMap.Ins.addChild1(_loc3_);
         _loc3_.x = this.position.x;
         _loc3_.y = this.position.y;
         if(skarr && skarr.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < skarr.length)
            {
               _loc2_ = skarr[_loc4_];
               if(!_loc2_.deleted)
               {
                  _loc2_.destory();
               }
               _loc4_++;
            }
            skarr.length = 0;
         }
      }
      
      protected function onMcdeadEnterFrame(param1:Event) : void
      {
         if(mc_dead.currentFrame >= mc_dead.totalFrames)
         {
            mc_dead.removeEventListener("enterFrame",this.onMcdeadEnterFrame);
            this.destory2();
         }
      }
      
      private function destory2() : void
      {
         super.checkZhaoHuan(this.dieSkillConfigVo);
         var _loc1_:SkillConfigVO = this.dieSkillConfigVo.clone();
         _loc1_.summonMonster = 3659;
         if(_loc1_.id == 2171901)
         {
            _loc1_.summonMonster = 3664;
         }
         _loc1_.summonCoord = new Point(-_loc1_.summonCoord.x,_loc1_.summonCoord.y);
         super.checkZhaoHuan(_loc1_);
         this.destory();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(deleted)
         {
            return;
         }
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
         jiaoIndex = 0;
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
         if(isDie || deleted || isToHide)
         {
            return;
         }
         param1.shootSpeedX = param1.shootSpeedY = 0;
         param1.shootTime = 5000;
         param2 = param2.clone();
         param2.y += jiaoPos[jiaoIndex] * 15;
         var _loc3_:SkillEntity = addSKillEntity("effect2_1",param1,param2,true,this.userVo.campId,2,2,2,this.layerIndex - 1);
         this.skarr.push(_loc3_);
         jiaoIndex = jiaoIndex + 1;
      }
      
      override protected function skill4() : void
      {
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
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
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      override protected function hide(param1:Number) : void
      {
         isToHide = true;
      }
   }
}

