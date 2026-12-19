package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.ResourceManager;
   import models.vo.BodyUserData;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3277 extends MonsterEntity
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
      
      private var _isR:Boolean;
      
      private var _needMoveUP:Boolean;
      
      private var _movingUp:Boolean;
      
      private var _inUp:Boolean;
      
      private var _oldy:int = -1;
      
      private var rightX:Number;
      
      private var _nowDir:int;
      
      public function E3277()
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
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.gravMass = 0;
         rightX = this.position.x;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc4_:* = null;
         var _loc6_:SkillConfigVO = null;
         var _loc8_:Vector2D = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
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
            _loc8_ = this.position.clone();
            addSKillEntity("effect1_1",_skillConfigVo,_loc8_,false,this.userVo.campId);
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            _loc6_ = _skillConfigVo.clone();
            _loc5_ = [100,200,300,400,500,600,700,800,900,1000,1100];
            _loc3_ = MathUtil.randNum(0,_loc5_.length - 1);
            _loc7_ = 0;
            while(_loc7_ < 6)
            {
               _loc2_ = int(_loc3_[_loc7_]);
               _loc6_ = _loc6_.clone();
               _loc5_[_loc2_] += this.screenRange.x;
               _loc8_ = new Vector2D(_loc5_[_loc2_],-100);
               GameFrame.juggler.delayCall(addeff2_1,660 + _loc7_ * 20 * 33,_loc6_,_loc8_);
               _loc7_++;
            }
            onAttacking();
         }
         else if(param1 == 73)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            skill3();
            _loc8_ = this.position.clone();
            addSKillEntity("effect3_1",_skillConfigVo,_loc8_,false,this.userVo.campId);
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
            skill5();
            onAttacking();
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc3_:SkillEntity = addSKillEntity("effect2_1",param1,param2,true,this.userVo.campId);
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
         else if(param1 == 74)
         {
            _nowMc = mc_effect4;
         }
         else if(param1 == 75)
         {
            _nowMc = mc_effect5;
         }
         else if(param1 == 1)
         {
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
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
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
         GameFrame.juggler.delayCall(addeff4_1,990,_loc5_);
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
      
      override protected function skill5() : void
      {
         super.skill5();
         var _loc1_:SkillConfigVO = _skillConfigVo.clone();
         _loc1_.x = 190;
         _loc1_.y = -127;
         GameFrame.juggler.delayCall(addeff5_1,759,_loc1_);
         _loc1_ = _skillConfigVo.clone();
         _loc1_.x = -102;
         _loc1_.y = -361;
         GameFrame.juggler.delayCall(addeff5_1,1485,_loc1_);
      }
      
      private function addeff5_1(param1:SkillConfigVO) : void
      {
         var target:PlayerEntity;
         var tarpos:Vector2D;
         var dis:Vector2D;
         var speed:Number;
         var c:Class;
         var mc:MovieClip;
         var skc:SkillConfigVO = param1;
         if(isDie || deleted || !skc)
         {
            return;
         }
         target = this.userVo.getHatredEntity();
         tarpos = this.position.clone();
         if(target)
         {
            tarpos = target.position.clone();
         }
         dis = tarpos.subtract(new Vector2D(this.position.x + skc.x * this.direction,this.position.y + skc.y));
         speed = skc.shootSpeedX;
         skc.shootSpeedX = Math.cos(dis.angle) * speed;
         skc.shootSpeedY = Math.sin(dis.angle) * speed;
         skc.moveSpeed = speed;
         c = AssetManager.getIns().getClass(url,"effect5_1");
         mc = new c();
         mc.mouseChildren = mc.mouseEnabled = false;
         mc.cacheAsBitmap = true;
         mc.x = skc.x;
         mc.y = skc.y;
         mc.addFrameScript(mc.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeff5_2(skc,mc);
            };
         })());
         _nowMc.addChild(mc);
      }
      
      private function addeff5_2(param1:SkillConfigVO, param2:MovieClip) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         if(param2.parent && param2.parent.contains(param2))
         {
            param2.stop();
            param2.parent.removeChild(param2);
         }
         var _loc3_:SkillEntity = addSKillEntity("effect5_2",param1,this.position.clone(),false,this.userVo.campId,1,2,2,-1,null);
         _loc3_.updateDirection(1);
      }
      
      private function addeff3_1(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:int) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc5_:Vector.<Texture> = _assetDict["ac"]["effect3_1"];
         var _loc6_:BitmapSprite = new BitmapSprite(_loc5_);
         _loc6_.x = param2.x;
         _loc6_.y = param2.y;
         GameFrame.juggler.add(_loc6_);
         _loc6_.rotation = -90;
         _loc6_.loop = true;
         this.display.parent.addChildAt(_loc6_,0);
         GameFrame.juggler.delayCall(addeff3_2,1485 + param4 * 15 * 33,param1,param2,param3,_loc6_);
      }
      
      private function addeff3_2(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:BitmapSprite) : void
      {
         param4.destroy();
         if(isDie || deleted || !param1)
         {
            return;
         }
         if(this.isDie || deleted)
         {
            return;
         }
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         param3 = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc6_)
         {
            param3 = _loc6_.position.clone();
         }
         var _loc5_:Vector2D = param2.subtract(param3);
         param1.shootSpeedX = Math.abs(_loc5_.x) / (param1.shootTime / 1000) / 3;
         addSKillEntity("effect3_1",param1,param2,false,this.userVo.campId,1,2,2,10);
         BattleMap.Ins.swapManLayerChild();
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
         scaleMc(mc_dead);
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc3_:Vector2D = null;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            isReadyCanAI = false;
            _loc3_ = this.position.clone();
            _skillConfigVo = param1;
            toAttack(75);
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
      }
      
      override public function shakeMust() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:Point = null;
         if(!skillConfigVo || isDie || deleted)
         {
            return;
         }
         if(skillConfigVo.mustShakeFrame.length == 0)
         {
            return;
         }
         _loc4_ = 0;
         for(; _loc4_ < skillConfigVo.mustShakeFrame.length; _loc4_++)
         {
            _loc1_ = skillConfigVo.mustShakeFrame[_loc4_].name;
            if(this is RoleEntity)
            {
               if(_loc1_ != "r")
               {
                  continue;
               }
            }
            if(this is SkillEntity)
            {
               if(SkillEntity(this).effName != _loc1_)
               {
                  continue;
               }
            }
            _loc3_ = int(skillConfigVo.mustShakeFrame[_loc4_].value);
            if(_nowMc && _nowMc.currentFrame == _loc3_)
            {
               _loc2_ = new Point(_position.x,_position.y);
               ApplicationFacade.getInstance().sendNotification("nfShake",_loc2_);
               _loc2_ = null;
            }
         }
      }
   }
}

