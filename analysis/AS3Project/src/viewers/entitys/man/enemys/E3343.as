package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.BitmapUtils;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3343 extends MonsterEntity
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
      
      private var _nowDir:int;
      
      private var Effect5Pos1:Vector.<Vector2D>;
      
      private var Effect5Pos2:Vector.<Vector2D>;
      
      private var _tempEffect5poss:Vector.<Vector2D>;
      
      private var _ind:int = 0;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3343()
      {
         super();
         Effect5Pos1 = new <Vector2D>[new Vector2D(100),new Vector2D(200),new Vector2D(300),new Vector2D(400),new Vector2D(500),new Vector2D(600),new Vector2D(700),new Vector2D(800),new Vector2D(900),new Vector2D(1000)];
         Effect5Pos2 = new <Vector2D>[new Vector2D(1100),new Vector2D(1000),new Vector2D(900),new Vector2D(800),new Vector2D(700),new Vector2D(600),new Vector2D(500),new Vector2D(400),new Vector2D(300),new Vector2D(200)];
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
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc5_:* = null;
         var _loc6_:SkillConfigVO = null;
         var _loc8_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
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
            addSKillEntity("effect1_1",_skillConfigVo,this.position.clone(),false,this.userVo.campId);
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            _loc6_ = _skillConfigVo.subs[0].clone();
            _loc6_.arrow = 1;
            _loc2_ = [225,375,525,675,825,975];
            MathUtil.randArr(_loc2_);
            _loc7_ = 0;
            while(_loc7_ < 3)
            {
               _loc6_ = _loc6_.clone();
               _loc6_.x = 130;
               _loc6_.y = -327;
               _loc8_ = new Vector2D(_loc2_.shift() * this.direction + this.position.x,this.position.y);
               _loc4_ = this.position.subtract(_loc8_);
               _loc6_.shootSpeedX = Math.abs(_loc4_.x) / (_loc6_.shootTime / 1000) / 3;
               _loc8_ = this.position.clone();
               GameFrame.juggler.delayCall(addeff2_1,759 + _loc7_ * 5 * 33,_loc6_,_loc8_,"effect2_1");
               _loc7_++;
            }
            _loc6_ = _skillConfigVo;
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc6_ = _loc6_.clone();
               _loc6_.x = -146;
               _loc6_.y = -327;
               _loc8_ = new Vector2D(_loc2_.shift() * this.direction + this.position.x,this.position.y);
               _loc4_ = this.position.subtract(_loc8_);
               _loc8_ = this.position.clone();
               _loc6_.shootSpeedX = Math.abs(_loc4_.x) / (_loc6_.shootTime / 1000) / 3;
               GameFrame.juggler.delayCall(addeff2_1,759 + _loc3_ * 5 * 33,_loc6_,_loc8_,"effect2_2");
               _loc3_++;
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
            onAttacking();
         }
         else if(param1 == 75)
         {
            _ind = _ind + 1;
            if(_ind > 2)
            {
               _ind = 1;
            }
            if(_ind == 1)
            {
               _tempEffect5poss = Effect5Pos1.concat();
            }
            else if(_ind == 2)
            {
               _tempEffect5poss = Effect5Pos2.concat();
            }
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            onAttacking();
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
         GameFrame.juggler.delayCall(addeff3_1,858);
      }
      
      private function addeff3_1() : void
      {
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.x = _loc5_.x - this.direction * 68;
         _loc5_.y -= 234;
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc11_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc6_)
         {
            _loc11_ = _loc6_.position.clone();
         }
         var _loc4_:Vector2D = _loc11_.subtract(_loc5_);
         _loc4_ = _loc4_.normalize();
         if(this.direction == 1)
         {
            if(_loc4_.angle > 0.4166666666666667 * 3.141592653589793)
            {
               _loc4_.angle = 0.4166666666666667 * 3.141592653589793;
            }
            else if(_loc4_.angle < 0.08333333333333333 * 3.141592653589793)
            {
               _loc4_.angle = 0.08333333333333333 * 3.141592653589793;
            }
         }
         else if(this.direction == -1)
         {
            if(_loc4_.angle > 0.9166666666666666 * 3.141592653589793)
            {
               _loc4_.angle = 0.9166666666666666 * 3.141592653589793;
            }
            else if(_loc4_.angle < 0.5833333333333334 * 3.141592653589793)
            {
               _loc4_.angle = 0.5833333333333334 * 3.141592653589793;
            }
         }
         var _loc9_:SkillConfigVO = this._skillConfigVo3.clone();
         _loc9_.shootSpeedX = _loc4_.x * 10;
         _loc9_.shootSpeedY = _loc4_.y * 10;
         _loc9_.arrow = 1;
         _loc9_.shootFrame = -1;
         var _loc1_:SkillEntity = addSKillEntity("effect3_1",_loc9_,_loc5_,false,this.userVo.campId);
         _loc1_.updateDirection(1);
         var _loc2_:Class = AssetManager.getIns().getClass(url,"ab_effect3_1");
         var _loc3_:MovieClip = new _loc2_();
         _loc3_.rotation = _loc4_.angle * 180 / 3.141592653589793;
         var _loc8_:Array = BitmapUtils.drawMcToBitmapdatas(_loc3_,true,true,1,1);
         var _loc10_:BitmapData = _loc8_[0][0];
         var _loc7_:Texture = new Texture(_loc10_);
         _loc7_.pivot = new Point(_loc8_[1][0].x,_loc8_[1][0].y);
         _loc1_.setABbp(_loc7_);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         GameFrame.juggler.delayCall(addeff4_1,858);
      }
      
      private function addeff4_1() : void
      {
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.x = _loc5_.x + this.direction * 214;
         _loc5_.y -= 234;
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc11_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc6_)
         {
            _loc11_ = _loc6_.position.clone();
         }
         var _loc4_:Vector2D = _loc11_.subtract(_loc5_);
         _loc4_ = _loc4_.normalize();
         if(this.direction == 1)
         {
            if(_loc4_.angle > 0.4166666666666667 * 3.141592653589793)
            {
               _loc4_.angle = 0.4166666666666667 * 3.141592653589793;
            }
            else if(_loc4_.angle < 0.08333333333333333 * 3.141592653589793)
            {
               _loc4_.angle = 0.08333333333333333 * 3.141592653589793;
            }
         }
         else if(this.direction == -1)
         {
            if(_loc4_.angle > 0.9166666666666666 * 3.141592653589793)
            {
               _loc4_.angle = 0.9166666666666666 * 3.141592653589793;
            }
            else if(_loc4_.angle < 0.5833333333333334 * 3.141592653589793)
            {
               _loc4_.angle = 0.5833333333333334 * 3.141592653589793;
            }
         }
         var _loc9_:SkillConfigVO = this._skillConfigVo4.clone();
         _loc9_.shootSpeedX = _loc4_.x * 6;
         _loc9_.shootSpeedY = _loc4_.y * 6;
         _loc9_.arrow = 1;
         _loc9_.shootFrame = -1;
         var _loc1_:SkillEntity = addSKillEntity("effect4_1",_loc9_,_loc5_,false,this.userVo.campId);
         _loc1_.updateDirection(1);
         var _loc2_:Class = AssetManager.getIns().getClass(url,"ab_effect3_1");
         var _loc3_:MovieClip = new _loc2_();
         _loc3_.rotation = _loc4_.angle * 180 / 3.141592653589793;
         var _loc8_:Array = BitmapUtils.drawMcToBitmapdatas(_loc3_,true,true,1,1);
         var _loc10_:BitmapData = _loc8_[0][0];
         var _loc7_:Texture = new Texture(_loc10_);
         _loc7_.pivot = new Point(_loc8_[1][0].x,_loc8_[1][0].y);
         _loc1_.setABbp(_loc7_);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         var _loc1_:SkillConfigVO = _skillConfigVo.clone();
         _loc1_.x = 190;
         _loc1_.y = -127;
         GameFrame.juggler.delayCall(addeff5_1,759,_loc1_);
      }
      
      private function addeff5_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || !param1 || _tempEffect5poss.length < 1)
         {
            return;
         }
         var _loc2_:Vector2D = _tempEffect5poss.shift();
         _loc2_ = _loc2_.clone();
         _loc2_.x += this.screenRange.x;
         _loc2_.y = this.position.y;
         addSKillEntity("effect5_1",_skillConfigVo5.subs[0],_loc2_,false,this.userVo.campId);
         GameFrame.juggler.delayCall(addeff5_2,330,param1);
      }
      
      private function addeff5_2(param1:SkillConfigVO) : void
      {
         if(isDie || deleted || !param1 || _tempEffect5poss.length < 1)
         {
            return;
         }
         var _loc2_:Vector2D = _tempEffect5poss.shift();
         _loc2_ = _loc2_.clone();
         _loc2_.x += this.screenRange.x;
         _loc2_.y = this.position.y;
         addSKillEntity("effect5_2",_skillConfigVo5,_loc2_,false,this.userVo.campId);
         GameFrame.juggler.delayCall(addeff5_1,330,param1);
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

