package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.FloorItemEntity;
   
   public class E3021 extends MonsterEntity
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
      
      private var _muTou1:FloorItemEntity;
      
      private var _muTou2:FloorItemEntity;
      
      private var _muTou3:FloorItemEntity;
      
      private var _muTou4:FloorItemEntity;
      
      private var _mutouPosArr:Array = [{
         "x":-255,
         "y":58,
         "has":false
      },{
         "x":-85,
         "y":58,
         "has":false
      },{
         "x":85,
         "y":58,
         "has":false
      },{
         "x":255,
         "y":58,
         "has":false
      }];
      
      private var duarr:Array = [];
      
      public function E3021()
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
         mc_effect2 = mc_effect1;
         ca = AssetManager.getIns().getClass(url,"mc_effect3");
         mc_effect3 = new ca();
         mc_effect3.stop();
         mc_effect4 = mc_effect3;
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
         var _loc3_:* = null;
         var _loc4_:SkillConfigVO = null;
         var _loc8_:Vector2D = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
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
            _loc4_ = _skillConfigVo.clone();
            _loc2_ = [{
               "x":-180,
               "y":-255
            },{
               "x":-165,
               "y":-225
            },{
               "x":-132,
               "y":-189
            },{
               "x":-90,
               "y":-166
            }];
            _loc7_ = 0;
            while(_loc7_ < 4)
            {
               _loc4_ = _loc4_.clone();
               _loc4_.shootSpeedX = _skillConfigVo.shootSpeedX * (4 - _loc7_);
               _loc8_ = this.position.clone();
               _loc8_.x = _loc8_.x + _loc2_[_loc7_].x;
               _loc8_.y += _loc2_[_loc7_].y;
               setTimeout(addeff1_1,1000 + _loc7_ * 100,_loc4_,_loc8_);
               _loc7_++;
            }
            mc_effect1.mcCB1.visible = true;
            mc_effect1.mcCB2.visible = false;
            if(mc_effect1.mcZhu1)
            {
               mc_effect1.mcZhu1.visible = true;
            }
            if(mc_effect1.mcZhu2)
            {
               mc_effect1.mcZhu2.visible = false;
            }
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            changeAction(param1);
            mc_effect1.mcCB1.visible = false;
            mc_effect1.mcCB2.visible = true;
            if(mc_effect1.mcZhu1)
            {
               mc_effect1.mcZhu1.visible = false;
            }
            if(mc_effect1.mcZhu2)
            {
               mc_effect1.mcZhu2.visible = true;
            }
            _loc4_ = _skillConfigVo.clone();
            _loc5_ = [{
               "x":180,
               "y":-255
            },{
               "x":165,
               "y":-225
            },{
               "x":132,
               "y":-189
            },{
               "x":90,
               "y":-166
            }];
            _loc6_ = 0;
            while(_loc6_ < 4)
            {
               _loc4_ = _loc4_.clone();
               _loc4_.shootSpeedX = _skillConfigVo.shootSpeedX * (4 - _loc6_);
               _loc8_ = this.position.clone();
               _loc8_.x = _loc8_.x + _loc5_[_loc6_].x;
               _loc8_.y += _loc5_[_loc6_].y;
               setTimeout(addeff1_1,1000 + _loc6_ * 100,_loc4_,_loc8_);
               _loc6_++;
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
      }
      
      private function addeff1_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc3_:SkillEntity = addSKillEntity("effect1_1",param1,param2,true,2,1,2,2,this.layerIndex + 2);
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
      
      override protected function skill3() : void
      {
         var _loc6_:int = 0;
         super.skill3();
         var _loc13_:Array = MathUtil.randNum(0,3);
         var _loc11_:int = -1;
         _loc6_ = 0;
         while(_loc6_ < _loc13_.length)
         {
            if(_mutouPosArr[_loc13_[_loc6_]].has == false)
            {
               _loc11_ = int(_loc13_[_loc6_]);
               break;
            }
            _loc6_++;
         }
         if(_loc11_ == -1)
         {
            return;
         }
         var _loc12_:SkillConfigVO = _skillConfigVo;
         _mutouPosArr[_loc11_].has = true;
         var _loc7_:int = Math.random() * 3 + 1;
         var _loc2_:String = "effect3_" + _loc7_;
         var _loc8_:Vector2D = this.position.clone();
         _loc8_.x = _loc8_.x + _mutouPosArr[_loc11_].x;
         _loc8_.y += _mutouPosArr[_loc11_].y + _loc12_.y;
         var _loc9_:Vector.<Texture> = _assetDict["ac"][_loc2_];
         var _loc4_:Vector.<Texture> = new Vector.<Texture>();
         _loc4_.push(_loc9_[_loc9_.length - 1]);
         var _loc3_:Class = AssetManager.getIns().getClass(url,"mc_mu" + _loc7_);
         var _loc10_:MovieClip = new _loc3_();
         var _loc14_:BitmapData = new BitmapData(_loc10_.width,_loc10_.height,true,0);
         _loc14_.draw(_loc10_);
         var _loc5_:FloorItemEntity = new FloorItemEntity(_loc4_,_loc14_);
         _loc5_.position = _loc8_.clone();
         _loc5_.setPhysicsBody(null);
         _loc5_.setWhoOn(1 | 2);
         _loc5_.setLayerIndex(this.layerIndex + 1);
         BattleMap.Ins.addChild1(_loc5_.display);
         BattleModelManager.getIns().addEntity(_loc5_,0);
         _loc8_.y -= _loc12_.y;
         var _loc1_:SkillEntity = addSKillEntity(_loc2_,_loc12_,_loc8_,false,userVo.campId,1,2,2,this.layerIndex + 1);
         setTimeout(removeMuTou,10000,_loc1_,_loc5_,_loc11_);
      }
      
      override protected function skill4() : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Vector2D = null;
         var _loc1_:SkillEntity = null;
         super.skill4();
         var _loc4_:SkillConfigVO = _skillConfigVo.clone();
         var _loc2_:Vector.<Vector2D> = new Vector.<Vector2D>();
         var _loc6_:Vector2D = this.position.clone();
         _loc5_ = 0;
         while(_loc5_ < 7)
         {
            _loc2_.push(new Vector2D(_loc6_.x + _loc5_ * 120,_loc6_.y));
            _loc2_.push(new Vector2D(_loc6_.x - _loc5_ * 120,_loc6_.y));
            _loc5_++;
         }
         var _loc3_:Array = MathUtil.randNum(0,_loc2_.length - 1);
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc7_ = _loc2_[_loc3_[_loc8_]];
            _loc1_ = addSKillEntity("effect4_1",_loc4_,_loc7_,true,this.userVo.campId,1,2,2,1);
            duarr.push(_loc1_);
            _loc8_++;
         }
      }
      
      private function removeMuTou(param1:SkillEntity, param2:FloorItemEntity, param3:int) : void
      {
         if(deleted)
         {
         }
         _mutouPosArr[param3].has = false;
         param1.destory();
         BattleModelManager.getIns().removeEntityByUid(param1.Id,false);
         param2.destory();
         BattleModelManager.getIns().removeEntityByUid(param2.Id,false);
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
         var _loc2_:int = 0;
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
         _loc2_ = 0;
         while(_loc2_ < duarr.length)
         {
            if(duarr[_loc2_])
            {
               duarr[_loc2_].destory();
            }
            _loc2_++;
         }
         duarr = null;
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

