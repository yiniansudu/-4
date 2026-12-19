package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.skills.SkillParam;
   import models.skills.SkillSummon;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.skywars.RigidBody;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   import viewers.entitys.prefabs.Prefab;
   
   public class E4060 extends MonsterEntity
   {
      
      private var oldState:int;
      
      private var _wait:Boolean;
      
      private var otherBoss:MonsterEntity;
      
      private var summonCfg:Object;
      
      private var ef_hurtStandBones:Vector.<Bone> = new Vector.<Bone>();
      
      private var _delay:DelayedCall;
      
      private var currAttack1PosIndex:int = -1;
      
      private var att1pos:Object = {};
      
      private var att1sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var hasSummonBoss1:Boolean;
      
      private var parent:E4059;
      
      private var summonDealyTime:int;
      
      private var summonLifeTime:int;
      
      private var currDelayTime:int;
      
      private var currSonIndex:int;
      
      private var _changeSkillIds:Array;
      
      private var _currSon:MonsterEntity;
      
      private var summonSkillCfg:Object;
      
      private var wallCfg:Object;
      
      private var wall:RigidBody;
      
      private var wallEndPos:Vector2D;
      
      public function E4060()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.summonCfg = this.userVo.configVo.param2.summon;
               this.summonSkillCfg = this.userVo.configVo.param2.summonSkill;
               this.summonDealyTime = this.userVo.configVo.param2.summonDealyTime;
               this.summonLifeTime = this.userVo.configVo.param2.summonLifeTime;
               this.wallCfg = this.userVo.configVo.param2.wall;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(this.summonDealyTime < 1)
         {
            this.summonDealyTime = 10000;
         }
         if(this.summonLifeTime < 1)
         {
            this.summonLifeTime = 10000;
         }
         if(!wallCfg)
         {
            wallCfg = {
               "width":44,
               "height":500,
               "offsetX":-100,
               "offsetY":0
            };
         }
         this.currDelayTime = this.summonDealyTime;
         this._direction = -1;
         this.createWall();
      }
      
      private function createWall() : void
      {
         var _loc3_:ObjectVO = new ObjectVO();
         _loc3_.name = this.userVo.name + this.userVo.entitieId;
         _loc3_.width = this.wallCfg.width;
         _loc3_.height = this.wallCfg.height;
         _loc3_.x = this.position.x + this.wallCfg.offsetX - _loc3_.width / 2;
         _loc3_.y = this.position.y + this.wallCfg.offsetY - _loc3_.height / 2;
         _loc3_.properties = new Dictionary();
         _loc3_.properties.bodyType = "kc";
         _loc3_.properties.addPrefab = true;
         var _loc1_:String = _loc3_.properties.bodyType;
         var _loc4_:Vector2D = _loc3_.getCenter();
         this.wallEndPos = _loc4_.clone();
         var _loc2_:RigidBody = new RigidBody(_loc1_,new Vector2D(1200 + _loc3_.width / 2,_loc4_.y));
         _loc2_.addBoxCollider(0,0,_loc3_.width,_loc3_.height);
         this.wall = _loc2_;
         _loc2_.setMaterial(_loc3_.properties);
         _loc2_.Awake();
         _loc2_.body.userData.data.group = _loc3_.type;
         _loc2_.collisionGroup = 1024;
         if(_loc3_.properties.addPrefab)
         {
            if(_loc3_.properties.hasOwnProperty("active"))
            {
               _loc2_.active = _loc3_.properties.active;
            }
            _loc2_.name = _loc3_.name;
            Prefab.add(_loc2_);
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = ["ef_hurtStand","ef_hurtStand1","ef_hurtStand2","ef_hurtStand3"];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = this._armature.getBone(_loc1_[_loc3_]);
               if(_loc2_)
               {
                  _loc2_.visible = false;
                  ef_hurtStandBones.push(_loc2_);
               }
               _loc3_++;
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         super.advanceTime(param1);
         var _loc2_:Number = this.userVo.hp / this.userVo.allhpMax;
         if(_loc2_ <= 0.33 && !_wait && !hasSummonBoss1)
         {
            this.isUnbeatable = true;
            _wait = true;
            this.oldState = this.currentActionState;
            isReadyCanAI = false;
         }
         if(_wait)
         {
            if(!getIsAttacking())
            {
               tohide();
               if(this._parent && !this.parent)
               {
                  this.parent = this._parent as E4059;
                  this.parent.toshow();
               }
               this.hasSummonBoss1 = true;
            }
         }
         if(!isCloseAI)
         {
            if(this.currDelayTime > 0)
            {
               this.currDelayTime -= param1;
               if(this.currDelayTime <= 0)
               {
                  this.summonSon();
               }
            }
            if(_currSon)
            {
               if(_currSon.isDie || _currSon.deleted)
               {
                  _currSon = null;
                  this.currDelayTime = this.summonDealyTime;
               }
            }
         }
         if(this.wall && this.wall.position.x > this.wallEndPos.x && this.wall.body)
         {
            _loc3_ = this.wall.position;
            _loc3_.x -= param1 / 1000 * 600;
            if(_loc3_.x < this.wallEndPos.x)
            {
               _loc3_.x = this.wallEndPos.x;
            }
            this.wall.position = _loc3_;
         }
      }
      
      private function summonSon() : void
      {
         if(this.currSonIndex >= 4)
         {
            this.currSonIndex = 0;
         }
         var _loc1_:Object = this.summonSkillCfg;
         _loc1_.mids[0] = this.summonCfg[this.currSonIndex].mid;
         new SkillSummon(this,new SkillParam(_loc1_),new SkillConfigVO());
         this.currSonIndex++;
         this.skillConfigVo;
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         _skillConfigVo = getSkillConfigVo(_actionState);
         if(_actionState == 71 || _actionState == 72 || _actionState == 73 || _actionState == 74)
         {
            if(this.currSonIndex + 70 == _actionState)
            {
               if(!_changeSkillIds)
               {
                  _changeSkillIds = [];
               }
               if(!_changeSkillIds[this.currSonIndex - 1])
               {
                  _changeSkillIds[this.currSonIndex - 1] = SkillModelManager.getIns().getSkillConfigVOByID(this.summonCfg[this.currSonIndex - 1].changeSkillId[1]).clone();
               }
               _skillConfigVo = _changeSkillIds[this.currSonIndex - 1];
            }
         }
         return _skillConfigVo;
      }
      
      public function tohide() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         toIdle();
         isReadyCanAI = false;
         isCloseAI = true;
         _wait = false;
         isHide = true;
         this.display.visible = false;
         ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this.userVo);
         if(this._currSon)
         {
            this._currSon.goToDie();
         }
         if(this.wall)
         {
            this.wall.active = false;
         }
         this.userVo.setHP(this.userVo.allhpMax * 0.33);
         this.userVo.isCanNotSubtractHp = true;
         this.notYutuSkill4 = true;
      }
      
      public function toshow() : void
      {
         var _loc1_:Vector2D = null;
         isReadyCanAI = true;
         isCloseAI = false;
         this.userVo.enabled = true;
         isHide = false;
         _isDie = false;
         isUnbeatable = false;
         this.display.visible = true;
         this.userVo.isCanNotSubtractHp = false;
         this.notYutuSkill4 = false;
         if(this.wall)
         {
            this.wall.active = true;
            _loc1_ = this.wall.position;
            _loc1_.x = 1200 + this.wallCfg.width / 2;
            this.wall.position = _loc1_;
         }
         ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.addHurtEffect(param1);
         if(_delay)
         {
            GameFrame.juggler.remove(_delay);
         }
         _loc3_ = 0;
         while(_loc3_ < ef_hurtStandBones.length)
         {
            _loc2_ = ef_hurtStandBones[_loc3_];
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
         this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
      }
      
      private function hideef_hurtStandBone() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Bone = null;
         _loc2_ = 0;
         while(_loc2_ < ef_hurtStandBones.length)
         {
            _loc1_ = ef_hurtStandBones[_loc2_];
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            _loc2_++;
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = -1;
         super.updateDirection(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect3_1")
         {
            param10 = Skill3277_4;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect3_1" && _loc14_)
         {
            _loc15_ = Physics.Ins.createCircle(new Rectangle(_loc14_.position.x,_loc14_.position.y,50,50));
            _loc15_.gravMass = 0;
            _loc17_ = new BodyUserData();
            _loc17_.entity = null;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX,param2.shootSpeedY);
            _loc16_ = new Material(1,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 && param1 is E4067)
         {
            _currSon = param1 as MonsterEntity;
         }
      }
      
      override protected function skill1() : void
      {
         var _loc2_:UserVO = null;
         super.skill1();
         var _loc1_:WeatherTrigger = new WeatherTrigger();
         var _loc4_:ObjectVO = new ObjectVO();
         _loc4_.name = "yu";
         _loc4_.properties = new Dictionary();
         _loc4_.properties.name = "rain";
         _loc4_.properties.speedX = -30;
         _loc4_.properties.time = 10000;
         _loc4_.properties.total = 50;
         _loc1_.properties = _loc4_;
         _loc1_.start();
         BattleMap.Ins.tipsprite.addChild(_loc1_.display);
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc2_ = _loc3_.userVo;
            BuffModelManager.getIns().createOtherBuf(this.userVo,_loc2_,skillConfigVo);
         }
      }
      
      override protected function skill2() : void
      {
         var _loc3_:* = null;
         var _loc6_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc5_:int = 0;
         super.skill2();
         var _loc4_:SkillConfigVO = _skillConfigVo;
         _loc4_.arrow = 1;
         var _loc1_:Array = [225,375,525,675,825,975];
         MathUtil.randArr(_loc1_);
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            _loc4_ = _loc4_.clone();
            _loc6_ = new Vector2D(_loc1_.shift() * this.direction + this.position.x,this.position.y);
            _loc2_ = this.position.subtract(_loc6_);
            _loc4_.shootSpeedX = Math.abs(_loc2_.x) / (_loc4_.shootTime / 1000) / 3;
            _loc6_ = this.position.clone();
            GameFrame.juggler.delayCall(addeff2_1,759 + _loc5_ * 5 * 33,_loc4_,_loc6_,"effect2_1");
            _loc5_++;
         }
      }
      
      private function addeff2_1(param1:SkillConfigVO, param2:Vector2D, param3:String) : void
      {
         if(isDie || deleted || !param1 || isCloseAI)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity(param3,param1,param2,true,this.userVo.campId,1,2,2,this.layerIndex + 1);
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         if(isHide)
         {
            return;
         }
         if(!this.hasSummonBoss1)
         {
            keyboard.reset();
            keyControl.reset();
            maxVelocity.setxy(0,0);
            this.updateBodyVelocityNow(new Vec2(0,0));
            BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
            this.userVo.isDie = false;
            _loc1_ = 1;
            this.userVo.updateHP(_loc1_,false);
            this.userVo.enabled = false;
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            this.setVelocity(0,0);
            this.isReadyCanAI = false;
            isHide = true;
            isCloseAI = true;
            _isDie = true;
            isUnbeatable = true;
         }
         else
         {
            super.setToDie();
            if(this.wall)
            {
               this.wall.active = false;
            }
         }
      }
   }
}

