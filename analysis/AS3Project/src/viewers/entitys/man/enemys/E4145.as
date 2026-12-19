package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.skills.SkillParam;
   import models.skills.SkillSummon;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4145 extends MonsterEntity
   {
      
      private var skillPassive:Object;
      
      private var skill3cfg:Object;
      
      private var skill4cfg:Object;
      
      private var skill5cfg:Object;
      
      private var _sons:Array = [];
      
      private var _son4158s:Array = [];
      
      private var _hideBoneTime:int;
      
      private var _mtime:int = 0;
      
      private var summonSkc:SkillConfigVO = new SkillConfigVO();
      
      private var _skillCreateMonster:Object;
      
      private var _move2:Object;
      
      private var _temp_skill5_hurtDamage:int;
      
      private var startFrame:int;
      
      private var isSkill5:Boolean;
      
      public function E4145()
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
               this.skillPassive = this.userVo.configVo.param2.skillPassive;
               this.skill3cfg = this.userVo.configVo.param2.skill3;
               this.skill4cfg = this.userVo.configVo.param2.skill4;
               this.skill5cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
         }
         if(!this.skillPassive)
         {
            this.skillPassive = {
               "summonMonsterId":4157,
               "summonMonsterMax":5,
               "summonMonsterRectange":[0,0,1000,500],
               "summonMonsterCd":3000
            };
         }
         if(!this.skill3cfg)
         {
            this.skill3cfg = {
               "startFrame":10,
               "speed":200
            };
         }
         if(!this.skill4cfg)
         {
            this.skill4cfg = {
               "m1":["wuqi",1000,5012701],
               "m2":[5012701],
               "m4":"skill1"
            };
         }
         if(!this.skill5cfg)
         {
            this.skill5cfg = [[1,1],[1000,2],[10000,3]];
         }
         showBone([this.skill4cfg.m1[0]],false);
         _skillCreateMonster = {};
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(this._armature && this.skill4cfg)
         {
            showBone([this.skill4cfg.m1[0]],false);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Entity = null;
         var _loc2_:Entity = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc8_:int = 0;
         var _loc5_:Array = null;
         super.advanceTime(param1);
         if(_hideBoneTime > 0)
         {
            _hideBoneTime -= param1;
            if(_hideBoneTime <= 0)
            {
               showBone([this.skill4cfg.m1[0]],false);
            }
         }
         _mtime += param1;
         if(_mtime > this.skillPassive.summonMonsterCd)
         {
            _mtime -= this.skillPassive.summonMonsterCd;
            if(_sons.length < this.skillPassive.summonMonsterMax)
            {
               createSon();
            }
         }
         if(this.startFrame > 0)
         {
            this.startFrame--;
            if(this.startFrame <= 0)
            {
               if(_sons.length >= 2)
               {
                  _loc3_ = _sons[0];
                  _loc2_ = _sons[_sons.length - 1];
                  _loc7_ = _loc2_.body.position.x / 2 + _loc3_.body.position.x / 2;
                  _loc6_ = _loc3_.body.position.y / 2 + _loc2_.body.position.y / 2;
                  if(skillConfigVo.subs && skillConfigVo.subs.length > 0)
                  {
                     _loc4_ = skillConfigVo.subs[0];
                  }
                  _move2 = {
                     "e1":_loc3_,
                     "e2":_loc2_,
                     "c":Vec2.weak(_loc7_,_loc6_),
                     "speed":this.skill3cfg.speed,
                     "skill":_loc4_
                  };
               }
            }
         }
         if(this.currentActionState != 75 && this._temp_skill5_hurtDamage > 0)
         {
            _loc8_ = this.skill5cfg.length - 1;
            while(_loc8_ >= 0)
            {
               _loc5_ = this.skill5cfg[_loc8_];
               if(this._temp_skill5_hurtDamage >= _loc5_[0])
               {
                  if(_sons.length < this.skillPassive.summonMonsterMax)
                  {
                     createSon();
                  }
                  break;
               }
               _loc8_--;
            }
            this._temp_skill5_hurtDamage = 0;
         }
         if(isSkill5 && currentActionState != 75)
         {
            isSkill5 = false;
            resumeai();
            toIdle();
         }
         move2(param1);
      }
      
      private function resumeai() : void
      {
         toResumeAI();
         this.isCloseAI = false;
      }
      
      private function move2(param1:Number) : void
      {
         var _loc6_:int = 0;
         if(!_move2)
         {
            return;
         }
         var _loc4_:Entity = _move2.e1;
         var _loc5_:Entity = _move2.e2;
         var _loc7_:Vec2 = _loc4_.body.position;
         var _loc2_:Vec2 = _move2.c.sub(_loc7_);
         if(!_move2.hasOwnProperty("time"))
         {
            _move2.time = _loc2_.length / _move2.speed * 1000;
         }
         var _loc3_:Number = 1;
         if(_loc2_.length < _move2.speed * (param1 / 1000))
         {
            _loc3_ = _loc2_.length / (_move2.speed * (param1 / 1000));
         }
         _loc7_.x += param1 / 1000 * _move2.speed * Math.cos(_loc2_.angle) * _loc3_;
         _loc7_.y += param1 / 1000 * _move2.speed * Math.sin(_loc2_.angle) * _loc3_;
         _loc4_.body.position = _loc7_;
         _loc7_ = _loc5_.body.position;
         _loc2_ = _move2.c.sub(_loc7_);
         _loc7_.x += param1 / 1000 * _move2.speed * Math.cos(_loc2_.angle) * _loc3_;
         _loc7_.y += param1 / 1000 * _move2.speed * Math.sin(_loc2_.angle) * _loc3_;
         _loc5_.body.position = _loc7_;
         if(_move2.time > 0)
         {
            _move2.time -= param1;
            if(_move2.time <= 0)
            {
               _loc4_.body.position = _move2.c.copy();
               _loc5_.body.position = _move2.c.copy();
               if(_move2.skill)
               {
                  releaseSkc(_move2.skill,true,new Vector2D(_move2.c.x,_move2.c.y));
               }
               _loc6_ = _sons.indexOf(_loc4_);
               if(_loc6_ > -1)
               {
                  _sons.splice(_loc6_,1);
               }
               _loc6_ = _sons.indexOf(_loc5_);
               if(_loc6_ > -1)
               {
                  _sons.splice(_loc6_,1);
               }
               _loc4_.destory();
               _loc5_.destory();
               _move2 = null;
            }
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(skillConfigVo)
         {
            delete _skillCreateMonster[skillConfigVo.id];
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(!param1 || !param1.manConfigVo)
         {
            return;
         }
         if(!param3)
         {
            return;
         }
         if(_skillCreateMonster[param3.id] != 1)
         {
            _skillCreateMonster[param3.id] = 1;
            if(_sons.length < this.skillPassive.summonMonsterMax)
            {
               createSon();
            }
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 75)
         {
            this._temp_skill5_hurtDamage = 0;
         }
      }
      
      override protected function skill2() : void
      {
         var _loc1_:int = 0;
         super.skill2();
         _loc1_ = 0;
         while(_loc1_ < _son4158s.length)
         {
            _son4158s[_loc1_].destory();
            _loc1_++;
         }
         _son4158s.length = 0;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         this.startFrame = this.skill3cfg.startFrame;
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
         if(currentActionState == 75)
         {
            this._temp_skill5_hurtDamage += param1;
         }
      }
      
      override protected function skill4() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.skill4();
         var _loc2_:int = int(_sons.length);
         if(_loc2_ >= 4)
         {
            _loc5_ = 0;
            while(_loc5_ < _sons.length)
            {
               _sons[_loc5_].toAttack(71);
               _loc5_++;
            }
         }
         else if(_loc2_ >= 2)
         {
            _loc1_ = skill4cfg.m2;
            BuffModelManager.getIns().createBuff(_loc1_,null,1,this.userVo);
            _loc3_ = 0;
            while(_loc3_ < _sons.length)
            {
               _sons[_loc3_].goToDieNoKillBySelf();
               _loc3_++;
            }
         }
         else if(_loc2_ >= 1)
         {
            showBone([this.skill4cfg.m1[0]],true);
            _hideBoneTime = this.skill4cfg.m1[1];
            _loc4_ = 0;
            while(_loc4_ < _sons.length)
            {
               _sons[_loc4_].goToDieNoKillBySelf();
               _loc4_++;
            }
            BuffModelManager.getIns().createBuff([this.skill4cfg.m1[2]],null,1,this.userVo);
         }
         _sons.length = 0;
      }
      
      private function createSon() : void
      {
         if(this.deleted || this.isDie || this._move2)
         {
            return;
         }
         var _loc5_:Object = {
            "type":"summon",
            "locateTarget":0,
            "summonOffsetDir":0,
            "x":0,
            "y":0,
            "mids":[this.skillPassive.summonMonsterId,1],
            "shootFrame":0
         };
         var _loc4_:int = int(this.skillPassive.summonMonsterRectange[0]);
         var _loc3_:int = int(this.skillPassive.summonMonsterRectange[1]);
         var _loc1_:int = int(this.skillPassive.summonMonsterRectange[2]);
         var _loc2_:int = int(this.skillPassive.summonMonsterRectange[3]);
         _loc5_.x = _loc4_ + BattleModelManager.getIns().getRandom() * _loc1_;
         _loc5_.y = _loc3_ + BattleModelManager.getIns().getRandom() * _loc2_;
         _loc5_.layer = this.layerIndex + 2;
         new SkillSummon(this,new SkillParam(_loc5_),summonSkc);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E4158)
         {
            _son4158s.push(param1);
         }
         else if(skillPassive.summonMonsterId == param1.userVo.configVo.id)
         {
            _sons.push(param1);
         }
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         if(param1.charID == 4158 || param1.charID == 4159)
         {
            param1.campId = 1;
         }
         super.onCreateUVOAtZhaoHuan(param1);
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
      
      private function showBone(param1:Array, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Bone = null;
         if(this._armature)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               _loc3_ = this._armature.getBone(param1[_loc4_]);
               if(_loc3_)
               {
                  _loc3_.visible = param2;
               }
               _loc4_++;
            }
         }
      }
      
      override public function destory() : void
      {
         var _loc1_:Entity = null;
         super.destory();
         var _loc2_:int = 0;
         while(_loc2_ < this._sons.length)
         {
            _loc1_ = _sons.shift();
            if(_loc1_)
            {
               _loc1_.destory();
            }
         }
      }
   }
}

