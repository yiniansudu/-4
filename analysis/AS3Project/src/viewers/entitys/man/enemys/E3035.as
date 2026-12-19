package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3035 extends MonsterEntity
   {
      
      private var mc_dead:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var _isR:Boolean;
      
      private var _needMoveUP:Boolean;
      
      private var _movingUp:Boolean;
      
      private var _inUp:Boolean;
      
      private var _oldy:int = -1;
      
      public function E3035()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc2_.getManNormalURL();
         appear();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
      }
      
      private function appear() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_appear");
         _appearMc = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChild(_appearMc);
         _appearMc.addFrameScript(_appearMc.totalFrames - 1,start);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.userVo.hp / this.userVo.hpMax <= 0.5 && _inUp == false && _needMoveUP == false)
         {
            _needMoveUP = true;
            if(_oldy == -1)
            {
               _oldy = this.bodyPosition.y;
            }
         }
         if(_needMoveUP && !_inUp)
         {
            if(_oldy - this.bodyPosition.y >= 350)
            {
               _needMoveUP = false;
               _inUp = true;
            }
            else
            {
               this.body.velocity.y = -20;
            }
         }
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
      }
      
      private function start() : void
      {
         var ca:Class;
         _appearMc.stop();
         _appearMc.parent.removeChild(_appearMc);
         _appearMc = null;
         ca = AssetManager.getIns().getClass(url,"mc_idle");
         mc_idle = new ca();
         ca = AssetManager.getIns().getClass(url,"mc_effect1");
         mc_effect1 = new ca();
         mc_effect1.stop();
         ca = AssetManager.getIns().getClass(url,"mc_effect2");
         mc_effect2 = new ca();
         mc_effect2.stop();
         ca = AssetManager.getIns().getClass(url,"mc_effect3");
         mc_effect3 = new ca();
         mc_effect3.stop();
         mc_effect1.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect2.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect3.addFrameScript(mc_effect1.totalFrames - 1,(function():*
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
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.gravMass = 0;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:* = null;
         var _loc3_:SkillConfigVO = null;
         var _loc5_:Vector2D = null;
         var _loc4_:int = 0;
         if(deleted || isDie)
         {
            return;
         }
         if(!_isR)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         if(param1 == 71)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            _loc5_ = this.position.clone();
            addSKillEntity("effect1_1",_skillConfigVo,_loc5_,false,this.userVo.campId);
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            _loc3_ = _skillConfigVo.clone();
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc3_ = _loc3_.clone();
               _loc5_ = this.position.clone();
               _loc5_.x = _loc5_.x + _loc3_.x;
               _loc5_.y += _loc3_.y;
               setTimeout(addeff2_1,825 + _loc4_ * 15 * 33,_loc3_,_loc5_);
               _loc4_++;
            }
            onAttacking();
         }
         else if(param1 == 73)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            skill3();
            onAttacking();
         }
         else if(param1 == 74)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            skill4();
            onAttacking();
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         var _loc5_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc3_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc6_)
         {
            _loc5_ = _loc6_.position.subtract(param2);
            _loc4_ = param1.shootSpeedX;
            param1.shootSpeedX = Math.cos(_loc5_.angle) * _loc4_;
            param1.shootSpeedY = Math.sin(_loc5_.angle) * _loc4_;
            param2 = this.position.clone();
            _loc3_ = addSKillEntity("effect2_1",param1,param2,true,this.userVo.campId);
            _loc3_.updateDirection(1);
         }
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
         else if(param1 == 1)
         {
            _nowMc = mc_idle;
         }
         _nowMc.gotoAndPlay(1);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function skill3() : void
      {
         var _loc3_:Vector2D = null;
         super.skill3();
         var _loc2_:SkillConfigVO = this.skillConfigVo.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc3_ = _loc1_.position.clone();
            if(_waterScreenRange)
            {
               if(_loc3_.y <= _waterScreenRange.y)
               {
                  _loc3_.y = _waterScreenRange.y;
               }
            }
         }
         else
         {
            _loc3_ = new Vector2D();
         }
         GameFrame.juggler.delayCall(addeff3_2,561,_loc2_,_loc3_);
         GameFrame.juggler.delayCall(addeff3_1,825,_loc2_,_loc3_);
      }
      
      private function addeff3_2(param1:SkillConfigVO, param2:Vector2D) : void
      {
         addSKillEntity("effect3_2",param1,param2,false,0);
      }
      
      private function addeff3_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         addSKillEntity("effect3_1",param1,param2,false,this.userVo.campId);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -250;
         super.addHurtEffect(param1);
         _actionState = 5;
         updateAnimation();
         if(_nowAnimation)
         {
            _nowAnimation.loop = false;
         }
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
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
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
   }
}

