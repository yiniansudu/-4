package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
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
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3600 extends MonsterEntity
   {
      
      private var mc_dead:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_hurtStand:MovieClip;
      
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
      
      private var _effect2:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff3_1:SkillEntity;
      
      private var _eff3_1s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _onEffect3Time:Object = {};
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _mask:Bitmap;
      
      private var _sonPos:Vector2D;
      
      private var _sons5:Vector.<Entity> = new Vector.<Entity>();
      
      private var _skillConfigVoAttack1:SkillConfigVO;
      
      private var _skillConfigVoAttack2:SkillConfigVO;
      
      public function E3600()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         isReadyCanAI = false;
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
         }
      }
      
      private function scaleMc(param1:MovieClip) : void
      {
         param1.scaleX = this.direction;
         param1.mouseChildren = param1.mouseEnabled = false;
         param1.cacheAsBitmap = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(_nowMc)
         {
            _loc2_ = _nowMc.currentFrame + 1;
            if(_loc2_ > _nowMc.totalFrames)
            {
               _loc2_ = 0;
            }
            _nowMc.gotoAndStop(_loc2_);
         }
         if(_appearMc)
         {
            _loc2_ = _appearMc.currentFrame + 1;
            _appearMc.gotoAndStop(_loc2_);
         }
         if(_nowMc && _nowMc.mc_fire)
         {
            _nowMc.mc_fire.gotoAndStop(_nowMc.currentFrame);
         }
         check(_sons5);
      }
      
      private function check(param1:Vector.<Entity>) : void
      {
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_.isDie)
            {
               param1.splice(_loc3_,1);
               break;
            }
            _loc3_++;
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
         ca = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new ca();
         mc_walk.stop();
         scaleMc(mc_walk);
         ca = AssetManager.getIns().getClass(url,"mc_hurtStand");
         mc_hurtStand = new ca();
         mc_hurtStand.play();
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
         if(mc_attack1)
         {
            mc_attack1.addFrameScript(mc_attack1.totalFrames - 1,(function():*
            {
               var cc:Function;
               return cc = function():void
               {
                  changeAction(1);
               };
            })());
         }
         if(mc_attack2)
         {
            mc_attack2.addFrameScript(mc_attack2.totalFrames - 1,(function():*
            {
               var cc:Function;
               return cc = function():void
               {
                  changeAction(1);
               };
            })());
         }
         if(mc_attack3)
         {
            mc_attack3.addFrameScript(mc_attack3.totalFrames - 1,(function():*
            {
               var cc:Function;
               return cc = function():void
               {
                  changeAction(1);
               };
            })());
         }
         if(mc_attack1)
         {
            mc_attack1.addFrameScript(15,(function():*
            {
               var cc:Function;
               return cc = function():void
               {
                  checkZhaoHuanattack1();
               };
            })());
         }
         if(mc_attack2)
         {
            mc_attack2.addFrameScript(1,(function():*
            {
               var cc:Function;
               return cc = function():void
               {
                  addattack2();
               };
            })());
         }
         mc_effect1.addFrameScript(25,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect1();
            };
         })());
         mc_effect2.addFrameScript(19,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect2();
            };
         })());
         mc_effect3.addFrameScript(15,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               checkZhaoHuan3();
            };
         })());
         mc_effect4.addFrameScript(20,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               checkZhaoHuan4();
            };
         })());
         mc_effect5.addFrameScript(30,(function():*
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
         var _loc5_:Vector.<ICollide> = undefined;
         var _loc6_:int = 0;
         var _loc4_:RoleEntity = null;
         if(param2 == _skillConfigVoAttack1)
         {
            _loc5_ = BattleModelManager.getIns().getCamp1();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc4_ = RoleEntity(_loc5_[_loc6_]);
               if(_loc4_ && _loc4_.isDie == false)
               {
                  if(_loc4_.position.x > this.screenRange.width / 2)
                  {
                     param1.x = this.screenRange.x + 200;
                  }
                  else
                  {
                     param1.x = this.screenRange.x + this.screenRange.width - 200;
                  }
                  break;
               }
               _loc6_++;
            }
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(param1 is RoleEntity)
         {
            if(param1.userVo.type == "role")
            {
            }
         }
      }
      
      private function addattack1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
      }
      
      private function addattack2() : void
      {
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         _loc1_ = addSKillEntity("attack_2_1",skillConfigVo,this.position.clone(),false,this.userVo.campId);
      }
      
      private function addeffect1() : void
      {
         _skillConfigVo.shootFrame = -1;
         _skillConfigVo.arrow = 0;
         _skillConfigVo.shootTime = 0;
         _skillConfigVo.shootSpeedX = 0;
         _skillConfigVo.shootSpeedY = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo.clone();
         var _loc3_:Vector2D = this.position.clone();
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",_loc2_,_loc3_,false,this.userVo.campId);
         _loc2_ = _skillConfigVo.clone();
         _loc2_.x = _loc2_.y = 0;
         _loc1_ = addSKillEntity("effect1_2",_loc2_,_loc3_,false,this.userVo.campId);
      }
      
      private function addeffect2() : void
      {
         var _loc3_:Vector2D = null;
         _skillConfigVo.shootFrame = -1;
         _skillConfigVo.arrow = 0;
         _skillConfigVo.shootTime = 0;
         _skillConfigVo.shootSpeedX = 0;
         _skillConfigVo.shootSpeedY = 0;
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc3_ = _loc1_.position.clone();
            _effect2 = addSKillEntity("effect2_1",_loc2_,_loc3_,false,this.userVo.campId,2);
         }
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
            if(!_skillConfigVoAttack1)
            {
               _skillConfigVoAttack1 = _skillConfigVo;
            }
            onAttacking();
         }
         else if(param1 == 42)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            if(!_skillConfigVoAttack2)
            {
               _skillConfigVoAttack2 = _skillConfigVo;
            }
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
            if(!_skillConfigVo5)
            {
               _skillConfigVo5 = _skillConfigVo;
            }
            skill5();
            onAttacking();
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function checkZhaoHuanattack1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVoAttack1);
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
      
      private function checkZhaoHuan5() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVo5);
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D, param3:String) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity(param3,param1,param2,true,this.userVo.campId);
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
         else if(param1 == 2)
         {
            _nowMc = mc_walk;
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
         _sonPos = new Vector2D(this.screenRange.x + 50 + BattleModelManager.getIns().getRandom() * (this.screenRange.width - 100),0);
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
         if(_nowMc && _nowMc.mc_hurtcen)
         {
            mc_hurtStand.gotoAndPlay(1);
            _nowMc.mc_hurtcen.addChild(mc_hurtStand);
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
      
      override protected function walk() : void
      {
         if(!_isR)
         {
            return;
         }
         if(_actionState != 2)
         {
            _actionState = 2;
            changeAction(2);
         }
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
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:MonsterEntity = null;
         super.addSon(param1);
         if(param1 is E3385)
         {
            _sons5.push(param1);
         }
         if(_sons5.length > 3)
         {
            _loc2_ = _sons5.shift() as MonsterEntity;
            _loc2_.goToDie();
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
            toAttack(43);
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

