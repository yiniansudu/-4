package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.managers.ResourceManager;
   import models.vo.BodyUserData;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3471 extends MonsterEntity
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
      
      private var mc_walk:MovieClip;
      
      private var _isR:Boolean;
      
      private var _nowDir:int;
      
      private var _ind:int = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff3_1:SkillEntity;
      
      private var _eff3_1s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _onEffect3Time:Object = {};
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _e3473:Entity;
      
      private var _e3474:Entity;
      
      public function E3471()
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
         if(_e3473)
         {
            if(_e3473.deleted)
            {
               _e3473 = null;
            }
         }
         if(_e3474)
         {
            if(_e3474.deleted)
            {
               _e3474 = null;
            }
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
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
         ca = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new ca();
         mc_walk.stop();
         scaleMc(mc_walk);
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
         mc_effect1.addFrameScript(13,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect1();
            };
         })());
         mc_effect1.addFrameScript(33,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect12();
            };
         })());
         mc_effect5.addFrameScript(34,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               checkZhaoHuan5();
            };
         })());
         isReadyCanAI = true;
         _isR = true;
         changeAction(1);
      }
      
      private function checkZhaoHuan5() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_e3473 == null)
         {
            super.checkZhaoHuan(_skillConfigVo5);
         }
         if(_e3474 == null)
         {
            super.checkZhaoHuan(_skillConfigVo5.subs[0]);
         }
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
         if(param2.id == _skillConfigVo5.id)
         {
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      private function addattack2() : void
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
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc7_.x += -46;
            _loc7_.y += -422;
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
            _loc7_ = this.position.clone();
            _loc7_.x = _loc7_.x + 50;
            _loc7_.y += -422;
            _loc6_ = _skillConfigVo.clone();
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addattack31() : void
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
         _loc7_.x = _loc7_.x + -150;
         _loc7_.y += -442;
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addeffect1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo;
         var _loc2_:Vector2D = this.position.clone();
         addSKillEntity("effect1_1",_loc1_,_loc2_,false,this.userVo.campId);
      }
      
      private function addeffect12() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo;
         var _loc2_:Vector2D = this.position.clone();
         addSKillEntity("effect1_2",_loc1_,_loc2_,false,this.userVo.campId);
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
            GameFrame.juggler.delayCall(super.checkMyBuff,1000);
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
            addSKillEntity("effect1_1",this._skillConfigVo,this.position.clone(),false,this.userVo.campId);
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
            addSKillEntity("effect1_1",this._skillConfigVo,this.position.clone(),false,this.userVo.campId);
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
         else if(param1 == 75)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            _skillConfigVo5 = _skillConfigVo;
            skill5();
            onAttacking();
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1.userVo.charID == 3473)
         {
            _e3473 = param1;
         }
         else if(param1.userVo.charID == 3474)
         {
            _e3474 = param1;
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D, param3:String) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity(param3,param1,param2,true,this.userVo.campId);
      }
      
      override protected function checkMyBuff() : void
      {
         if(currentActionState == 41)
         {
            return;
         }
         super.checkMyBuff();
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
         else if(param1 == 43)
         {
            _nowMc = mc_walk;
            _isAttack = true;
         }
         else if(param1 == 1)
         {
            isReadyCanAI = true;
            _nowMc = mc_idle;
         }
         _nowMc.gotoAndPlay(1);
         scaleMc(_nowMc);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function skill4() : void
      {
         var _loc5_:SkillConfigVO = _skillConfigVo.clone();
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Vector2D = this.position.clone();
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
         }
         var _loc3_:Vector2D = _loc1_.subtract(new Vector2D(this.position.x + _skillConfigVo.x * this.direction,this.position.y + _skillConfigVo.y));
         var _loc2_:Number = _loc5_.shootSpeedX;
         _loc5_.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
         _loc5_.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
         _loc5_.moveSpeed = _loc2_;
         GameFrame.juggler.delayCall(addeff4_1,792,_loc5_);
      }
      
      private function addeff4_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity("effect4_1",param1,this.position.clone(),true,2,1,2,2,-1,Skill3277_4);
         _loc2_.updateDirection(1);
         var _loc3_:Body = Physics.Ins.createCircle(new Rectangle(this.position.x,this.position.y - 300,50,50));
         _loc3_.gravMass = 0;
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.entity = null;
         _loc5_.group = "monster";
         _loc3_.userData.data = _loc5_;
         _loc3_.velocity = new Vec2(param1.shootSpeedX,param1.shootSpeedY);
         var _loc4_:Material = new Material(1,0,0,1,0);
         _loc3_.shapes.at(0).material = _loc4_;
         _loc3_.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         Skill3277_4(_loc2_).add(_loc3_);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -310;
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
      
      override public function toWalk() : void
      {
         idle();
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
         if(_loc1_)
         {
            mc_dead = new _loc1_();
            scaleMc(mc_dead);
            Sprite(this._display.getChildAt(0)).addChild(mc_dead);
            mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
         }
         else
         {
            this.destory();
         }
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
      
      override protected function skill3() : void
      {
         super.skill3();
         var _loc1_:WeatherTrigger = new WeatherTrigger();
         var _loc2_:ObjectVO = new ObjectVO();
         _loc2_.name = "yu";
         _loc2_.properties = new Dictionary();
         _loc2_.properties.name = "rain";
         _loc2_.properties.speedX = 30 * this._nowDir;
         _loc2_.properties.time = 10000;
         _loc2_.properties.total = 50;
         _loc1_.properties = _loc2_;
         _loc1_.start();
         BattleMap.Ins.tipsprite.addChild(_loc1_.display);
      }
      
      override protected function hurt() : void
      {
         super.hurt();
         if(_nowAnimation)
         {
            _nowAnimation.loop = false;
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
            toAttack(41);
         }
      }
   }
}

