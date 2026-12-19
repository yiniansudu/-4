package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.AttackInfoVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3528 extends MonsterEntity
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
      
      private var _mask:Bitmap;
      
      private var _sonPos:Vector2D;
      
      public function E3528()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc2_:BitmapData = null;
         super.onNormalTextureReady();
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc3_.getManNormalURL();
         appear();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         if(!BattleMap.Ins.night)
         {
            _loc2_ = new BitmapData(2,2,false,0);
            _mask = new Bitmap(_loc2_);
         }
         else
         {
            _mask = BattleMap.Ins.night as Bitmap;
         }
         _mask.width = 1200;
         _mask.height = 600;
      }
      
      private function appear() : void
      {
         _nowDir = -1;
         updateDirection(-1);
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
         ca = AssetManager.getIns().getClass(url,"mc_attack1");
         mc_attack1 = new ca();
         mc_attack1.stop();
         scaleMc(mc_attack1);
         ca = AssetManager.getIns().getClass(url,"mc_attack2");
         mc_attack2 = new ca();
         mc_attack2.stop();
         scaleMc(mc_attack2);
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
         mc_attack1.addFrameScript(mc_attack1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_attack2.addFrameScript(mc_attack2.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_attack1.addFrameScript(1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack1();
            };
         })());
         mc_attack2.addFrameScript(1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack2();
            };
         })());
         mc_effect1.addFrameScript(30,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect1();
            };
         })());
         mc_effect3.addFrameScript(10,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               checkZhaoHuan3();
            };
         })());
         mc_effect4.addFrameScript(32,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               checkZhaoHuan4();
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
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = _sonPos.x;
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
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
         param1 = -1;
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
         if(currentActionState == 74)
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
         if(param1 == 41)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            onAttacking();
         }
         else if(param1 == 42)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            onAttacking();
         }
         else if(param1 == 43)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            onAttacking();
         }
         else if(param1 == 71)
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
            skill5();
            onAttacking();
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function checkZhaoHuan3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVo3);
      }
      
      private function checkZhaoHuan4() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVo4);
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D, param3:String) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity(param3,param1,param2,true,this.userVo.campId);
      }
      
      private function addeff3_2(param1:SkillEntity) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(isDie || deleted)
         {
            return;
         }
         if(param1)
         {
            _loc2_ = _skillConfigVo3.clone();
            _loc2_.shootTime = 3000;
            addSKillEntity("effect3_4",_loc2_,param1.position,true,this.userVo.campId);
            param1.destory();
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
         }
         _nowMc.gotoAndStop(1);
         scaleMc(_nowMc);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         addSKillEntity("effect2_1",_skillConfigVo2,this.position,false,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         var _loc1_:Number = NaN;
         super.skill3();
         _sonPos = new Vector2D(this.screenRange.x + 50 + BattleModelManager.getIns().getRandom() * (this.screenRange.width - 100),0);
         if(_nowMc && _nowMc.mc_fire)
         {
            _loc1_ = _sonPos.x - this.position.x;
            _loc1_ *= -1;
            _nowMc.mc_fire.x = _loc1_;
         }
      }
      
      override protected function skill4() : void
      {
         var _loc1_:Number = NaN;
         _sonPos = new Vector2D(this.screenRange.x + 50 + BattleModelManager.getIns().getRandom() * (this.screenRange.width - 100),0);
         if(_nowMc && _nowMc.mc_fire)
         {
            _loc1_ = _sonPos.x - this.position.x;
            _loc1_ *= -1;
            _nowMc.mc_fire.x = _loc1_;
         }
      }
      
      override protected function skill5() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill5();
         BattleMap.Ins.toNight(_mask);
         GameFrame.juggler.delayCall(clearNight,15000);
         _mask.x = this.screenRange.x;
      }
      
      private function clearNight() : void
      {
         BattleMap.Ins.toNight(null);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = 0;
         super.addHurtEffect(param1);
         _hurtEffectAll.x = 0;
         if(_nowMc && _nowMc.mc_hurtcen)
         {
            _nowMc.mc_hurtcen.addChild(_hurtEffectAll);
         }
         _actionState = 5;
         updateAnimation();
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
         super.idle();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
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

