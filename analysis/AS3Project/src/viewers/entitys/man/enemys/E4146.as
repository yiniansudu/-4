package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WWindEntity;
   
   public class E4146 extends MonsterEntity
   {
      
      private var skill5cfg:Object;
      
      private var isSkill51:Boolean;
      
      private var _tempSkill5Config:SkillConfigVO;
      
      private var effect5_2_delayTime:int;
      
      private var effect5_3_delayTime:int;
      
      private var effect5_3_time:int;
      
      private var isSkill5:Boolean;
      
      private var skill4cfg:Object;
      
      private var _effect4_1:Object;
      
      private var wind:WWindEntity;
      
      private var windTime:int;
      
      private var attm:RoleEntity;
      
      public function E4146()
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
               this.skill5cfg = this.userVo.configVo.param2.skill5;
               this.skill4cfg = this.userVo.configVo.param2.skill4;
            }
         }
         catch(error:Error)
         {
         }
         if(!skill5cfg)
         {
            skill5cfg = {
               "buffId":41003301,
               "effect5_2_pos":[0,100],
               "effect5_2_delayTime":400,
               "effect5_3_delayTime":700,
               "effect5_3_time":500
            };
         }
         if(!skill4cfg)
         {
            skill4cfg = {
               "effect4_1":{
                  "shootFrame":11,
                  "shootTime":4000,
                  "assetLink":"effect4_1",
                  "radiusX":500,
                  "radiusY":100,
                  "dir":1
               },
               "wind":{
                  "name":"wind",
                  "velocity":[[-100,0],[-200,0]],
                  "time":[1000,3000],
                  "animation":["idle1","idle2"]
               }
            };
         }
         wind = Prefab.getObjByName(skill4cfg.wind.name);
      }
      
      private function moveEffect4_1(param1:Number) : void
      {
         if(!_effect4_1)
         {
            return;
         }
         var _loc3_:SkillEntity = _effect4_1.sk;
         if(_loc3_.deleted)
         {
            _effect4_1 = null;
            return;
         }
         var _loc4_:Number = Number(_effect4_1.ang);
         var _loc9_:Number = Number(this.skill4cfg.effect4_1.radiusX);
         var _loc6_:Number = Number(this.skill4cfg.effect4_1.radiusY);
         var _loc5_:int = int(this.skill4cfg.effect4_1.shootTime);
         var _loc2_:Vector2D = _effect4_1.center;
         var _loc8_:Number = Number(_effect4_1.speed);
         var _loc7_:int = int(_effect4_1.dir);
         _loc4_ += 3.141592653589793 / _loc5_ * param1 * _loc7_;
         _effect4_1.ang = _loc4_;
         var _loc12_:Number = _loc9_ * Math.cos(_loc4_);
         var _loc10_:Number = _loc6_ * Math.sin(_loc4_);
         var _loc11_:Vector2D = Vector2D.weak(_loc2_.x + _loc12_,_loc2_.y + _loc10_);
         _loc3_.body.position.setxy(_loc11_.x,_loc11_.y);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Array = null;
         super.advanceTime(param1);
         if(isSkill5 && currentActionState != 75)
         {
            isSkill5 = false;
            resumeai();
            toIdle();
         }
         moveEffect4_1(param1);
         if(isSkill51)
         {
            if(effect5_2_delayTime > 0)
            {
               effect5_2_delayTime -= param1;
               if(effect5_2_delayTime <= 0)
               {
                  toEffect5_2();
               }
            }
            if(effect5_3_delayTime > 0)
            {
               effect5_3_delayTime -= param1;
               if(effect5_3_delayTime <= 0)
               {
                  toEffect5_3();
               }
            }
            if(effect5_3_time > 0)
            {
               effect5_3_time -= param1;
               if(effect5_3_time <= 0)
               {
                  isSkill51 = false;
                  toShow(null);
               }
            }
         }
         if(windTime > 0)
         {
            windTime -= param1;
            if(windTime <= 0)
            {
               _loc2_ = this.skill4cfg.wind.velocity[0];
               wind.changeVel(_loc2_[0],_loc2_[1]);
               wind.changeAnimation(this.skill4cfg.wind.animation[0]);
            }
         }
      }
      
      override protected function skill4() : void
      {
         var _loc1_:Array = null;
         super.skill4();
         if(wind)
         {
            _loc1_ = this.skill4cfg.wind.velocity[1];
            wind.changeVel(_loc1_[0],_loc1_[1]);
            wind.changeAnimation(this.skill4cfg.wind.animation[1]);
            windTime = this.skill4cfg.wind.time[1];
         }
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
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         var _loc5_:SkillConfigVO = null;
         super.onHurtCalDamageAfter(param1,param2);
         var _loc4_:Boolean = GameData.uid == 2002 || GameData.uid == 100;
         var _loc3_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.skill5cfg.buffId);
         if(_loc3_ || _loc4_)
         {
            toHide();
            if(!_tempSkill5Config)
            {
               _tempSkill5Config = getSkillConfigVo(75).clone();
            }
            _loc5_ = _tempSkill5Config;
            _loc5_.param = JSON.stringify([{
               "x":0,
               "y":0,
               "shootFrame":1,
               "shootTime":400,
               "collideWallBomb":0,
               "type":"bullet",
               "shootSpeedX":0,
               "assetLink":["effect5_1"],
               "arrow":0,
               "alone":1,
               "dir":this.direction,
               "angle":0,
               "layerIndex":this.layerIndex + 1
            }]);
            releaseSkc(_loc5_,true);
            isSkill51 = true;
            this.effect5_2_delayTime = this.skill5cfg.effect5_2_delayTime;
            attm = BattleModelManager.getIns().getPlayerByEntityId(_attackUserVo.entitieId) as RoleEntity;
         }
         return param1;
      }
      
      private function toEffect5_2() : void
      {
         var _loc1_:SkillConfigVO = getSkillConfigVo(75).subs[0];
         var _loc2_:Vector2D = this.position.clone();
         if(attm && skill5cfg.effect5_2_pos)
         {
            _loc2_.x = attm.position.x;
            _loc2_.y = skill5cfg.effect5_2_pos[1];
         }
         releaseSkc(_loc1_,true,_loc2_);
         effect5_3_delayTime = skill5cfg.effect5_3_delayTime;
      }
      
      private function toEffect5_3() : void
      {
         var _loc1_:SkillConfigVO = _tempSkill5Config;
         _loc1_.param = JSON.stringify([{
            "x":0,
            "y":0,
            "shootFrame":1,
            "shootTime":400,
            "collideWallBomb":0,
            "type":"bullet",
            "shootSpeedX":0,
            "assetLink":["effect5_3"],
            "arrow":0,
            "alone":1,
            "dir":this.direction,
            "angle":0,
            "layerIndex":this.layerIndex + 1
         }]);
         releaseSkc(_loc1_,true);
         this.effect5_3_time = skill5cfg.effect5_3_time;
      }
      
      private function toEfefct4_1() : void
      {
         var _loc2_:SkillConfigVO = null;
         _loc2_ = skillConfigVo.clone();
         var _loc1_:Object = [{
            "x":0,
            "y":0,
            "type":"bullet",
            "shootTime":skill4cfg.effect4_1.shootTime,
            "shootSpeedX":0,
            "shootFrame":skill4cfg.effect4_1.shootFrame,
            "assetLink":[skill4cfg.effect4_1.assetLink],
            "arrow":0,
            "alone":1,
            "dir":1,
            "angle":0,
            "layerIndex":-1,
            "fixedAssetDir":1
         }];
         _loc2_.param = JSON.stringify(_loc1_);
         var _loc3_:Vector2D = Vector2D.getV(this.screenRange.x + this.screenRange.width / 2,0);
         releaseSkc(_loc2_,true,_loc3_);
      }
      
      protected function toHide() : void
      {
         toPauseAI();
         this.display.visible = false;
         this._isHide = true;
         this.Enabled = false;
         this.isCloseAI = true;
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
         this.userVo.isWuDi = true;
      }
      
      public function toShow(param1:Vec2) : void
      {
         if(this.isDie)
         {
            return;
         }
         this.userVo.canNotAddBuff = false;
         this.userVo.noAddBuff = false;
         this.userVo.isWuDi = false;
         this.active = true;
         this.Enabled = true;
         this._isHide = false;
         if(param1 && this.body)
         {
            this.body.position = param1;
         }
         resumeai();
      }
      
      private function resumeai() : void
      {
         toResumeAI();
         this.isCloseAI = false;
      }
      
      override public function destory() : void
      {
         if(_tempSkill5Config)
         {
            _tempSkill5Config = null;
         }
         if(wind)
         {
            wind.destroy();
            wind = null;
         }
         super.destory();
      }
   }
}

