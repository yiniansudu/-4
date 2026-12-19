package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3267_2;
   
   public class E3267 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var url:String;
      
      private var _isR:Boolean;
      
      private var _e3012:E3012;
      
      private var _appearMc:MovieClip;
      
      private var mc_idle:MovieClip;
      
      private var mc_effect1:MovieClip;
      
      private var mc_effect2:MovieClip;
      
      private var mc_effect3:MovieClip;
      
      private var mc_effect4:MovieClip;
      
      private var mc_effect5:MovieClip;
      
      private var _nowMc:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var _targetPos:Vector2D;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3267()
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
      
      override public function advanceTime(param1:Number) : void
      {
         this._buff_ba_ti = true;
         super.advanceTime(param1);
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
         ca = AssetManager.getIns().getClass(url,"mc_effect4");
         mc_effect4 = new ca();
         mc_effect4.stop();
         ca = AssetManager.getIns().getClass(url,"mc_effect5");
         mc_effect5 = new ca();
         mc_effect5.stop();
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
         mc_effect4.addFrameScript(mc_effect1.totalFrames - 1,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               changeAction(1);
            };
         })());
         mc_effect5.addFrameScript(mc_effect1.totalFrames - 1,(function():*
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
         if(!_isR)
         {
            return;
         }
         changeAction(param1);
         _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
         if(param1 == 71)
         {
            addSKillEntity("effect1_1",_skillConfigVo,this.position,false,this.userVo.campId);
         }
         else if(param1 == 72)
         {
            skill2();
            onAttacking();
         }
         else if(param1 == 73)
         {
            skill3();
         }
         else if(param1 == 74)
         {
            skill4();
         }
         else if(param1 == 75)
         {
            skill5();
         }
         onAttacking();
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
         _nowMc.cacheAsBitmap = true;
         _nowMc.mouseEnabled = _nowMc.mouseChildren = false;
         Sprite(this._display.getChildAt(0)).addChildAt(_nowMc,0);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc6_:Vector2D = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = _skillConfigVo;
         }
         super.skill2();
         var _loc1_:Array = [{
            "x":-180,
            "y":-305
         },{
            "x":-165,
            "y":-291
         },{
            "x":-132,
            "y":-285
         },{
            "x":-90,
            "y":-280
         }];
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc2_ = _skillConfigVo2.clone();
            _loc2_.shootSpeedX = _skillConfigVo2.shootSpeedX * (4 - _loc5_);
            _loc2_.shootSpeedX *= -1;
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + _loc1_[_loc5_].x;
            _loc6_.y += _loc1_[_loc5_].y;
            GameFrame.juggler.delayCall(addeff2_1,561 + (4 - _loc5_) * 50,_loc2_,_loc6_);
            _loc5_++;
         }
         var _loc3_:Array = [{
            "x":180,
            "y":-305
         },{
            "x":165,
            "y":-291
         },{
            "x":132,
            "y":-285
         },{
            "x":90,
            "y":-280
         }];
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = _loc2_.clone();
            _loc2_.shootSpeedX = _skillConfigVo2.shootSpeedX * (4 - _loc4_);
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + _loc3_[_loc4_].x;
            _loc6_.y += _loc3_[_loc4_].y;
            GameFrame.juggler.delayCall(addeff2_1,561 + (4 - _loc4_) * 50,_loc2_,_loc6_);
            _loc4_++;
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc3_:SkillEntity = addSKillEntity("effect2_1",param1,param2,true,2,1,2,2,-1,Skill3267_2);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 2048;
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _skillConfigVo;
         }
         super.skill3();
         GameFrame.juggler.delayCall(addeff32,561);
      }
      
      private function addeff32() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
            _loc2_.y = 1110;
         }
         addSKillEntity("effect3_2",_skillConfigVo3,_loc2_,false,0);
         GameFrame.juggler.delayCall(addeff31,660,_loc2_);
      }
      
      private function addeff31(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect3_1",_skillConfigVo3,param1,false,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _skillConfigVo;
         }
         var _loc3_:Array = [500,600,700,800,900,1000,1100,1200,1300,1400,1500,1600];
         var _loc2_:Array = MathUtil.randNum(0,9);
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc5_]);
            _loc4_ = _skillConfigVo4.clone();
            _loc4_.shootSpeedY = 100 + Math.random() * 50;
            GameFrame.juggler.delayCall(addeff4_1,_loc5_ * 30 * 33,_loc4_,new Vector2D(_loc3_[_loc1_],-100));
            _loc5_++;
         }
      }
      
      private function addeff4_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect4_1",param1,param2,true,this.userVo.campId);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc2_:Vector2D = this.position.clone();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         GameFrame.juggler.delayCall(addeff5_1,825,_loc2_);
      }
      
      private function addeff5_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect5_1",_skillConfigVo5,param1,false,this.userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -250;
         super.addHurtEffect(param1);
         if(isDie || deleted)
         {
            return;
         }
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
      
      override public function toWalk() : void
      {
         _actionState = 1;
         _isAttack = false;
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
            if(_nowMc.parent.contains(_nowMc))
            {
               _nowMc.parent.removeChild(_nowMc);
            }
         }
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_dead");
         if(_loc1_)
         {
            mc_dead = new _loc1_();
            Sprite(this._display.getChildAt(0)).addChild(mc_dead);
            mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
         }
         else
         {
            this.destory();
         }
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

