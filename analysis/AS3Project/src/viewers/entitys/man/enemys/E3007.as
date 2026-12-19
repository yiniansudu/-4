package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3007 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _mouse2:MovieClip;
      
      private var _mouse1:MovieClip;
      
      private var _mouse1Pos:Vector2D;
      
      private var _mouse2Pos:Vector2D;
      
      private var url:String;
      
      private var _isR:Boolean;
      
      private var _e3012:E3012;
      
      private var _mcEye1:MovieClip;
      
      private var _mcEye2:MovieClip;
      
      private var _mcEye3:MovieClip;
      
      private var _appearMc:MovieClip;
      
      private var mc_none:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var _targetPos:Vector2D;
      
      public function E3007()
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
         ca = AssetManager.getIns().getClass(url,"mc_none");
         mc_none = new ca();
         Sprite(this._display.getChildAt(0)).addChildAt(mc_none,0);
         _mouse1 = mc_none.mcMouse1;
         _mouse2 = mc_none.mcMouse2;
         _mcEye1 = mc_none.mcEye1;
         _mcEye2 = mc_none.mcEye2;
         _mcEye3 = mc_none.mcEye3;
         _mouse1.stop();
         _mouse2.stop();
         _mcEye1.addFrameScript(_mcEye1.totalFrames - 1,function():void
         {
            _mcEye1.stop();
         });
         _mcEye2.addFrameScript(_mcEye2.totalFrames - 1,function():void
         {
            _mcEye2.stop();
         });
         _mcEye3.addFrameScript(_mcEye3.totalFrames - 1,function():void
         {
            _mcEye3.stop();
         });
         _mcEye1.gotoAndStop(_mcEye1.totalFrames);
         _mcEye2.gotoAndStop(_mcEye2.totalFrames);
         _mcEye3.gotoAndStop(_mcEye3.totalFrames);
         _mouse1Pos = this.position.clone();
         _mouse1Pos.x += _mouse1.x;
         _mouse1Pos.y += _mouse1.y;
         _mouse2Pos = this.position.clone();
         _mouse2Pos.x += _mouse2.x;
         _mouse2Pos.y += _mouse2.y;
         isReadyCanAI = true;
         _isR = true;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.gravMass = 0;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc2_:Number = NaN;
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
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(_skillConfigVo.shootFrame > 0)
            {
               this["_mouse1"].play();
               this["_mcEye1"].play();
               setTimeout(eff12,_skillConfigVo.shootFrame * 33,1,_skillConfigVo);
               _loc3_ = this.userVo.getHatredEntity();
               if(!_loc3_)
               {
                  _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               }
               _targetPos = _loc3_.position.clone();
            }
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(_skillConfigVo.shootFrame > 0)
            {
               _loc2_ = _skillConfigVo.shootFrame * 33;
               this["_mouse2"].play();
               this["_mcEye2"].play();
               setTimeout(eff12,_loc2_,2,_skillConfigVo);
               _loc3_ = this.userVo.getHatredEntity();
               if(!_loc3_)
               {
                  _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               }
               _targetPos = _loc3_.position.clone();
            }
            onAttacking();
         }
         else if(param1 == 73)
         {
            if(_e3012 && _e3012.removed == false)
            {
               return;
            }
            _e3012 = null;
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            skill3();
            onAttacking();
            _mcEye3.gotoAndPlay(1);
         }
      }
      
      private function eff12(param1:*, param2:SkillConfigVO) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         _skillConfigVo = param2;
         skill12(param1,param2);
         onAttacking();
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      protected function skill12(param1:int, param2:SkillConfigVO) : void
      {
         param2 = param2.clone();
         var _loc6_:Vector2D = this["_mouse" + param1 + "Pos"];
         var _loc5_:Vector2D = _targetPos;
         var _loc4_:Vector2D = _loc5_.subtract(_loc6_);
         _loc4_ = _loc4_.normalize();
         var _loc3_:Number = param2.shootSpeedX;
         _loc4_ = _loc4_.multiply(_loc3_);
         param2.shootSpeedX = _loc4_.x;
         param2.shootSpeedY = _loc4_.y;
         addSKillEntity("arrow1",param2,_loc6_,true,this.userVo.campId,1,2,2,this.layerIndex + 1);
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
         _e3012 = param1 as E3012;
      }
      
      private function addFlyAxe() : void
      {
         var _loc2_:MonsterConfigVO = ManModelManager.getIns().getManById(3012,"monster") as MonsterConfigVO;
         _loc2_.clone();
         var _loc1_:UserVO = UserVO.buildFrom(_loc2_);
         _loc1_.type = "monster";
         _loc1_.charID = _loc2_.id;
         _loc1_.configVo = _loc2_;
         _loc1_.campId = 2;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x = 0;
         _loc3_.y -= 300;
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc1_,
            "pos":_loc3_,
            "birthId":-1
         });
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
         if(mc_none)
         {
            mc_none.parent.removeChild(mc_none);
            mc_none = null;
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

