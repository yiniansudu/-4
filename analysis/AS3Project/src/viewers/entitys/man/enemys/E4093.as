package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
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
   import nape.phys.Material;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3581_1;
   
   public class E4093 extends MonsterEntity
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
      
      private var mc_attack3:MovieClip;
      
      private var _isR:Boolean;
      
      private var _nowDir:int;
      
      private var _tempEffect5poss:Vector.<Vector2D>;
      
      private var _ind:int = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect1:SkillEntity;
      
      private var _eff3_1:SkillEntity;
      
      private var _eff3_1s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _onEffect3Time:Object = {};
      
      private var _sonPos:Vector2D;
      
      private var _attack1_1:SkillEntity;
      
      public function E4093()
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
            if(_nowMc == mc_idle)
            {
               if(_nowMc.currentFrame >= _nowMc.totalFrames)
               {
                  _nowMc.gotoAndStop(1);
               }
            }
         }
         if(_appearMc)
         {
            _appearMc.gotoAndStop(_appearMc.currentFrame + 1);
         }
         if(_attack1_1 && _attack1_1.deleted == false)
         {
            try
            {
               this.body.velocity = _attack1_1.body.velocity;
            }
            catch(error:Error)
            {
            }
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
         ca = AssetManager.getIns().getClass(url,"mc_attack3");
         mc_attack3 = new ca();
         mc_attack3.stop();
         scaleMc(mc_attack3);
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
         mc_attack3.addFrameScript(mc_attack3.totalFrames - 1,(function():*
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
         mc_attack3.addFrameScript(1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack3();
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
         mc_effect2.addFrameScript(30,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect2();
            };
         })());
         mc_effect3.addFrameScript(10,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect3();
            };
         })());
         mc_effect4.addFrameScript(32,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect4();
            };
         })());
         mc_effect5.addFrameScript(32,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect5();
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
      
      private function getTargetDis(param1:SkillConfigVO) : Vector2D
      {
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc4_:Vector2D = Vector2D.zero;
         var _loc5_:PlayerEntity = this.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc3_ = this.position.clone();
            _loc3_.x += param1.x * this.direction;
            _loc3_.y += param1.y;
            _loc4_ = _loc2_.subtract(_loc3_);
         }
         return _loc4_;
      }
      
      private function addattack1() : void
      {
         var _loc2_:Vector2D = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc3_:PlayerEntity = this.getHatredEntity();
         var _loc1_:Number = 0;
         if(_loc3_)
         {
            _loc2_ = getTargetDis(skillConfigVo);
            _loc1_ = _loc2_.angle;
         }
         var _loc4_:SkillConfigVO = skillConfigVo.clone();
         _loc4_.shootThrough = 1;
         _loc4_.shootSpeedX = Math.cos(_loc1_) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedY = Math.cos(_loc1_) * _loc4_.shootSpeedX;
         _attack1_1 = addSKillEntity("attack1_1",_loc4_,this.position.clone(),false,this.userVo.campId,1,20,20);
         _attack1_1.body.shapes.at(0).material = Material.ice();
         _attack1_1.body.shapes.at(0).filter.collisionGroup = 128;
         _attack1_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
      }
      
      private function addattack2() : void
      {
         var _loc6_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc4_:Number = NaN;
         var _loc1_:* = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc3_:Number = 0;
         var _loc2_:Array = [new Vector2D(5,-299),new Vector2D(112,-265),new Vector2D(165,-163),new Vector2D(153,-43),new Vector2D(52,12),new Vector2D(-72,16),new Vector2D(-169,-67),new Vector2D(-167,-182),new Vector2D(-101,-277)];
         var _loc5_:SkillConfigVO = skillConfigVo.clone();
         _loc5_.shootFrame = -1;
         _loc5_.arrow = 0;
         _loc5_.shootThrough = 1;
         _loc5_.shootTime = 0;
         _loc5_.shootSpeedX = _loc5_.shootSpeedY = 0;
         var _loc8_:Vector2D = this.position.clone();
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc4_ = BattleModelManager.getIns().getRandom();
            _loc8_ = this.position.clone();
            _loc8_.x = _loc8_.x + _loc2_[_loc7_].x;
            _loc8_.y += _loc2_[_loc7_].y - 70;
            if(_loc4_ > 0.5)
            {
               _loc6_ = skillConfigVo.clone();
            }
            else
            {
               _loc6_ = skillConfigVo.subs[0].clone();
            }
            _loc6_.x = _loc2_[_loc7_].x;
            _loc6_.y = _loc2_[_loc7_].y - 70;
            if(_loc4_ > 0.5)
            {
               GameFrame.juggler.delayCall(addSKillEntity,(_loc7_ * 20 + 10) * 33,"attack2_1",_loc5_,_loc8_,false,0);
               GameFrame.juggler.delayCall(addattack2_2_4,(_loc7_ * 20 + 20) * 33,"attack2_2",_loc6_,_loc8_);
            }
            else
            {
               GameFrame.juggler.delayCall(addSKillEntity,(_loc7_ * 20 + 10) * 33,"attack2_3",_loc5_,_loc8_,false,0);
               GameFrame.juggler.delayCall(addattack2_2_4,(_loc7_ * 20 + 20) * 33,"attack2_4",_loc6_,_loc8_);
            }
            _loc7_++;
         }
      }
      
      private function addattack2_2_4(param1:String, param2:SkillConfigVO, param3:Vector2D) : void
      {
         var _loc5_:Vector2D = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc6_:PlayerEntity = this.getHatredEntity();
         var _loc4_:Number = 0;
         if(_loc6_)
         {
            _loc5_ = getTargetDis(param2);
            _loc4_ = _loc5_.angle;
            param2.x = param2.y = 0;
         }
         param2.shootSpeedY = Math.sin(_loc4_) * param2.shootSpeedX;
         param2.shootSpeedX = Math.cos(_loc4_) * param2.shootSpeedX;
         addSKillEntity(param1,param2,param3,true,this.userVo.campId);
      }
      
      private function addattack3() : void
      {
         var _loc1_:SkillEntity = null;
         var _loc2_:SkillConfigVO = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc4_:Vector2D = new Vector2D(this.screenRange.x + this.screenRange.width,0);
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = skillConfigVo.clone();
            _loc2_.x = _loc2_.y = 0;
            _loc2_.shootSpeedX *= -1;
            _loc1_ = addSKillEntity("attack3_1",_loc2_,_loc4_,true,this.userVo.campId);
            _loc4_.y += 230;
            _loc3_++;
         }
         _loc4_.x = this.screenRange.x;
         _loc4_.y = 200;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = skillConfigVo.clone();
            _loc2_.x = _loc2_.y = 0;
            _loc2_.shootSpeedX;
            _loc4_ = _loc4_.clone();
            GameFrame.juggler.delayCall(addSKillEntity,2000,"attack3_2",_loc2_,_loc4_.clone(),true,this.userVo.campId);
            _loc4_.y += 230;
            _loc3_++;
         }
      }
      
      private function addeffect1() : void
      {
         var _loc3_:Vector2D = null;
         var _loc1_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Array = [new Vector2D(75,335),new Vector2D(1125,335),new Vector2D(225,335),new Vector2D(975,335),new Vector2D(375,335),new Vector2D(825,335),new Vector2D(525,335),new Vector2D(675,335),new Vector2D(1275,335)];
         MathUtil.randArr(_loc2_);
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            _loc3_ = _loc2_[_loc1_];
            GameFrame.juggler.delayCall(addWarn,_loc1_ * 500,_loc3_,_skillConfigVo1);
            _loc1_++;
         }
      }
      
      private function addeffect2() : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Array = [new Vector2D(75,335),new Vector2D(1125,335),new Vector2D(225,335),new Vector2D(975,335),new Vector2D(375,335),new Vector2D(825,335)];
         var _loc1_:Array = [500,500,1000,1000,1500,1500,2000,2000];
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc2_];
            GameFrame.juggler.delayCall(addWarn,_loc1_[_loc2_],_loc4_,_skillConfigVo2);
            _loc2_++;
         }
      }
      
      private function addeffect3() : void
      {
         var _loc3_:Vector2D = null;
         var _loc1_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Array = [new Vector2D(75,335),new Vector2D(225,335),new Vector2D(375,335),new Vector2D(525,335),new Vector2D(675,335),new Vector2D(825,335),new Vector2D(975,335),new Vector2D(1125,335)];
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc1_];
            GameFrame.juggler.delayCall(addWarn,_loc1_ * 500,_loc3_,_skillConfigVo3);
            _loc1_++;
         }
      }
      
      private function addeffect4() : void
      {
         var _loc3_:Vector2D = null;
         var _loc1_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Array = [new Vector2D(75,335),new Vector2D(225,335),new Vector2D(375,335),new Vector2D(525,335),new Vector2D(675,335),new Vector2D(825,335),new Vector2D(975,335),new Vector2D(1125,335)];
         _loc2_ = _loc2_.reverse();
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc1_];
            GameFrame.juggler.delayCall(addWarn,_loc1_ * 500,_loc3_,_skillConfigVo4);
            _loc1_++;
         }
      }
      
      private function addeffect5() : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Array = [new Vector2D(75,335),new Vector2D(225,335),new Vector2D(375,335),new Vector2D(525,335),new Vector2D(675,335),new Vector2D(825,335),new Vector2D(975,335),new Vector2D(1125,335)];
         var _loc1_:Array = [500,1500,500,1500,500,1500,500,1500];
         _loc2_ = _loc3_.length - 1;
         while(_loc2_ >= 0)
         {
            _loc4_ = _loc3_[_loc2_];
            GameFrame.juggler.delayCall(addWarn,_loc1_[_loc2_],_loc4_,_skillConfigVo5);
            _loc2_--;
         }
      }
      
      private function addeff1_1(param1:Vector2D, param2:SkillConfigVO, param3:MovieClip) : SkillEntity
      {
         if(param3 && param3.parent && param3.parent.contains(param3))
         {
            param3.parent.removeChild(param3);
         }
         if(deleted || isDie)
         {
            return null;
         }
         var _loc4_:SkillEntity = addSKillEntity("effect1_1",param2,param1,true,this.userVo.campId,1,2,2,1000,Skill3581_1);
         _loc4_.updateDirection(1);
         BattleMap.Ins.swapManLayerChild();
         return _loc4_;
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
         if(Enabled == false || getIsAttacking())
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
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo5)
            {
               _skillConfigVo5 = _skillConfigVo;
            }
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
         else if(param1 == 43)
         {
            _nowMc = mc_attack3;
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
      
      private function addWarn(param1:Vector2D, param2:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Class = AssetManager.getIns().getClass(url,"effect1_1");
         var _loc4_:MovieClip = new _loc3_();
         _loc4_.mouseEnabled = _loc4_.mouseChildren = false;
         _loc4_.cacheAsBitmap = true;
         param1.x += this.screenRange.x;
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         BattleMap.Ins.addChild(_loc4_);
         GameFrame.juggler.delayCall(addeff1_1,500,param1,param2,_loc4_);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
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

