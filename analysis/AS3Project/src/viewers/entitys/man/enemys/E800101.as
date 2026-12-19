package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E800101 extends MonsterEntity
   {
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var mc_idle:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var mc_hurtStand:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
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
      
      private var testHp:Bitmap;
      
      public function E800101()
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
         else if(param1 == 1)
         {
            isReadyCanAI = true;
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
         _nowMc.gotoAndPlay(1);
         scaleMc(_nowMc);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function toAttack(param1:int) : void
      {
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
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:String = null;
         _loc3_ = ActionState.getName(1);
         var _loc4_:int = 0;
         if(_direction == -1)
         {
            _loc4_ = 1;
         }
         return _assetDict["hb"][_loc3_][_loc4_];
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
      }
      
      override protected function onAddHurtActionState() : void
      {
         super.onAddHurtActionState();
         changeAction(5);
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         if(mc_idle)
         {
            changeAction(1);
         }
      }
      
      override protected function walk() : void
      {
         if(!_isR)
         {
            return;
         }
         if(_actionState != 2)
         {
            _actionState = 2;
         }
         changeAction(2);
      }
      
      override public function toWalk() : void
      {
         changeAction(2);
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
      
      override public function getNowAnimationcurrentFrame() : int
      {
         if(_nowMc)
         {
            return _nowMc.currentFrame;
         }
         return super.getNowAnimationcurrentFrame();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Vector2D = null;
         if(_nowMc)
         {
            _loc2_ = _nowMc.currentFrame + 1;
            if(_loc2_ > _nowMc.totalFrames)
            {
               _loc2_ = 0;
            }
            _nowMc.gotoAndStop(_loc2_);
         }
         if(this.body && _effect1_1 && !_effect1_1.deleted)
         {
            _loc3_ = _effect1_1.position;
            if(_loc3_.x < 50)
            {
               _loc3_.x = 50;
            }
            else if(_loc3_.x > this.screenRange.x + this.screenRange.width - 100)
            {
               _loc3_.x = this.screenRange.x + this.screenRange.width - 100;
            }
            this.body.position = new Vec2(_loc3_.x,_loc3_.y - 50);
         }
         if(_effect1_1 && _effect1_1.deleted)
         {
            _effect1_1 = null;
            this.isUnbeatable = false;
            toIdle();
         }
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(mc_effect2 && mc_effect2.currentFrame >= 20 && _canZ1 == false)
            {
               _canZ1 = true;
               addEff21();
            }
            else if(mc_effect2 && mc_effect2.currentFrame >= 37 && _canZ2 == false)
            {
               _canZ2 = true;
               addEff21();
            }
         }
         else if(currentActionState == 73)
         {
         }
      }
      
      private function addEff21() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         if(this.userVo.getHatredEntity())
         {
            _loc1_ = this.userVo.getHatredEntity().position.clone();
            if(_canZ2)
            {
               _loc1_.x += 150;
            }
            else
            {
               _loc1_.x -= 150;
            }
         }
         addSKillEntity("effect2_2",this._skillConfigVo2,_loc1_,true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         _canZ1 = false;
         _canZ2 = false;
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
         GameFrame.juggler.delayCall(addEff31,462);
         GameFrame.juggler.delayCall(addEff31,1353);
         GameFrame.juggler.delayCall(addEff31,2244);
      }
      
      private function addEff31() : void
      {
         var _loc3_:Vector2D = null;
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc1_:Vector2D = new Vector2D();
         if(this.userVo.getHatredEntity())
         {
            _loc1_ = this.userVo.getHatredEntity().position.clone();
            _loc3_ = _loc1_.subtract(_loc5_);
            _loc4_.shootSpeedY = Math.sin(_loc3_.angle) * _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.abs(Math.cos(_loc3_.angle) * _loc4_.shootSpeedX);
         }
         var _loc2_:SkillEntity = addSKillEntity("effect3_1",_loc4_,_loc5_,true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc18_:PlayerEntity = null;
         var _loc17_:Vector2D = null;
         var _loc15_:Vector2D = null;
         var _loc16_:Number = NaN;
         if(param1 == "effect1_1")
         {
            param8 = param7 = 100;
            param2 = param2.clone();
            _loc18_ = this.userVo.getHatredEntity();
            if(_loc18_)
            {
               _loc17_ = _loc18_.position.clone();
               _loc17_.y = _loc17_.y - 180;
               _loc15_ = _loc17_.subtract(this.position);
               _loc16_ = param2.shootSpeedX;
               param2.shootSpeedX = Math.abs(Math.cos(_loc15_.angle) * _loc16_);
               param2.shootSpeedY = Math.sin(_loc15_.angle) * _loc16_;
            }
            this.isUnbeatable = true;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = 128;
            _effect1_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         }
         return _loc14_;
      }
   }
}

