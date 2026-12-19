package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.skills.SkillParam;
   import models.skills.SkillTeleport;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BattleExitGateway;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class E4160 extends MonsterEntity
   {
      
      private var firecfg:Object;
      
      private var skill2cfg:Object;
      
      private var skill3cfg:Object;
      
      private var skill4cfg:Object;
      
      private var skill5cfg:Object;
      
      private var boatcfg:Object;
      
      private var currBoatIndex:int;
      
      private var currDir:int;
      
      private var firePoss:Array;
      
      private var _boat:WTrigger;
      
      private var currMoveFrame:int;
      
      private var currMoveDelayFrame:int;
      
      private var distance:Number;
      
      private var speed:Number;
      
      private var currPosX:Number;
      
      private var targetPosX:Number;
      
      private var wallPosOffsetX:Array;
      
      private var isSkill5:Boolean;
      
      private var effect5_1:SkillEntity;
      
      private var _totalDamage:int;
      
      private var _totalPower:int;
      
      public function E4160()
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
               this.boatcfg = this.userVo.configVo.param2.boat;
               this.firecfg = this.userVo.configVo.param2.fire;
               this.skill2cfg = this.userVo.configVo.param2.skill2;
               this.skill5cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
         }
         if(!boatcfg)
         {
            boatcfg = {
               "name":"船",
               "startIndex":1,
               "dir":1,
               "pos":[[310,545],[750,545],[1190,545]],
               "manOffset":[0,-100],
               "linkItems":["前方止步1","前方止步2"]
            };
         }
         if(!this.firecfg)
         {
            this.firecfg = {"pos":[[180,834],[550,834],[950,834],[1320,834]]};
         }
         if(!this.skill2cfg)
         {
            this.skill2cfg = {
               "teleportFrame":5,
               "moveFrames":[45,98]
            };
         }
         if(!this.skill5cfg)
         {
            this.skill5cfg = {
               "hundunLink":"effect5_1",
               "damage":100,
               "damage_addPower":1,
               "rehp":{
                  "m":1,
                  "y":1
               }
            };
         }
         this.currBoatIndex = boatcfg.startIndex;
         this.currDir = boatcfg.dir;
      }
      
      override protected function onAttacking() : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:RigidBody = null;
         var _loc2_:Array = null;
         var _loc1_:Vector2D = null;
         if(currentActionState == 72)
         {
            if(!_boat)
            {
               _boat = Prefab.getObjByName(boatcfg.name);
            }
            if(!wallPosOffsetX)
            {
               wallPosOffsetX = [];
               _loc3_ = this.boatcfg.linkItems;
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = Prefab.getObjByName(_loc3_[_loc5_]);
                  if(_loc4_)
                  {
                     wallPosOffsetX.push(_loc4_.position.x - _boat.Rigid.position.x);
                  }
                  _loc5_++;
               }
            }
            _loc2_ = this.boatcfg.pos[currBoatIndex];
            _loc1_ = Vector2D.getV(_loc2_[0] + boatcfg.manOffset[0] * this.direction,_loc2_[1] + boatcfg.manOffset[1]);
            this.currPosX = _loc2_[0];
            toskill2_1(_loc1_);
            currBoatIndex += this.currDir;
            if(currBoatIndex >= boatcfg.pos.length && this.currDir == 1)
            {
               currBoatIndex = boatcfg.pos.length - 2;
               this.currDir *= -1;
            }
            else if(currBoatIndex < 0 && this.currDir == -1)
            {
               currBoatIndex = 1;
               this.currDir *= -1;
            }
            this.distance = Math.abs(_loc2_[0] - this.boatcfg.pos[currBoatIndex][0]);
            this.targetPosX = this.boatcfg.pos[currBoatIndex][0];
            this.updateDirection(this.currDir);
            this.firePoss = [];
            if(currBoatIndex == 2)
            {
               this.firePoss.push(firecfg.pos[0]);
               this.firePoss.push(firecfg.pos[1]);
            }
            if(currBoatIndex == 1)
            {
               this.firePoss.push(firecfg.pos[0]);
               this.firePoss.push(firecfg.pos[3]);
            }
            if(currBoatIndex == 0)
            {
               this.firePoss.push(firecfg.pos[2]);
               this.firePoss.push(firecfg.pos[3]);
            }
         }
         super.onAttacking();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.advanceTime(param1);
         if(currMoveDelayFrame > 0)
         {
            currMoveDelayFrame = currMoveDelayFrame - 1;
            if(currMoveDelayFrame <= 0)
            {
               this.distance = this.targetPosX - this.currPosX;
               this.currMoveFrame = this.skill2cfg.moveFrames[1] - this.skill2cfg.moveFrames[0];
               this.speed = this.distance / currMoveFrame;
               SimpleTextLog.getIns().log2("this.targetPosX=" + this.targetPosX,"this.speed=" + this.speed,"this.currDir=" + this.currDir);
            }
         }
         if(currMoveFrame > 0)
         {
            startMove(param1);
            currMoveFrame = currMoveFrame - 1;
            if(isDie)
            {
               currMoveFrame = 0;
            }
            if(currMoveFrame <= 0)
            {
               _boat.Rigid.setPosition(this.currPosX,_boat.Rigid.position.y);
               _boat.Rigid.Velocity = Vector2D.zero;
            }
         }
         if(isSkill5 && currentActionState != 75)
         {
            isSkill5 = false;
            resumeai();
            toIdle();
         }
         if(effect5_1 && effect5_1.deleted)
         {
            effect5_1 = null;
            _totalDamage = 0;
            _loc2_ = (_totalPower * skill5cfg.rehp.m + skill5cfg.rehp.y) * this.userVo.allhpMax;
            this.userVo.updateHP(_loc2_,true);
         }
      }
      
      private function startMove(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:RigidBody = null;
         this.distance = this.targetPosX - this.currPosX;
         if(this.currDir == 1)
         {
            if(this.currPosX + this.speed >= this.targetPosX)
            {
               this.speed = this.targetPosX - this.currPosX;
               _loc2_ = true;
            }
         }
         else if(this.currDir == -1)
         {
            if(this.currPosX + this.speed <= this.targetPosX)
            {
               this.speed = this.targetPosX - this.currPosX;
               _loc2_ = true;
            }
         }
         this.currPosX += this.speed;
         SimpleTextLog.getIns().log2("this.currMoveFrame=" + this.currMoveFrame,"this.currPosX=" + this.currPosX);
         if(_boat && _boat.Rigid)
         {
            if(!_loc2_)
            {
               _boat.Rigid.Velocity = GameFrame.normalToBodyVelocity(this.speed * 30,0);
            }
            _boat.updateDisplayPosition();
            _loc2_ = true;
         }
         if(this.body)
         {
            body.position.x = this.currPosX;
         }
         var _loc3_:Array = this.boatcfg.linkItems;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = Prefab.getObjByName(_loc3_[_loc5_]);
            if(_loc4_)
            {
               _loc4_.setPosition(this.currPosX + wallPosOffsetX[_loc5_],_loc4_.position.y);
            }
            _loc5_++;
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         this.currMoveDelayFrame = this.skill2cfg.moveFrames[0];
      }
      
      private function toskill2_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Object = {
            "x":0,
            "y":0,
            "pos":param1,
            "shootFrame":0,
            "type":"teleport",
            "locateTarget":0
         };
         new SkillTeleport(this,new SkillParam(_loc2_),null);
      }
      
      private function toskill2_2(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Object = {
            "x":0,
            "y":0,
            "pos":param1,
            "shootFrame":0,
            "type":"teleport",
            "locateTarget":0
         };
         new SkillTeleport(this,new SkillParam(_loc2_),null);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Array = null;
         if(param1 == "effect2_1")
         {
            _loc15_ = this.firePoss.shift();
            param3.setXY(_loc15_[0],_loc15_[1]);
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == skill5cfg.hundunLink)
         {
            effect5_1 = _loc14_;
         }
         return _loc14_;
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
            toPauseAI();
            isCloseAI = true;
            toAttack(75);
            isSkill5 = true;
         }
      }
      
      private function resumeai() : void
      {
         toResumeAI();
         this.isCloseAI = false;
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         super.onHurtCalDamageAfter(param1,param2);
         if(effect5_1 && !effect5_1.deleted)
         {
            param1 = 0;
            _totalDamage += param1;
            if(_totalDamage >= skill5cfg.damage)
            {
               _totalDamage -= skill5cfg.damage;
               _totalPower += skill5cfg.damage_addPower;
            }
         }
         return param1;
      }
      
      override public function toDie() : void
      {
         var _loc1_:Vector2D = null;
         var _loc2_:Array = null;
         super.toDie();
         var _loc3_:BattleExitGateway = BattleMap.Ins.map.getExitBattleGateway1();
         if(_loc3_ && _loc3_.body)
         {
            _loc1_ = _loc3_.position;
            _loc2_ = this.boatcfg.pos[currBoatIndex];
            _loc1_.x = _loc2_[0];
            _loc3_.position = _loc1_;
            _loc3_.body.position.setxy(_loc1_.x,_loc1_.y);
         }
      }
   }
}

