package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3414 extends MonsterEntity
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
      
      public function E3414()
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
               oneff2playcomplete();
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
         mc_effect4.addFrameScript(64,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect4_3();
            };
         })());
         isReadyCanAI = true;
         _isR = true;
         changeAction(1);
      }
      
      private function oneff2playcomplete() : void
      {
         this.display.filters = [grayFilter];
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
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:String = null;
         if(param1 == 74)
         {
            _loc3_ = ActionState.getName(74);
         }
         else
         {
            _loc3_ = ActionState.getName(1);
         }
         var _loc4_:int = 0;
         if(_direction == -1)
         {
            _loc4_ = 1;
         }
         return _assetDict["hb"][_loc3_][_loc4_];
      }
      
      override protected function skill1() : void
      {
         _xis.length = 0;
         _xi = false;
         _fan = false;
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         var _loc1_:SkillConfigVO = skillConfigVo;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _loc1_;
         }
      }
      
      override protected function skill4() : void
      {
         _effect4_1 = null;
         _effect4_2 = null;
         super.skill4();
      }
      
      override protected function onAttacking() : void
      {
         var _loc1_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc5_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc3_:Class = null;
         super.onAttacking();
         if(currentActionState == 71)
         {
            _loc1_ = this.position.clone();
            _loc1_.x += skillConfigVo.x;
            _loc1_.y += skillConfigVo.y;
            _loc6_ = _loc1_.clone();
            _loc6_.y = _loc6_.y + 20;
            _loc5_ = this.userVo.getHatredEntity();
            if(_loc5_)
            {
               _loc6_ = _loc5_.position.clone();
            }
            _loc4_ = _loc6_.subtract(_loc1_);
            _loc2_ = _loc4_.angle;
            _loc2_ = _loc2_ * 180 / 3.141592653589793;
            _skill1Rotation = _loc2_;
            if(!mc)
            {
               _loc3_ = AssetManager.getIns().getClass(url,"ab_effect1_1");
               mc = new _loc3_();
            }
            mc.gotoAndStop(1);
            mc.rotation = _skill1Rotation;
            reDrawAB("effect1_1",mc);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Vec2 = null;
         var _loc5_:SkillConfigVO = null;
         var _loc8_:PlayerEntity = null;
         super.advanceTime(param1);
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         if(_nowMc)
         {
            _nowMc.gotoAndStop(_nowMc.currentFrame + 1);
         }
         if(currentActionState == 71)
         {
            _buff_ba_ti = true;
         }
         else
         {
            _buff_ba_ti = false;
         }
         if(currentActionState == 71)
         {
            _buff_ba_ti = true;
            if(_nowMc && _nowMc.currentFrame >= 23 && _xi == false)
            {
               for each(var _loc7_:Object in _xis)
               {
                  _loc7_.man.display.visible = false;
                  resetHurtmanVel(_loc7_.man);
               }
               _xi = true;
            }
            else if(_nowMc && _nowMc.currentFrame >= 90 && _fan == false && _xi)
            {
               for each(var _loc3_:Object in _xis)
               {
                  if(PlayerEntity(_loc3_.man).body)
                  {
                     PlayerEntity(_loc3_.man).body.position.setxy(this.position.x,this.position.y - 234);
                  }
                  _loc3_.man.display.visible = true;
                  _loc4_ = 120;
                  _loc6_ = new Vec2(_loc4_ * this.direction,-40);
                  _loc5_ = new SkillConfigVO();
                  _loc5_.stiff = 800;
                  _loc5_.targetMove = new Point(_loc4_,60);
                  PlayerEntity(_loc3_.man).simHurt(_loc5_);
                  GameFrame.juggler.delayCall(resetHurtman,800,_loc3_.man);
               }
               _fan = true;
            }
            for each(var _loc2_:Object in _xis)
            {
               _loc8_ = PlayerEntity(_loc2_.man);
               if(_loc8_.userVo.hp / _loc8_.userVo.hpMax <= 0.2 && _loc8_.userVo.hp > 0)
               {
                  _loc8_.userVo.updateHP(-_loc8_.userVo.hpMax,false);
               }
            }
         }
         else if(currentActionState == 73)
         {
            if(_nowMc && _nowMc.currentFrame >= 24)
            {
               addeffect3_1();
            }
         }
         else if(_actionState == 74)
         {
            if(_nowMc && _nowMc.currentFrame >= 18)
            {
               addEffect4_1();
            }
         }
         if(_effect4_1 && _effect4_1.deleted == false)
         {
            this.bodyPosition.x = _effect4_1.position.x;
            updateDisplay();
         }
      }
      
      private function resetHurtmanVel(param1:PlayerEntity) : void
      {
         param1.additionalOtherVelocity.setxy(0,0);
      }
      
      private function resetHurtman(param1:PlayerEntity) : void
      {
         resetHurtmanVel(param1);
         param1.setYun(false);
         param1.setInDu(false);
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc6_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc4_:int = 0;
         super.attacked(param1,param2,param3);
         if(param3 == this._skillConfigVo1)
         {
            param1.setInDu(true);
            _loc6_ = new Vector2D(this.position.x + this.direction * 50,this.position.y).subtract(param1.position);
            _loc5_ = _loc6_.length / 15 * 33 / 3;
            _loc4_ = _loc6_.x > 0 ? 1 : -1;
            _loc5_ *= _loc4_;
            _xis.push({
               "man":param1,
               "speed":_loc5_
            });
            param1.additionalOtherVelocity.setxy(_loc5_,0);
            param1.setYun(true);
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 15)
         {
            if(this.display)
            {
               this.display.filters = null;
            }
         }
      }
      
      private function addeffect3_1() : void
      {
         if(_skill3)
         {
            return;
         }
         _skill3 = true;
         if(!_skillConfigVo3)
         {
            return;
         }
         var _loc1_:Vector2D = this.position.clone();
         addSKillEntity("effect3_1",_skillConfigVo3,_loc1_,true,this.userVo.campId);
      }
      
      protected function addEffect4_1() : void
      {
         if(_effect4_1)
         {
            return;
         }
         if(_effect4_1)
         {
            _effect4_1.destory();
         }
         if(_effect4_2)
         {
            _effect4_2.destory();
         }
         _effect4_1 = null;
         _effect4_2 = null;
         var _loc4_:SkillConfigVO = skillConfigVo;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 100;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(_loc3_.x > this.position.x)
            {
               _loc3_.x -= 100;
            }
            else
            {
               _loc3_.x += 100;
            }
         }
         if(_loc3_.x > screenRange.x + screenRange.width - 50)
         {
            _loc3_.x = screenRange.x + screenRange.width - 50;
         }
         if(_loc3_.x < screenRange.x + 50)
         {
            _loc3_.x = screenRange.x + 50;
         }
         var _loc1_:Vector2D = _loc3_.subtract(this.position);
         _loc4_ = _loc4_.clone();
         _loc4_.shootTime = 330;
         _loc4_.shootSpeedX = Math.abs(_loc1_.x) / (_loc4_.shootTime / 1000) / 3;
         _effect4_1 = addSKillEntity("effect4_1",_loc4_,this.position.clone(),false,this.userVo.campId);
         _effect4_1.body.shapes.at(0).filter.collisionGroup = 128;
         _effect4_1.display.filters = this.display.filters;
      }
      
      private function addeffect4_3() : void
      {
         addSKillEntity("effect4_3",_skillConfigVo4,this.position.clone(),false,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect1_1")
         {
            param11 = 1;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect1_1")
         {
            _loc14_.display.rotation = _skill1Rotation;
         }
         return _loc14_;
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -160;
         super.addHurtEffect(param1);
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
      
      override protected function onDie() : void
      {
         super.onDie();
         if(_xis)
         {
            try
            {
               for each(var _loc1_:Object in _xis)
               {
                  _loc1_.man.display.visible = true;
                  resetHurtman(_loc1_.man);
               }
            }
            catch(error:Error)
            {
            }
         }
         _fan = true;
      }
   }
}

