package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3042 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var url:String;
      
      private var _isR:Boolean;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var _targetPos:Vector2D;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
      private var _nowMc:MovieClip;
      
      public function E3042()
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
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_appear");
         _appearMc = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChild(_appearMc);
         _appearMc.addFrameScript(_appearMc.totalFrames - 1,start);
      }
      
      private function start() : void
      {
         var ca:Class;
         _appearMc.stop();
         _appearMc.parent.removeChild(_appearMc);
         _appearMc = null;
         if(!_nowAnimation)
         {
         }
         ca = AssetManager.getIns().getClass(url,"mc_idle");
         mc_idle = new ca();
         ca = AssetManager.getIns().getClass(url,"mc_effect1");
         mc_effect1 = new ca();
         mc_effect1.stop();
         ca = AssetManager.getIns().getClass(url,"mc_effect2");
         mc_effect2 = new ca();
         mc_effect2.stop();
         ca = AssetManager.getIns().getClass(url,"mc_effect3");
         mc_effect3 = new ca();
         mc_effect3.stop();
         mc_effect1.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect2.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect3.addFrameScript(mc_effect1.totalFrames - 1,(function():*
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
         var _loc2_:* = null;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:* = null;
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
            _loc3_ = _skillConfigVo;
            GameFrame.juggler.delayCall(addeff1_1,660,_loc3_,[-41,75,1,this.layerIndex + 15]);
            GameFrame.juggler.delayCall(addeff1_1,726,_loc3_,[-203,44,0.8,this.layerIndex + 14]);
            GameFrame.juggler.delayCall(addeff1_1,792,_loc3_,[138,54,0.52,this.layerIndex + 13]);
            onAttacking();
         }
         else if(param1 == 72)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            skill2();
            onAttacking();
         }
         else if(param1 == 73)
         {
            changeAction(param1);
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            skill3();
            onAttacking();
         }
      }
      
      private function addeff1_1(param1:SkillConfigVO, param2:Array) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.x = _loc4_.x + param2[0];
         _loc4_.y += param2[1];
         var _loc3_:SkillEntity = addSKillEntity("effect1_1",param1,_loc4_,false,2,1,2,2,param2[3]);
         _loc3_.display.scaleX = _loc3_.display.scaleY = param2[2];
         BattleMap.Ins.swapManLayerChild();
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
         else if(param1 == 1)
         {
            _nowMc = mc_idle;
         }
         _nowMc.gotoAndPlay(1);
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
         _skillConfigVo = null;
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         var _loc1_:SkillConfigVO = _skillConfigVo;
      }
      
      override protected function skill3() : void
      {
         var _loc3_:int = 0;
         super.skill3();
         var _loc2_:SkillConfigVO = _skillConfigVo;
         var _loc1_:Array = [{
            "x":774,
            "y":-714,
            "f":35
         },{
            "x":368,
            "y":-831,
            "f":37
         },{
            "x":468,
            "y":-634,
            "f":41
         },{
            "x":-123,
            "y":-852,
            "f":41
         },{
            "x":-287,
            "y":-895,
            "f":41
         },{
            "x":-381,
            "y":-726,
            "f":44
         },{
            "x":92,
            "y":-759,
            "f":47
         },{
            "x":774,
            "y":-714,
            "f":49
         },{
            "x":92,
            "y":-759,
            "f":53
         }];
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            _loc2_ = _loc2_.clone();
            _loc2_.shootSpeedY = 100 + Math.random() * 50;
            GameFrame.juggler.delayCall(addeff3_1,_loc1_[_loc3_].f * 33,_loc1_[_loc3_],_loc2_);
            _loc3_++;
         }
      }
      
      private function addeff3_1(param1:Object, param2:SkillConfigVO) : void
      {
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += param1.x;
         _loc3_.y += param1.y;
         addSKillEntity("effect3_1",param2,_loc3_,true,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         var _loc1_:SkillConfigVO = _skillConfigVo.clone();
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
         param1 = 1;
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
   }
}

