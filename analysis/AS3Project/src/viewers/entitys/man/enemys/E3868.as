package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.GameData;
   import models.GameEvent;
   import models.constants.ManType;
   import models.managers.BuffModelManager;
   import models.skills.SkillParam;
   import models.skills.SkillTeleport;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.prefabs.Item;
   import viewers.entitys.prefabs.Prefab;
   
   public class E3868 extends MonsterEntity
   {
      
      private var attack2_ranges:Array;
      
      private var attack2_teleportPos:Array;
      
      private var temp_effect1HideTime:int;
      
      private var skill2_cfg:Object;
      
      private var skill3_addAttackedBuffs:Array;
      
      private var skill5_black_whoToIdle:Array;
      
      private var skill5_attackChance:int;
      
      private var skill5_limitAttack:Object;
      
      private var skill5_noFindAddBuffs:Array;
      
      private var skill5_monsterBirths:Array;
      
      private var sons4:Array = [];
      
      private var sons5RightMonsterId:int;
      
      private var attackNum:int;
      
      private var _son1:PlayerEntity;
      
      private var _son1_pos:Vec2 = new Vec2();
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var skill5_hideAddBuffs:Array = [];
      
      private var skill5_showRemoveBuffs:Array = [];
      
      private var effect1_3s:Array = [];
      
      private var skill1_effect1_3_cfg:Object;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var skill4_moveSpeed:int;
      
      private var skill4_moving:Boolean;
      
      private var skill4_moveDelay:int;
      
      private var skill4_moveTime:int;
      
      private var skill4_sonDelayDie:int;
      
      public function E3868()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:int = 0;
         super.onCreateAfter();
         this.attack2_ranges = [];
         this.attack2_teleportPos = [];
         this.skill3_addAttackedBuffs = [];
         try
         {
            if(this.userVo.configVo.param2)
            {
               SimpleTextLog.getIns().log2("this.userVo.configVo.param=",this.userVo.configVo.param);
               this.attack2_ranges = this.userVo.configVo.param2.attack2.range;
               _loc1_ = 0;
               while(_loc1_ < this.attack2_ranges.length)
               {
                  this.attack2_ranges[_loc1_] = new Rectangle(this.attack2_ranges[_loc1_][0],this.attack2_ranges[_loc1_][1],this.attack2_ranges[_loc1_][2],this.attack2_ranges[_loc1_][3]);
                  _loc1_++;
               }
               this.attack2_teleportPos = this.userVo.configVo.param2.attack2.teleportPos;
               this.skill1_effect1_3_cfg = this.userVo.configVo.param2.skill1.effect1_3;
               this.skill2_cfg = this.userVo.configVo.param2.skill2;
               this.skill3_addAttackedBuffs = this.userVo.configVo.param2.skill3.addAttackedBuffs;
               this.skill4_moveSpeed = this.userVo.configVo.param2.skill4.moveSpeed;
               this.skill4_sonDelayDie = this.userVo.configVo.param2.skill4.sonDelayDie || 500;
               if(this.userVo.configVo.param2.skill5)
               {
                  this.skill5_black_whoToIdle = this.userVo.configVo.param2.skill5.black_whoToIdle;
               }
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            }
         }
         catch(error:Error)
         {
         }
         if(!this.skill1_effect1_3_cfg)
         {
            this.skill1_effect1_3_cfg = {};
         }
         if(skill4_moveSpeed == 0)
         {
            skill4_moveSpeed = 100;
         }
         if(!skill5_black_whoToIdle)
         {
            skill5_black_whoToIdle = ["种子","front11"];
         }
         skill4_moveSpeed /= 3;
         if(!this.skill2_cfg)
         {
            skill2_cfg = {
               "offset":[0,-100],
               "layer":3,
               "count":[3,4,5],
               "radius":[100,300,500],
               "speed":[1000,-1000,1000],
               "delay":[300,900,1500],
               "skills":[]
            };
         }
         GameFrame.juggler.delayCall(addBuff1,33);
         if(this.body)
         {
            this.body.shapes.at(0).filter.collisionMask = 0x0400 | 0x040000 | 0x080000;
            this.body.shapes.at(1).filter.collisionMask = 0x0400 | 0x040000 | 0x080000;
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.roleDmgRatio;
         }
         else if(_attackUserVo && _attackUserVo.type == ManType.HORSE)
         {
            _loc4_ *= this.horseRatio;
         }
         return _loc4_;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc14_:Array = null;
         var _loc12_:int = 0;
         var _loc2_:Array = null;
         var _loc16_:int = 0;
         var _loc6_:Array = null;
         var _loc15_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc5_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc4_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:Vector2D = null;
         super.advanceTime(param1);
         _loc9_ = 0;
         while(_loc9_ < effect1_3s.length)
         {
            effect1_3s[_loc9_].currTime += param1;
            if(effect1_3s[_loc9_].currTime >= this.skill1_effect1_3_cfg.summonDelayTime)
            {
               this.addeffect1son(effect1_3s[_loc9_].sk.position.clone());
               effect1_3s.splice(_loc9_,1);
               break;
            }
            _loc9_++;
         }
         if(this.skill2_cfg.hasOwnProperty("currTime"))
         {
            this.skill2_cfg.currTime += param1;
            _loc14_ = this.skill2_cfg.delay;
            _loc12_ = 0;
            while(_loc12_ < _loc14_.length)
            {
               if(this.skill2_cfg.currTime >= _loc14_[_loc12_] && !this.skill2_cfg.skills[_loc12_])
               {
                  this.skill2_cfg.skills[_loc12_] = [];
                  buildSkill2(_loc12_,this.skill2_cfg.count[_loc12_]);
                  break;
               }
               _loc12_++;
            }
            _loc2_ = this.skill2_cfg.skills;
            _loc16_ = 0;
            while(_loc16_ < _loc2_.length)
            {
               _loc6_ = _loc2_[_loc16_];
               _loc15_ = 0;
               while(_loc15_ < _loc6_.length)
               {
                  _loc3_ = _loc6_[_loc15_].sk;
                  _loc5_ = Number(_loc6_[_loc15_].ang);
                  _loc13_ = Number(_loc6_[_loc15_].radius);
                  _loc4_ = _loc6_[_loc15_].pos;
                  _loc7_ = Number(_loc6_[_loc15_].speed);
                  if(_loc3_.display.scaleX < 1)
                  {
                     _loc3_.display.scaleX += 0.1;
                     _loc3_.display.scaleY += 0.1;
                     if(_loc3_.display.scaleX >= 1)
                     {
                        _loc3_.display.scaleX = _loc3_.display.scaleY = 1;
                     }
                  }
                  else
                  {
                     _loc5_ += 2 * 3.141592653589793 * (param1 / _loc7_);
                     _loc6_[_loc15_].ang = _loc5_;
                     _loc11_ = _loc13_ * Math.cos(_loc5_);
                     _loc8_ = _loc13_ * Math.sin(_loc5_);
                     _loc10_ = Vector2D.weak(_loc4_.x + _loc11_,_loc4_.y + _loc8_);
                     _loc3_.body.position.setxy(_loc10_.x,_loc10_.y);
                  }
                  if(currentActionState != 72)
                  {
                     _loc3_.destory();
                  }
                  _loc15_++;
               }
               _loc16_++;
            }
            if(currentActionState != 72)
            {
               delete this.skill2_cfg.currTime;
               delete this.skill2_cfg.skills;
            }
         }
         if(currentActionState == 74)
         {
            if(skill4_moveDelay > 0)
            {
               skill4_moveDelay -= param1;
            }
            if(skill4_moveDelay <= 0)
            {
               if(skill4_moveTime > 0)
               {
                  moveToPlayer(this);
               }
               skill4_moveTime -= param1;
            }
         }
         if(this.skill4_moving && currentActionState != 74)
         {
            this.skill4_moving = false;
            this.toClearShoot();
         }
      }
      
      private function buildSkill2(param1:int, param2:int) : void
      {
         var _loc10_:Vector2D = null;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:SkillEntity = null;
         var _loc7_:SkillConfigVO = _skillConfigVo2;
         var _loc8_:int = 0;
         var _loc5_:Number = 2 * 3.141592653589793 / param2;
         var _loc4_:Number = 0;
         while(_loc8_ < param2)
         {
            _loc10_ = this.position.clone();
            _loc9_ = this.skill2_cfg.radius[param1] * Math.cos(_loc4_);
            _loc6_ = this.skill2_cfg.radius[param1] * Math.sin(_loc4_);
            _loc10_.x += _loc9_;
            _loc10_.y += _loc6_;
            _loc10_.x += this.skill2_cfg.offset[0];
            _loc10_.y += this.skill2_cfg.offset[1];
            _loc3_ = addSKillEntity("effect2_2",_loc7_,_loc10_,true,this.userVo.campId);
            _loc3_.display.scaleX = _loc3_.display.scaleY = 0.1;
            this.skill2_cfg.skills[param1].push({
               "ang":_loc4_,
               "sk":_loc3_,
               "pos":Vector2D.weak(this.position.x + this.skill2_cfg.offset[0],this.position.y + this.skill2_cfg.offset[1]),
               "radius":this.skill2_cfg.radius[param1],
               "speed":this.skill2_cfg.speed[param1]
            });
            _loc8_++;
            _loc4_ += _loc5_;
         }
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc7_:int = 0;
         var _loc9_:Rectangle = null;
         var _loc10_:int = 0;
         var _loc13_:Object = null;
         var _loc4_:int = 0;
         var _loc3_:MonsterEntity = null;
         var _loc5_:int = 0;
         var _loc11_:String = null;
         var _loc12_:* = undefined;
         var _loc8_:MovieClip = null;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "attack2ToTeleport")
         {
            _loc2_ = getTargetPos();
            _loc6_ = this.position.clone();
            if(this.body)
            {
               _loc7_ = 0;
               while(_loc7_ < this.attack2_ranges.length)
               {
                  _loc9_ = this.attack2_ranges[_loc7_];
                  if(_loc9_.contains(_loc2_.x,_loc2_.y))
                  {
                     _loc6_.x = attack2_teleportPos[_loc7_][0];
                     _loc6_.y = attack2_teleportPos[_loc7_][1];
                     break;
                  }
                  _loc7_++;
               }
               _loc10_ = 1;
               if(_loc6_.x <= _loc2_.x)
               {
                  _loc10_ = 1;
               }
               else
               {
                  _loc10_ = -1;
               }
               this.updateDirection(_loc10_);
               _loc13_ = {
                  "x":0,
                  "y":0,
                  "pos":_loc6_,
                  "shootFrame":0,
                  "type":"teleport",
                  "locateTarget":0
               };
               new SkillTeleport(this,new SkillParam(_loc13_),null);
            }
         }
         if(param1.frameLabel == "skill4ToKillson")
         {
            _loc4_ = 0;
            while(_loc4_ < sons4.length)
            {
               _loc3_ = sons4[_loc4_].man;
               GameFrame.juggler.delayCall(_loc3_.goToDieNoKillBySelf,this.skill4_sonDelayDie * _loc4_);
               _loc4_++;
            }
            sons4.length = 0;
         }
         if(param1.frameLabel == "skill5ToBlack")
         {
            _loc5_ = 0;
            while(_loc5_ < skill5_black_whoToIdle.length)
            {
               _loc11_ = this.skill5_black_whoToIdle[_loc5_];
               _loc12_ = Prefab.getObjByName(_loc11_);
               if(!_loc12_)
               {
                  _loc12_ = BattleMap.Ins.map.getEntityByName(_loc11_);
                  if(Item(_loc12_))
                  {
                     Item(_loc12_).ToPlay("idle");
                  }
               }
               if(!_loc12_)
               {
                  _loc12_ = getBgByName(_loc11_);
                  if(_loc12_)
                  {
                     _loc8_ = TMXLayer(_loc12_).getChildAt(0) as MovieClip;
                     _loc8_.gotoAndPlay("idle");
                  }
               }
               _loc5_++;
            }
            GameData.stage.dispatchEvent(new GameEvent("evt_toIdle",null));
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_3")
         {
            this.effect1_3s.push({
               "sk":_loc14_,
               "currTime":0
            });
         }
         return _loc14_;
      }
      
      private function addeffect1son(param1:Vector2D) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         _loc3_ = 0;
         while(_loc3_ < 1)
         {
            _loc2_ = new SkillConfigVO();
            _loc2_.summonMonster = this.skill1_effect1_3_cfg.summonMonster;
            _loc2_.summonBuff = [];
            _loc2_.summonCoord = new Point();
            _loc2_.summonCoord.x = 0;
            _loc2_.summonCoord.y = 0;
            param1.x += this.skill1_effect1_3_cfg.offset[0];
            param1.y += this.skill1_effect1_3_cfg.offset[1];
            this.createSonMonster(_loc2_,param1);
            _loc3_++;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         this.effect1_3s = [];
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         this.skill2_cfg.currTime = 0;
         this.skill2_cfg.skills = [];
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         this.skill4_moveDelay = this.userVo.configVo.param2.skill4.moveDelay;
         this.skill4_moveTime = this.userVo.configVo.param2.skill4.moveTime;
      }
      
      private function moveToPlayer(param1:PlayerEntity) : void
      {
         if(!param1.body)
         {
            return;
         }
         this.skill4_moving = true;
         var _loc8_:PlayerEntity = this.getPlayer();
         var _loc2_:Vector2D = this.position;
         if(_loc8_)
         {
            _loc2_ = _loc8_.position.clone();
         }
         var _loc4_:Number = this.skill4_moveSpeed;
         var _loc7_:Vector2D = _loc2_.subtract(param1.position);
         var _loc9_:Number = Math.abs(Math.cos(_loc7_.angle) * _loc4_);
         var _loc6_:Number = Math.sin(_loc7_.angle) * _loc4_;
         var _loc3_:int = 1;
         if(_loc7_.x < 0)
         {
            _loc3_ = -1;
         }
         param1.updateDirection(_loc3_);
         var _loc5_:Vec2 = param1.body.velocity.copy();
         _loc5_.x = _loc9_ * param1.direction;
         _loc5_.y = _loc6_;
         var _loc10_:Vec2 = PlayerEntity(param1).maxVelocity;
         _loc10_.x = Math.abs(_loc9_);
         _loc10_.y = Math.abs(_loc5_.y);
         param1.setMaterial(0,0);
         param1.updateBodyVelocityNow(_loc5_);
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:int = currentActionState;
         super.onHurt();
         if(_loc1_ == 73)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            this.toIdle();
            this.toAttack(43);
            if(_attackUserVo && this.skill3_addAttackedBuffs.length > 0)
            {
               BuffModelManager.getIns().createBuff(this.skill3_addAttackedBuffs,[],1,_attackUserVo);
            }
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(this.skill1_effect1_3_cfg.summonMonster == param1.userVo.configVo.id)
         {
            sons4.push({"man":param1});
         }
      }
      
      public function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

