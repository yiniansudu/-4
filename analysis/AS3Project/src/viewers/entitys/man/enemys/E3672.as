package viewers.entitys.man.enemys
{
   import com.game.engine.animation.Tween;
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
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.ArrowSkill3;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3672 extends MonsterEntity
   {
      
      private var _hurtSkill2:Object = {};
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var _nowMc:MovieClip;
      
      private var _nowEffect:MovieClip;
      
      private var url:String;
      
      private var mc_getup:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_attack1:MovieClip;
      
      private var mc_attack2:MovieClip;
      
      private var mc_attack1_4:MovieClip;
      
      private var mc_attack1_5:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var mc_hurtStand:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
      private var mc_effect5:MovieClip;
      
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
      
      private var _effect3Y:Number;
      
      private var _effect4Y:Number;
      
      private var _nowEffects:Array = [];
      
      private var _buffId:int;
      
      private var texts:Array = [];
      
      public function E3672()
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
         ca = AssetManager.getIns().getClass(url,"mc_attack1");
         mc_attack1 = new ca();
         mc_attack1.stop();
         scaleMc(mc_attack1);
         ca = AssetManager.getIns().getClass(url,"mc_attack1_4");
         mc_attack1_4 = new ca();
         mc_attack1_4.stop();
         scaleMc(mc_attack1_4);
         ca = AssetManager.getIns().getClass(url,"mc_attack1_5");
         mc_attack1_5 = new ca();
         mc_attack1_5.stop();
         scaleMc(mc_attack1_5);
         ca = AssetManager.getIns().getClass(url,"mc_attack2");
         mc_attack2 = new ca();
         mc_attack2.stop();
         scaleMc(mc_attack2);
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
         ca = AssetManager.getIns().getClass(url,"mc_effect5");
         mc_effect5 = new ca();
         mc_effect5.stop();
         scaleMc(mc_effect5);
         ca = AssetManager.getIns().getClass(url,"mc_hurtStand");
         mc_hurtStand = new ca();
         mc_hurtStand.play();
         mc_attack1.addFrameScript(mc_attack1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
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
         mc_effect5.addFrameScript(mc_effect5.totalFrames - 1,(function():*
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
         else if(param1 == 75)
         {
            _nowMc = mc_effect5;
         }
         else if(param1 == 41)
         {
            _nowMc = mc_attack1;
         }
         else if(param1 == 42)
         {
            _nowMc = mc_attack2;
         }
         else if(param1 == ActionState.GET_UP)
         {
            _nowMc = mc_getup;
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
         this.checkBuffMc(_nowMc);
         this.checkBuffMc(_nowEffect);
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
         var _loc3_:int = 0;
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
         if(skarr && skarr.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < skarr.length)
            {
               _loc2_ = skarr[_loc3_];
               if(!_loc2_.deleted)
               {
                  _loc2_.destory();
               }
               _loc3_++;
            }
            skarr.length = 0;
         }
      }
      
      protected function onMcdeadEnterFrame(param1:Event) : void
      {
         if(mc_dead.currentFrame >= mc_dead.totalFrames)
         {
            mc_dead.removeEventListener("enterFrame",this.onMcdeadEnterFrame);
            this.destory();
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc6_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc4_:BuffVO = null;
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
            _loc2_ = _nowEffect.currentFrame + 1;
            if(_loc2_ - 1 >= _nowEffect.totalFrames)
            {
               _loc2_ = 1;
            }
            _nowEffect.gotoAndStop(_loc2_);
            _nowEffect.x = this.position.x;
            _nowEffect.y = this.position.y;
         }
         _loc7_ = this._nowEffects.length - 1;
         while(_loc7_ >= 0)
         {
            _loc3_ = this._nowEffects[_loc7_][1];
            _loc6_ = this._nowEffects[_loc7_][0];
            if(_loc3_.isDie || _loc3_.deleted)
            {
               if(_loc6_ && _loc6_.parent && _loc6_.parent.contains(_loc6_))
               {
                  _loc6_.parent.removeChild(_loc6_);
               }
               this._nowEffects.splice(_loc7_,1);
            }
            else
            {
               _loc5_ = _loc3_.nowAnimation.currentFrame + 1;
               _loc6_.gotoAndStop(_loc5_);
               _loc6_.x = _loc3_.position.x;
               _loc6_.y = _loc3_.position.y;
            }
            _loc7_--;
         }
         if(currentActionState == 41)
         {
            if(_buffId > 0)
            {
               _loc4_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,_buffId);
               if(!_loc4_)
               {
                  BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,8015501);
                  _buffId = 0;
                  this.addatt15();
               }
            }
            if(_nowEffect == mc_attack1_5)
            {
               if(_nowEffect.currentFrame >= _nowEffect.totalFrames)
               {
                  this.toIdle();
               }
            }
         }
         this.checkBuffMc(_nowMc);
         this.checkBuffMc(_nowEffect);
         super.advanceTime(param1);
      }
      
      private function checkBuffMc(param1:MovieClip) : void
      {
         var _loc2_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,46000201);
         if(_loc2_)
         {
            if(param1 && param1.mc_buff)
            {
               param1.mc_buff.visible = true;
            }
         }
         else if(param1 && param1.mc_buff)
         {
            param1.mc_buff.visible = false;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         _buffId = 0;
         if(currentActionState == 41)
         {
            GameFrame.juggler.delayCall(addatt1,990);
         }
         else if(currentActionState == 42)
         {
            GameFrame.juggler.delayCall(addatt2,990);
         }
      }
      
      private function addatt2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            isReadyCanAI = false;
            toAttack(42);
         }
      }
      
      private function addatt1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 41)
         {
            _buffId = 37000201;
            BuffModelManager.getIns().createBuff([37000201,8015501],null,1,this.userVo,this.userVo);
            if(this._nowEffect)
            {
               _nowEffect.gotoAndStop(1);
               if(_nowEffect.parent && _nowEffect.parent.contains(_nowEffect))
               {
                  _nowEffect.parent.removeChild(_nowEffect);
               }
               this._nowEffect = null;
            }
            _nowEffect = mc_attack1_4;
            _nowEffect.gotoAndStop(1);
            _nowEffect.scaleX = this._direction;
            BattleMap.Ins.addChild2(_nowEffect);
            _nowEffect.x = this.position.x;
            _nowEffect.y = this.position.y;
            this.checkBuffMc(_nowEffect);
         }
      }
      
      private function addatt15() : void
      {
         if(isDie || deleted)
         {
            return;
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
         _nowEffect = mc_attack1_5;
         _nowEffect.gotoAndStop(1);
         _nowEffect.scaleX = this._direction;
         BattleMap.Ins.addChild2(_nowEffect);
         _nowEffect.x = this.position.x;
         _nowEffect.y = this.position.y;
         this.checkBuffMc(_nowEffect);
      }
      
      override protected function skill2() : void
      {
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc3_:Point = null;
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         super.skill2();
         var _loc2_:Array = [[15,2,new Point(46,-273)],[28,1,new Point(161,-166)],[35,2,new Point(-38,-123)],[48,1,new Point(97,-91)],[61,2,new Point(162,-217)],[73,1,new Point(-18,-221)],[86,2,new Point(158,-145)],[99,1,new Point(141,-104)]];
         var _loc1_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc6_][0] * 33;
            _loc4_ = this._skillConfigVo2.clone();
            _loc4_.assetLink = ["effect2_" + _loc2_[_loc6_][1]];
            _loc3_ = _loc2_[_loc6_][2];
            _loc4_.x = _loc3_.x;
            _loc4_.y = _loc3_.y;
            GameFrame.juggler.delayCall(addeff2_1,_loc1_,_loc4_,this.position.clone(),this._direction);
            _loc6_++;
         }
         for(var _loc5_:String in this._hurtSkill2)
         {
            delete this._hurtSkill2[_loc5_];
         }
      }
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
         if(isNaN(_effect3Y))
         {
            _effect3Y = this._skillConfigVo3.y;
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D, param3:int) : void
      {
         if(isDie || deleted || isToHide)
         {
            return;
         }
         var _loc9_:Vector2D = this.devLocal_getTargetPos();
         var _loc5_:Vector2D = param2.clone();
         _loc5_.x = _loc5_.x + param3 * param1.x;
         _loc5_.y += param1.y;
         param1.x *= param3;
         var _loc7_:Vector2D = _loc9_.subtract(_loc5_);
         param1.shootFrame = -1;
         var _loc6_:int = 1;
         var _loc8_:Number = param1.shootSpeedX;
         param1.shootSpeedX = Math.cos(_loc7_.angle) * _loc8_;
         param1.shootSpeedY = Math.sin(_loc7_.angle) * _loc8_;
         var _loc4_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,ArrowSkill3,_loc6_);
      }
      
      override protected function skill4() : void
      {
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
         if(isNaN(this._effect4Y))
         {
            this._effect4Y = _skillConfigVo4.y;
         }
      }
      
      override protected function skill5() : void
      {
         if(!this._skillConfigVo5)
         {
            this._skillConfigVo5 = skillConfigVo;
         }
         super.skill5();
         GameFrame.juggler.delayCall(addeff5,1320);
      }
      
      private function addeff5() : void
      {
         var _loc11_:int = 0;
         var _loc9_:SkillConfigVO = null;
         var _loc10_:Vector2D = null;
         var _loc1_:SkillEntity = null;
         var _loc3_:Class = null;
         var _loc8_:MovieClip = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc7_:Array = [[new Point(124,355),new Point(592,355),new Point(1060,355)],[new Point(360,355),new Point(595,170),new Point(830,355)]];
         var _loc4_:int = BattleModelManager.getIns().getRandom() * _loc7_.length;
         var _loc2_:Array = _loc7_[_loc4_];
         var _loc5_:int = BattleModelManager.getIns().getRandom() * _loc2_.length;
         var _loc6_:Vector2D = this.position.clone();
         _loc11_ = 0;
         while(_loc11_ < _loc2_.length)
         {
            _loc9_ = this._skillConfigVo5.clone();
            _loc10_ = this.position.clone();
            _loc10_.x = _loc2_[_loc11_].x;
            _loc10_.y = _loc2_[_loc11_].y;
            _loc10_.x += this.screenRange.x;
            _loc1_ = addSKillEntity(_loc9_.assetLink[0],_loc9_,_loc10_,true,this.userVo.campId);
            if(_loc5_ == _loc11_)
            {
               _loc6_.x = _loc10_.x;
               _loc6_.y = _loc10_.y;
            }
            _loc3_ = AssetManager.getIns().getClass(url,"mc_effect5_3");
            _loc8_ = new _loc3_();
            BattleMap.Ins.addChild1(_loc8_);
            _loc8_.x = _loc10_.x;
            _loc8_.y = _loc10_.y;
            this._nowEffects.push([_loc8_,_loc1_]);
            _loc11_++;
         }
         if(this.body)
         {
            this.body.position = new Vec2(_loc6_.x,_loc6_.y + 130);
         }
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
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      override protected function hide(param1:Number) : void
      {
         isToHide = true;
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(param3 && this._skillConfigVo2 && param3.id == this._skillConfigVo2.id)
         {
            if(!this._hurtSkill2[param1.Id])
            {
               this._hurtSkill2[param1.Id] = [0,param1];
            }
            this._hurtSkill2[param1.Id][0]++;
            if(this._hurtSkill2[param1.Id][0] >= 5)
            {
               this._hurtSkill2[param1.Id][0] = -100;
               BuffModelManager.getIns().createBuff([2011301],null,1,this._hurtSkill2[param1.Id][1].userVo,this.userVo);
            }
         }
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         var b:BuffVO;
         var mc:MovieClip;
         var ca:Class;
         var t:Tween;
         var self:*;
         var s:int = param1;
         var atkSkillConfig:SkillConfigVO = param2;
         super.onHurtCalDamageAfter(s,atkSkillConfig);
         if(_buffId > 0)
         {
            b = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,_buffId);
            if(b)
            {
               if(atkSkillConfig && atkSkillConfig.getRealLevel < 15)
               {
                  if(this.texts.length > 0)
                  {
                     mc = this.texts.shift();
                     mc.alpha = 1;
                  }
                  else
                  {
                     ca = AssetManager.getIns().getClass(url,"attack1_3");
                     mc = new ca();
                  }
                  BattleMap.Ins.addChild1(mc);
                  mc.x = this.position.x;
                  mc.y = this.position.y - 100;
                  t = new Tween(mc,1000);
                  t.animate("y",mc.y - 200);
                  self = this;
                  t.onComplete = function():void
                  {
                     if(mc.parent && mc.parent.contains(mc))
                     {
                        mc.parent.removeChild(mc);
                     }
                     self.texts.push(mc);
                  };
                  GameFrame.juggler.add(t);
                  return 0;
               }
            }
         }
         return s;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect3_1")
         {
            param3.y = this._effect3Y;
            param2.y = 0;
            param10 = Skill3277_4;
         }
         else if(param1 == "effect4_1")
         {
            param3.y = this._effect4Y;
            param2.y = 0;
            param3.x = devLocal_getTargetPos().x;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect3_1")
         {
            _loc14_.updateDirection(1);
            _loc15_ = Physics.Ins.createCircle2(new Rectangle(_loc14_.position.x,_loc14_.position.y,100,100),new Vec2(0,0));
            _loc15_.allowRotation = false;
            _loc17_ = new BodyUserData();
            _loc17_.entity = _loc14_;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX * this.direction,param2.shootSpeedY);
            _loc16_ = new Material(2,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
      
      private function devLocal_getTargetPos() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
            if(this.body)
            {
               _loc3_.y -= 10;
            }
         }
         return _loc3_;
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(isReadyCanAI == false)
         {
            if(_AI && _AI.isPause)
            {
               _AI.start();
            }
            isReadyCanAI = true;
         }
      }
      
      override public function destory() : void
      {
         var _loc3_:int = 0;
         var _loc1_:SkillEntity = null;
         var _loc2_:MovieClip = null;
         super.destory();
         if(this._nowEffects)
         {
            _loc3_ = this._nowEffects.length - 1;
            while(_loc3_ >= 0)
            {
               _loc1_ = this._nowEffects[_loc3_][1];
               _loc2_ = this._nowEffects[_loc3_][0];
               if(_loc2_ && _loc2_.parent && _loc2_.parent.contains(_loc2_))
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
               _loc3_--;
            }
            this._nowEffects.length = 0;
         }
      }
   }
}

