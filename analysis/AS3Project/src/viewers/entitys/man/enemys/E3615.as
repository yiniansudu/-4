package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.AttackInfoVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3615 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var mc_dead:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_attack1:MovieClip;
      
      private var mc_attack2:MovieClip;
      
      private var mc_attack3:MovieClip;
      
      private var _isR:Boolean;
      
      private var _nowDir:int;
      
      private var _ind:int = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect2:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff3_1:SkillEntity;
      
      private var _eff3_1s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _onEffect3Time:Object = {};
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _mask:Bitmap;
      
      private var _sonPos:Vector2D;
      
      private var _sons5:Vector.<Entity> = new Vector.<Entity>();
      
      private var _skillConfigVoAttack1:SkillConfigVO;
      
      private var _skillConfigVoAttack2:SkillConfigVO;
      
      private var _skillConfigVoAttack3:SkillConfigVO;
      
      private var mc_hurtStand:MovieClip;
      
      public function E3615()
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
         mc_effect1.addFrameScript(29,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect11();
            };
         })());
         mc_effect2.addFrameScript(17,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect21();
            };
         })());
         mc_effect2.addFrameScript(17,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect22();
            };
         })());
         mc_effect3.addFrameScript(28,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addeffect31();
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
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            if(!_skillConfigVoAttack3)
            {
               _skillConfigVoAttack3 = _skillConfigVo;
            }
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
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = 0;
         super.addHurtEffect(param1);
         _hurtEffectAll.x = 0;
         if(_nowMc && _nowMc.mc_hurtcen)
         {
            _nowMc.mc_hurtcen.addChild(_hurtEffectAll);
         }
         if(_nowMc)
         {
            _nowMc.addChild(this.mc_hurtStand);
            this.mc_hurtStand.gotoAndPlay(1);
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
      
      private function addeffect11() : void
      {
         if(this.deleted || this.isDie)
         {
            return;
         }
         if(currentActionState != 71)
         {
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = _skillConfigVo1.clone();
         this.addSKillEntity(_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
      }
      
      private function addeffect21() : void
      {
         if(this.deleted || this.isDie)
         {
            return;
         }
         if(currentActionState != 72)
         {
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = _skillConfigVo2.clone();
         this.addSKillEntity(_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId,1,2,2,-1,null,1);
      }
      
      private function addeffect22() : void
      {
         if(this.deleted || this.isDie)
         {
            return;
         }
         if(currentActionState != 72)
         {
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = _skillConfigVo2.clone();
         this.addSKillEntity(_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId,1,2,2,-1,null,-1);
      }
      
      private function addeffect31() : void
      {
         if(this.deleted || this.isDie)
         {
            return;
         }
         if(currentActionState != 73)
         {
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = _skillConfigVo3.clone();
         this.addSKillEntity(_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:* = null;
         var _loc15_:* = null;
         var _loc17_:* = null;
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override protected function hurt() : void
      {
         super.hurt();
         if(_nowAnimation)
         {
            _nowAnimation.loop = false;
         }
      }
   }
}

