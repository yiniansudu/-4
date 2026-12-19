package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.AttackInfoVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3532 extends MonsterEntity
   {
      
      private var mc_dead:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
      private var mc_effect5:MovieClip;
      
      private var mc_attack1:MovieClip;
      
      private var mc_attack2:MovieClip;
      
      private var _isR:Boolean;
      
      private var _nowDir:int;
      
      private var _tempEffect5poss:Vector.<Vector2D>;
      
      private var _ind:int = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff3_1:SkillEntity;
      
      private var _eff3_1s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _onEffect3Time:Object = {};
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _hided:Boolean;
      
      private var e5:SkillEntity;
      
      public function E3532()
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
         _nowDir = 1;
         updateDirection(1);
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_appear");
         _appearMc = new _loc1_();
         scaleMc(_appearMc);
         Sprite(this._display.getChildAt(0)).addChild(_appearMc);
         _appearMc.addFrameScript(_appearMc.totalFrames - 1,start);
      }
      
      private function scaleMc(param1:MovieClip) : void
      {
         param1.scaleX = this.direction;
         param1.mouseChildren = param1.mouseEnabled = false;
         param1.cacheAsBitmap = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_nowMc)
         {
            _nowMc.gotoAndStop(_nowMc.currentFrame + 1);
         }
         if(_appearMc)
         {
            _appearMc.gotoAndStop(_appearMc.currentFrame + 1);
         }
         if(_nowMc && _nowMc.mc_fire)
         {
            _nowMc.mc_fire.gotoAndStop(_nowMc.currentFrame);
         }
      }
      
      private function start() : void
      {
         var ca:Class;
         _appearMc.stop();
         _appearMc.parent.removeChild(_appearMc);
         _appearMc = null;
         ca = AssetManager.getIns().getClass(url,"mc_idle");
         mc_idle = new ca();
         scaleMc(mc_idle);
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
         changeAction(1);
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
      
      private function addattack1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc1_:SkillEntity = addSKillEntity("attack1_1",skillConfigVo,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addattack2() : void
      {
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         _loc1_ = addSKillEntity("attack2_1",skillConfigVo,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addeffect1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addeff1_1();
         GameFrame.juggler.delayCall(addeff1_2,2000);
      }
      
      private function addeff1_1() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         var _loc5_:PlayerEntity = this.getPlayer();
         if(_loc5_)
         {
            _loc7_.x = this.screenRange.x;
            _loc7_.y = 0;
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("effect1_1",_loc6_,_loc7_,true,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addeff1_2() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo1.clone();
         var _loc7_:Vector2D = this.position.clone();
         var _loc5_:PlayerEntity = this.getPlayer();
         if(_loc5_)
         {
            _loc7_.x = this.screenRange.x + this.screenRange.width;
            _loc7_.y = 0;
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("effect1_2",_loc6_,_loc7_,true,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.gravMass = 0;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc2_:* = null;
         if(Enabled == false)
         {
            return;
         }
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
            if(!_skillConfigVo1)
            {
               _skillConfigVo1 = _skillConfigVo;
            }
            skill1();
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
            skill2();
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
            skill3();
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
         else if(param1 == 75)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo5)
            {
               _skillConfigVo5 = _skillConfigVo;
            }
            skill5();
            onAttacking();
         }
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override public function getCollidedWidth(param1:ICollide) : Boolean
      {
         return false;
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:String = ActionState.getName(1);
         var _loc4_:int = 0;
         if(_direction == -1)
         {
            _loc4_ = 1;
         }
         return _assetDict["hb"][_loc3_][_loc4_];
      }
      
      private function changeAction(param1:int) : void
      {
         _isAttack = false;
         _actionState = param1;
         _hided = false;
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
         else if(param1 == 75)
         {
            _nowMc = mc_effect5;
            _isAttack = true;
         }
         else if(param1 == 41)
         {
            _nowMc = mc_attack1;
            _isAttack = true;
         }
         else if(param1 == 42)
         {
            _nowMc = mc_attack2;
            _isAttack = true;
         }
         else if(param1 == 1)
         {
            isReadyCanAI = true;
            _nowMc = mc_idle;
            _skillConfigVo = null;
            _hided = false;
         }
         _actionState = param1;
         _nowMc.gotoAndStop(1);
         scaleMc(_nowMc);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function skill1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill1();
         addSKillEntity("effect1_1",_skillConfigVo1,this.position,false,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill2();
         addSKillEntity("effect2_1",_skillConfigVo2,this.position,false,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill3();
         addSKillEntity("effect3_1",_skillConfigVo3,this.position,false,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill4();
         GameFrame.juggler.delayCall(addeff4_1,990);
         GameFrame.juggler.delayCall(addeff4_2,1980);
         _hided = true;
      }
      
      override public function canCollide() : Boolean
      {
         if(_hided)
         {
            return false;
         }
         return super.canCollide();
      }
      
      private function addeff4_1() : void
      {
         var _loc1_:int = 0;
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x = 0;
         _loc2_.y += 20;
         _loc1_ = 0;
         while(_loc1_ < 11)
         {
            addSKillEntity("effect4_1",_skillConfigVo4,_loc2_,false,this.userVo.campId);
            _loc2_.x += 150;
            _loc1_++;
         }
      }
      
      private function addeff4_2() : void
      {
         var _loc1_:int = 0;
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x = 75;
         _loc2_.y += 20;
         _loc1_ = 0;
         while(_loc1_ < 11)
         {
            addSKillEntity("effect4_2",_skillConfigVo4,_loc2_,false,this.userVo.campId);
            _loc2_.x += 150;
            _loc1_++;
         }
      }
      
      override protected function skill5() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill5();
         GameFrame.juggler.delayCall(addeff5_2,1650);
      }
      
      private function addeff5_2() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:PlayerEntity = this.getHatredEntity();
         if(_loc1_)
         {
            _loc2_.x = _loc1_.position.x;
         }
         e5 = addSKillEntity("effect5_2",_skillConfigVo5,_loc2_,false,this.userVo.campId);
         e5.setLayerIndex(1100);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -240;
         super.addHurtEffect(param1);
         _hurtEffectAll.x = -60;
         if(_nowMc && _nowMc.mc_hurtcen)
         {
            _nowMc.mc_hurtcen.addChild(_hurtEffectAll);
         }
         var _loc2_:int = currentActionState;
         _actionState = 5;
         updateAnimation();
         var _loc3_:Class = AssetManager.getIns().getClass(url,"hurtStand");
         this.display.addChild(new AnimationMovieclip(_loc3_,false));
         if(_nowAnimation)
         {
            if(_nowMc && _nowMc.mc_hurtcen)
            {
               _nowAnimation.scaleX = 1;
               _nowMc.mc_hurtcen.addChild(_nowAnimation);
            }
            _nowAnimation.loop = false;
         }
      }
      
      override protected function idle() : void
      {
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         if(_nowAnimation)
         {
            return;
         }
         super.idle();
      }
      
      override protected function onAddHurtActionState() : void
      {
         super.onAddHurtActionState();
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
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
      
      override public function get isHurting() : Boolean
      {
         return false;
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override public function stiff(... rest) : void
      {
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
         if(_body)
         {
            _body.velocity.setxy(0,0);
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
            toAttack(74);
         }
      }
      
      override public function getNowAnimationcurrentFrame() : int
      {
         if(_nowMc)
         {
            return _nowMc.currentFrame;
         }
         return 0;
      }
      
      override protected function onSetAttackInfo(param1:AttackInfoVO) : void
      {
         super.onSetAttackInfo(param1);
         param1.pos = this.display.localToGlobal(new Point(-300,-230));
      }
   }
}

