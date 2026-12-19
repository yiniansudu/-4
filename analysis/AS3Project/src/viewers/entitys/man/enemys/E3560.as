package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3560 extends MonsterEntity
   {
      
      private var mc_dead:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var url:String;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_run:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect1_1:MovieClip;
      
      private var mc_walk:MovieClip;
      
      private var _isR:Boolean;
      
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
      
      private var _dead:Boolean;
      
      public function E3560()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc2_:int = 0;
         super.setPhysicsBody(param1);
         _loc2_ = 0;
         while(_loc2_ < param1.shapes.length)
         {
            param1.shapes.at(_loc2_).filter.collisionMask = 0x0800 | 0x0100;
            _loc2_++;
         }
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
         if(_dead)
         {
            if(this.body)
            {
               this.body.velocity = new Vec2(this.userVo.walkSpeed * this.direction,0);
            }
         }
         else
         {
            super.advanceTime(param1);
         }
         if(this.position.x >= this.screenRange.x + this.screenRange.width)
         {
            destory();
         }
         if(this.position.x <= this.screenRange.x)
         {
            destory();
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
         ca = AssetManager.getIns().getClass(url,"mc_effect1_1");
         mc_effect1_1 = new ca();
         mc_effect1_1.stop();
         scaleMc(mc_effect1_1);
         mc_effect1_1.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               drop();
               if(mc_effect1_1.parent && mc_effect1_1.parent.contains(mc_effect1_1))
               {
                  mc_effect1_1.parent.removeChild(mc_effect1_1);
               }
            };
         })());
         ca = AssetManager.getIns().getClass(url,"mc_walk");
         mc_walk = new ca();
         mc_walk.stop();
         scaleMc(mc_walk);
         ca = AssetManager.getIns().getClass(url,"mc_runNormal");
         mc_run = new ca();
         mc_run.stop();
         scaleMc(mc_run);
         mc_effect1.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               toRun();
            };
         })());
         isReadyCanAI = true;
         _isR = true;
         changeAction(1);
         startGO();
      }
      
      private function drop() : void
      {
         var _loc1_:* = null;
         if(!GameFrame.juggler || BattleMap.Ins && BattleMap.Ins.isDeleted || !BattleMap.Ins)
         {
            if(mc_effect1_1)
            {
               mc_effect1_1.gotoAndStop(1);
            }
            return;
         }
         this.userVo.updateHP(-this.userVo.hpMax,false);
      }
      
      private function startGO() : void
      {
         changeAction(2);
         if(this.direction == 1)
         {
            walkTo(this.screenRange.x + this.screenRange.width + 100,this.position.y);
         }
         else
         {
            walkTo(this.screenRange.x - 100,this.position.y);
         }
         GameFrame.juggler.delayCall(toAttack,1000 + Math.random() * 3000,71);
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc2_:* = null;
         removeAI();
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
         if(param1 == 71)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo1)
            {
               _skillConfigVo1 = _skillConfigVo;
            }
            onAttacking();
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      override public function getCollidedWidth(param1:ICollide) : Boolean
      {
         return false;
      }
      
      override public function canCollide() : Boolean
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
            mc_effect1_1.gotoAndPlay(1);
            scaleMc(mc_effect1_1);
            Sprite(this._display.getChildAt(0)).addChild(mc_effect1_1);
            _isAttack = true;
         }
         else if(param1 == 2)
         {
            isReadyCanAI = false;
            _nowMc = mc_walk;
         }
         else if(param1 == 3)
         {
            isReadyCanAI = false;
            _nowMc = mc_run;
         }
         else if(param1 == 1)
         {
            isReadyCanAI = false;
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
      
      override public function toDie() : void
      {
         super.toDie();
      }
      
      override protected function hide(param1:Number) : void
      {
         _dead = true;
         toRun();
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
      }
      
      override public function toRun() : void
      {
         if(!GameFrame.juggler || BattleMap.Ins && (BattleMap.Ins.isComplete || BattleMap.Ins.isDeleted) || !BattleMap.Ins)
         {
            return;
         }
         if(this.position.x <= this.screenRange.x + this.screenRange.width / 2)
         {
            updateDirection(-1);
         }
         else
         {
            updateDirection(1);
         }
         changeAction(3);
         if(this.direction == 1)
         {
            walkTo(this.screenRange.x + this.screenRange.width + 100,this.position.y);
         }
         else
         {
            walkTo(this.screenRange.x - 100,this.position.y);
         }
      }
      
      override public function get isHurting() : Boolean
      {
         return false;
      }
      
      override protected function onDieAfterVel() : void
      {
      }
   }
}

