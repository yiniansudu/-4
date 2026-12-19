package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3430 extends MonsterEntity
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
      
      private var _skill3:Boolean;
      
      private var _eff2:Boolean;
      
      private var _isR:Boolean;
      
      public function E3430()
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
         mc_effect4.addFrameScript(35,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeff4();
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
            isReadyCanAI = true;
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
         changeAction(2);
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
         param1 = -200;
         super.addHurtEffect(param1);
      }
      
      override public function toAttack(param1:int) : void
      {
         _skill3 = false;
         _eff2 = false;
         if(deleted || isDie)
         {
            return;
         }
         if(!_isR)
         {
            return;
         }
         _skill3 = false;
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
               addeff2();
            }
         }
      }
      
      private function addeff2() : void
      {
         var _loc6_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc4_:Vector2D = null;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc8_:Vector2D = this.position.clone();
         _loc8_.y = _loc8_.y - 300;
         var _loc7_:SkillConfigVO = _skillConfigVo2.clone();
         _loc7_.assetLink = ["effect2_1"];
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc2_:Number = 0;
         if(_loc5_)
         {
            _loc6_ = _loc5_.position.clone();
            _loc3_ = _loc6_.subtract(_loc8_);
            _loc4_ = _loc3_.normalize();
            _loc7_.shootSpeedX = Math.cos(_loc4_.angle) * _skillConfigVo2.shootSpeedX;
            _loc7_.shootSpeedY = Math.sin(_loc4_.angle) * _skillConfigVo2.shootSpeedX;
            _loc7_.arrow = 1;
            _loc2_ = _loc4_.angle * 180 / 3.141592653589793 - 90;
         }
         if(_nowMc.mc_h)
         {
            _nowMc.mc_h.rotation = _loc2_;
         }
         var _loc1_:SkillEntity = addSKillEntity("effect2_1",_loc7_,_loc8_,true,this.userVo.campId);
         _loc1_.updateDirection(1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(!_skill3)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      private function zaoHuan3() : void
      {
         if(_skill3)
         {
            return;
         }
         _skill3 = true;
         checkZhaoHuan(_skillConfigVo3);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      private function addeff4() : void
      {
         var _loc1_:PlayerEntity = null;
         if(currentActionState == 74)
         {
            _loc1_ = this.userVo.getHatredEntity();
            if(_loc1_)
            {
               if(this.body)
               {
                  this.bodyPosition.x = _loc1_.position.x;
               }
            }
         }
      }
   }
}

