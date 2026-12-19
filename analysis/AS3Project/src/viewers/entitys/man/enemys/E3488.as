package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3488 extends MonsterEntity
   {
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var mc_idle:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _eff2:Boolean;
      
      private var _isR:Boolean;
      
      private var _e3489:PlayerEntity;
      
      private var _e3490:PlayerEntity;
      
      public function E3488()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc2_.getManNormalURL();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         start();
      }
      
      private function start() : void
      {
         var ca:Class = AssetManager.getIns().getClass(url,"mc_idle");
         mc_idle = new ca();
         scaleMc(mc_idle);
         ca = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new ca();
         scaleMc(mc_walk);
         ca = AssetManager.getIns().getClass(url,"mc_effect1");
         mc_effect1 = new ca();
         mc_effect1.stop();
         scaleMc(mc_effect1);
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
         mc_effect3.addFrameScript(30,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               zaoHuan3();
            };
         })());
         mc_effect4.addFrameScript(20,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               zaoHuan4();
            };
         })());
         isReadyCanAI = true;
         _isR = true;
         changeAction(1);
      }
      
      private function scaleMc(param1:MovieClip) : void
      {
         param1.scaleX = this.direction;
         param1.mouseChildren = param1.mouseEnabled = false;
         param1.cacheAsBitmap = true;
      }
      
      private function changeAction(param1:int) : void
      {
         _isAttack = false;
         _actionState = param1;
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
         if(param1 == 71)
         {
            _nowMc = mc_effect1;
            _isAttack = true;
         }
         else if(param1 == 72)
         {
            _nowMc = mc_effect2;
            _isAttack = true;
         }
         else if(param1 == 73)
         {
            _nowMc = mc_effect3;
            _isAttack = true;
         }
         else if(param1 == 74)
         {
            _nowMc = mc_effect4;
            _isAttack = true;
         }
         else if(param1 == 1)
         {
            _nowMc = mc_idle;
         }
         else if(param1 == 2)
         {
            _nowMc = mc_walk;
         }
         _nowMc.gotoAndPlay(1);
         scaleMc(_nowMc);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function toWalk() : void
      {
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
         _nowMc = mc_dead;
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
      
      override public function getNowAnimationcurrentFrame() : int
      {
         if(_nowMc)
         {
            return _nowMc.currentFrame;
         }
         return super.getNowAnimationcurrentFrame();
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = 0;
         super.addHurtEffect(param1);
         _hurtEffectAll.x = 0;
         if(this._nowMc && this._nowMc.mc_hit)
         {
            _hurtEffectAll.x = this._nowMc.mc_hit.x * this.direction;
            _hurtEffectAll.y = this._nowMc.mc_hit.y;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff2 = false;
         if(deleted || isDie)
         {
            return;
         }
         if(!_isR)
         {
            return;
         }
         if(param1 == 71)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo1)
            {
               _skillConfigVo1 = _skillConfigVo;
            }
            onAttacking();
         }
         else if(param1 == 72)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = _skillConfigVo;
            }
            onAttacking();
         }
         else if(param1 == 73)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo3)
            {
               _skillConfigVo3 = _skillConfigVo;
            }
            onAttacking();
         }
         else if(param1 == 74)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo4)
            {
               _skillConfigVo4 = _skillConfigVo;
            }
            skill4();
            onAttacking();
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_e3490 && _e3490.deleted)
         {
            this.display.visible = true;
            this.isReadyCanAI = true;
            isHide = false;
            _e3490 = null;
         }
         if(_hurtEffectAll && this._nowMc)
         {
            if(this._nowMc.mc_hit)
            {
               _hurtEffectAll.x = this._nowMc.mc_hit.x * this.direction;
               _hurtEffectAll.y = this._nowMc.mc_hit.y;
            }
         }
         if(_actionState == 73)
         {
            if(getNowAnimationcurrentFrame() >= 30)
            {
               zaoHuan3();
            }
         }
         else if(_actionState == 72)
         {
            if(getNowAnimationcurrentFrame() >= 35)
            {
            }
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:PlayerEntity = null;
         super.addSon(param1);
         if(param1.userVo.charID == 3489)
         {
            _e3489 = param1 as PlayerEntity;
         }
         else if(param1.userVo.charID == 3490)
         {
            _loc2_ = _e3490;
            _e3490 = param1 as PlayerEntity;
            if(_loc2_)
            {
               _loc2_.goToDie();
            }
            isReadyCanAI = false;
            this.display.visible = false;
            isHide = true;
         }
      }
      
      override public function canCollide() : Boolean
      {
         if(isReadyCanAI == false || this.display.visible == false)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function zaoHuan3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_e3489 && (_e3489.isDie || _e3489.deleted))
         {
            _e3489 = null;
         }
         if(_e3489 == null)
         {
            super.checkZhaoHuan(_skillConfigVo3);
         }
      }
      
      private function zaoHuan4() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVo4);
      }
      
      override public function setDirection(param1:int) : void
      {
         param1 = -1;
         super.setDirection(param1);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = -1;
         super.updateDirection(param1);
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_e3490)
         {
            _e3490.goToDie();
            _e3490 = null;
         }
         if(_e3489)
         {
            _e3489.goToDie();
            _e3489 = null;
         }
      }
   }
}

