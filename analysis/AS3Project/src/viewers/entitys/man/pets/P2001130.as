package viewers.entitys.man.pets
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.SkillEntity;
   
   public class P2001130 extends PetEntity
   {
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var _nowMc:MovieClip;
      
      private var _nowEffect:MovieClip;
      
      private var url:String;
      
      private var mc_getup:MovieClip;
      
      private var mc_attack1:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var mc_hurtStand:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_aoyiSkill:MovieClip;
      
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
      
      public function P2001130()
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
      }
      
      private function start() : void
      {
         var ca:Class = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new ca();
         scaleMc(mc_walk);
         ca = AssetManager.getIns().getClass(url,"mc_attack1");
         mc_attack1 = new ca();
         scaleMc(mc_attack1);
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
         ca = AssetManager.getIns().getClass(url,"mc_aoyiSkill");
         mc_aoyiSkill = new ca();
         mc_aoyiSkill.stop();
         scaleMc(mc_aoyiSkill);
         ca = AssetManager.getIns().getClass(url,"mc_hurtStand");
         mc_hurtStand = new ca();
         mc_hurtStand.stop();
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
         mc_aoyiSkill.addFrameScript(mc_aoyiSkill.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_hurtStand.addFrameScript(mc_hurtStand.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               mc_hurtStand.stop();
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
         if(param1 == 41)
         {
            _nowMc = mc_attack1;
         }
         else if(param1 == 71)
         {
            _nowMc = mc_effect1;
         }
         else if(param1 == 72)
         {
            _nowMc = mc_effect2;
         }
         else if(param1 == 73)
         {
            _nowMc = mc_effect3;
         }
         else if(param1 == ActionState.GET_UP)
         {
            _nowMc = mc_getup;
         }
         else if(param1 == 756)
         {
            _nowMc = mc_aoyiSkill;
         }
         else if(param1 != 1)
         {
            if(param1 == 2)
            {
               _nowMc = mc_walk;
            }
            else if(param1 == 5)
            {
               _nowMc = mc_hurtStand;
               _skillConfigVo = null;
            }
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
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = this.skillConfigVo;
         }
         super.skill3();
         jiaoIndex = 0;
         var _loc1_:Number = 33 * this._skillConfigVo3.shootFrame;
         GameFrame.juggler.delayCall(addeff3_1,_loc1_,this._skillConfigVo3.clone(),this.position);
      }
      
      private function addeff3_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         param1.shootSpeedX *= -1;
         param1.x *= -1;
         addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId);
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
         if(this._nowEffect)
         {
            if(this._nowEffect.parent && this._nowEffect.parent.contains(this._nowEffect))
            {
               this._nowEffect.parent.removeChild(this._nowEffect);
            }
            this._nowEffect = null;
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
            if(mc_hurtStand != _nowMc)
            {
               _nowMc.gotoAndStop(_loc2_);
            }
         }
         if(_nowEffect)
         {
            _loc2_ = _nowAnimation.currentFrame + 1;
            _nowEffect.gotoAndStop(_loc2_);
            _nowEffect.x = this.position.x;
            _nowEffect.y = this.position.y;
         }
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         super.advanceTime(param1);
      }
   }
}

