package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import models.managers.BuffModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.phys.Body;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3182 extends MonsterEntity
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
      
      public function E3182()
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
               onEffect5Complete();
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
         var _loc3_:* = null;
         var _loc4_:SkillConfigVO = null;
         var _loc6_:Vector2D = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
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
            _loc6_ = this.position.clone();
            addSKillEntity("effect1_1",_skillConfigVo,_loc6_,false,this.userVo.campId);
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            _loc4_ = _skillConfigVo.clone();
            _loc2_ = [0,0];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc4_ = _loc4_.clone();
               _loc6_ = this.position.clone();
               _loc6_.x = _loc6_.x + _loc4_.x;
               _loc6_.y += _loc4_.y + _loc2_[_loc5_];
               GameFrame.juggler.delayCall(addeff2_1,660 + _loc5_ * 20 * 33,_loc4_,_loc6_);
               _loc5_++;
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
         else if(param1 == 75)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            onAttacking();
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         var _loc4_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc3_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc7_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc7_)
         {
            _loc4_ = _loc7_.position.clone();
            _loc4_.y = _loc4_.y - 60;
            _loc6_ = _loc4_.subtract(new Vector2D(param2.x,param2.y));
            _loc5_ = param1.shootSpeedX;
            param1.shootSpeedX = Math.cos(_loc6_.angle) * _loc5_;
            param1.shootSpeedY = Math.sin(_loc6_.angle) * _loc5_;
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
         var _loc5_:int = 0;
         var _loc3_:PlayerEntity = null;
         var _loc1_:Vector2D = null;
         super.skill3();
         var _loc6_:Vector2D = this.position.clone();
         var _loc4_:SkillConfigVO = this.skillConfigVo.clone();
         var _loc2_:Array = [{
            "x":23,
            "y":-390
         },{
            "x":-41,
            "y":-345
         },{
            "x":-113,
            "y":-300
         },{
            "x":-185,
            "y":-251
         },{
            "x":-252,
            "y":-164
         }];
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc4_ = _loc4_.clone();
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + (_loc4_.x + _loc2_[_loc5_].x * this.direction);
            _loc6_.y += _loc4_.y + _loc2_[_loc5_].y;
            _loc3_ = this.userVo.getHatredEntity();
            _loc1_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc3_)
            {
               _loc1_ = _loc3_.position.clone();
            }
            _loc4_.shootTime -= _loc5_ * 50;
            GameFrame.juggler.delayCall(addeff3_1,297 + _loc5_ * 10 * 33,_loc4_,_loc6_,_loc1_,_loc5_);
            _loc5_++;
         }
      }
      
      override protected function skill4() : void
      {
         var _loc2_:UserVO = null;
         super.skill4();
         var _loc1_:WeatherTrigger = new WeatherTrigger();
         var _loc4_:ObjectVO = new ObjectVO();
         _loc4_.name = "yu";
         _loc4_.properties = new Dictionary();
         _loc4_.properties.name = "rain";
         _loc4_.properties.speedX = 30 * this._nowDir;
         _loc4_.properties.time = 10000;
         _loc4_.properties.total = 50;
         _loc1_.properties = _loc4_;
         _loc1_.start();
         BattleMap.Ins.tipsprite.addChild(_loc1_.display);
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc2_ = _loc3_.userVo;
            BuffModelManager.getIns().createOtherBuf(this.userVo,_loc2_,skillConfigVo);
         }
      }
      
      private function addeff3_1(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:int) : void
      {
         if(this.isDie || deleted)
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
         BattleMap.Ins.man2Container.addChild(_loc6_);
         GameFrame.juggler.delayCall(addeff3_2,1485 + param4 * 15 * 33,param1,param2,param3,_loc6_);
      }
      
      private function addeff3_2(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:BitmapSprite) : void
      {
         param4.destroy();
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
         addSKillEntity("effect3_1",param1,param2,true,this.userVo.campId,1,2,2,this.layerIndex - 1);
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
      
      override public function updateDirection(param1:int) : void
      {
         if(param1 != _nowDir)
         {
            return;
         }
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
      
      private function onEffect5Complete() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.isReadyCanAI = true;
         _nowDir = -_nowDir;
         updateDirection(-this.direction);
         changeAction(1);
         if(this.direction == 1)
         {
            this.bodyPosition.setxy(205,this.bodyPosition.y);
         }
         else
         {
            this.bodyPosition.setxy(rightX,this.bodyPosition.y);
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function onHurt() : void
      {
         if(!(this._attackPosition.x > this.position.x && this._direction == 1))
         {
            if(!(this._attackPosition.x < this.position.x && this._direction == -1))
            {
               BuffModelManager.getIns().createBuff([15000501],null,1,userVo,null);
            }
         }
         super.onHurt();
      }
   }
}

