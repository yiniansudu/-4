package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.BitmapUtils;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3422 extends MonsterEntity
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
      
      private var mc_attack1:MovieClip;
      
      private var mc_attack2:MovieClip;
      
      private var mc_attack3:MovieClip;
      
      private var _isR:Boolean;
      
      private var _nowDir:int;
      
      private var _tempEffect5poss:Vector.<Vector2D>;
      
      private var _ind:int = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff3_1:SkillEntity;
      
      private var _eff3_1s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _onEffect3Time:Object = {};
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3422()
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
         var _loc6_:int = 0;
         var _loc2_:SkillEntity = null;
         var _loc4_:Vector.<ICollide> = undefined;
         var _loc3_:Rectangle = null;
         var _loc7_:int = 0;
         var _loc5_:RoleEntity = null;
         if(_appearMc)
         {
            _appearMc.gotoAndStop(_appearMc.currentFrame + 1);
         }
         if(_nowMc)
         {
            _nowMc.gotoAndStop(_nowMc.currentFrame + 1);
         }
         super.advanceTime(param1);
         _loc6_ = 0;
         while(_loc6_ < _eff3_1s.length)
         {
            _loc2_ = _eff3_1s[_loc6_];
            if(_loc2_ && _loc2_.deleted == false)
            {
               if(this.userVo.campId == 1)
               {
                  _loc4_ = BattleModelManager.getIns().getCamp2();
               }
               else
               {
                  _loc4_ = BattleModelManager.getIns().getCamp1();
               }
               if(_loc4_ && _loc4_.length > 0)
               {
                  _loc3_ = new Rectangle(_loc2_.position.x - 75,_loc2_.position.y - 27.5,150,55);
                  _loc7_ = 0;
                  while(_loc7_ < _loc4_.length)
                  {
                     _loc5_ = _loc4_[_loc7_] as RoleEntity;
                     if(_loc5_ && _loc3_)
                     {
                        if(_onEffect3Time.hasOwnProperty(_loc5_.userVo.entitieId) == false)
                        {
                           _onEffect3Time[_loc5_.userVo.entitieId] = {};
                        }
                        if(_onEffect3Time[_loc5_.userVo.entitieId].hasOwnProperty(_loc2_.Id) == false)
                        {
                           _onEffect3Time[_loc5_.userVo.entitieId][_loc2_.Id] = 0;
                        }
                        if(_loc3_.intersects(new Rectangle(_loc5_.position.x - 20,_loc5_.position.y - 100,40,100)))
                        {
                           var _loc8_:Number = _loc2_.Id;
                           var _loc9_:Number = _onEffect3Time[_loc5_.userVo.entitieId][_loc8_] + 33;
                           _onEffect3Time[_loc5_.userVo.entitieId][_loc8_] = _loc9_;
                           if(_onEffect3Time[_loc5_.userVo.entitieId][_loc2_.Id] >= 500)
                           {
                              addeff3_2(_loc2_);
                              break;
                           }
                        }
                        else
                        {
                           _onEffect3Time[_loc5_.userVo.entitieId][_loc2_.Id] = 0;
                        }
                     }
                     _loc7_++;
                  }
               }
            }
            else
            {
               _eff3_1s.splice(_loc6_,1);
               _onEffect3Time = {};
            }
            _loc6_++;
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(param1 is RoleEntity)
         {
            if(param1.userVo.type == "role")
            {
               if(_effect1 && param3.id == _skillConfigVo1.id)
               {
                  BattleMap.Ins.setCameraToNext(null);
                  _effect1 = null;
               }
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
               if(_AI)
               {
                  stopAI(_AI);
               }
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
         mc_attack1.addFrameScript(24,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack1();
            };
         })());
         mc_attack2.addFrameScript(27,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack2();
            };
         })());
         mc_attack3.addFrameScript(31,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack31();
            };
         })());
         mc_attack3.addFrameScript(52,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack32();
            };
         })());
         mc_attack3.addFrameScript(68,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack33();
            };
         })());
         mc_attack3.addFrameScript(78,(function():*
         {
            var cc:Function;
            return cc = function():void
            {
               addattack34();
            };
         })());
         mc_effect1.addFrameScript(20,(function():*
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
               checkZhaoHuan2();
            };
         })());
         isReadyCanAI = true;
         _isR = true;
         changeAction(1);
      }
      
      private function checkZhaoHuan2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.checkZhaoHuan(_skillConfigVo2);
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
         if(param2.id == _skillConfigVo2.id)
         {
            param1.x = this.screenRange.x + 50 + BattleModelManager.getIns().getRandom() * (this.screenRange.width - 100);
            param1.y = 400 + BattleModelManager.getIns().getRandom() * 100;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      private function addattack1() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         _loc7_.x = _loc7_.x + -46;
         _loc7_.y += -399;
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addattack2() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc7_.x += -46;
            _loc7_.y += -422;
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
            _loc7_ = this.position.clone();
            _loc7_.x = _loc7_.x + 50;
            _loc7_.y += -422;
            _loc6_ = _skillConfigVo.clone();
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addattack31() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         _loc7_.x = _loc7_.x + -150;
         _loc7_.y += -442;
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addattack32() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         _loc7_.x = _loc7_.x + 191;
         _loc7_.y += -264;
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addattack33() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         _loc7_.x = _loc7_.x + -81;
         _loc7_.y += -158;
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addattack34() : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo.clone();
         var _loc7_:Vector2D = this.position.clone();
         _loc7_.x = _loc7_.x + 94;
         _loc7_.y += -155;
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc5_)
         {
            _loc2_ = _loc5_.position.clone();
            _loc2_.y -= 60;
            _loc4_ = _loc2_.subtract(new Vector2D(_loc7_.x,_loc7_.y));
            _loc3_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
            _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
            _loc1_ = addSKillEntity("attack1_1",_loc6_,_loc7_,false,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addeffect1() : void
      {
         var _loc3_:Vector2D = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc3_ = _loc1_.position.clone();
            _effect1 = addSKillEntity("effect1_1",_loc2_,_loc3_,false,this.userVo.campId);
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
         if(Enabled == false)
         {
            return;
         }
         if(currentActionState == 74)
         {
            return;
         }
         trace("toAttack=" + param1);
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
            _skillConfigVo = protectSkillConfigVo;
            skill4();
            onAttacking();
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D, param3:String) : void
      {
         if(isDie || deleted || !param1)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity(param3,param1,param2,true,this.userVo.campId);
      }
      
      private function addeff3_2(param1:SkillEntity) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(isDie || deleted)
         {
            return;
         }
         if(param1)
         {
            _loc2_ = _skillConfigVo3.clone();
            _loc2_.shootTime = 3000;
            addSKillEntity("effect3_4",_loc2_,param1.position,true,this.userVo.campId);
            param1.destory();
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
         }
         _nowMc.gotoAndStop(1);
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
      
      override protected function skill4() : void
      {
         GameFrame.juggler.delayCall(addeff4,858);
      }
      
      private function addeff4() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc2_:Vector2D = this.position.clone();
         if(_loc6_)
         {
            _loc2_.x = _loc6_.position.x;
         }
         var _loc4_:Number = this.screenRange.x + 320;
         var _loc3_:Number = this.screenRange.x + this.screenRange.width - 320;
         var _loc1_:Number = _loc2_.x;
         var _loc7_:Number = Math.abs(_loc1_ - _loc4_);
         var _loc5_:Number = Math.abs(_loc1_ - _loc3_);
         if(this.body)
         {
            if(_loc7_ > _loc5_)
            {
               this.bodyPosition.x = _loc4_;
            }
            else
            {
               this.bodyPosition.x = _loc3_;
            }
         }
      }
      
      private function addeff3_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:Vector2D = this.position.clone();
         _loc1_.y = 630;
         _loc1_.x = this.screenRange.x + 100 + (this.screenRange.width - 200) * BattleModelManager.getIns().getRandom();
         var _loc2_:SkillConfigVO = this._skillConfigVo3.clone();
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = 0;
         _loc2_.arrow = 0;
         _loc2_.shootFrame = -1;
         _loc2_.level = -2;
         _eff3_1 = addSKillEntity("effect3_2",_loc2_,_loc1_,true,this.userVo.campId);
         _eff3_1.updateDirection(1);
         _eff3_1s.push(_eff3_1);
      }
      
      private function addeff4_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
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
         var _loc9_:SkillConfigVO = this._skillConfigVo1.clone();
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
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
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
   }
}

