package viewers.entitys.man
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.ManConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.enemys.E3407;
   import viewers.entitys.man.skills.TsSkill4;
   import viewers.entitys.man.skills.ts2.ArrowShenJinStay;
   import viewers.entitys.man.skills.ts2.TS2Skill1;
   import viewers.entitys.man.skills.ts2.TS2Skill3;
   import viewers.entitys.man.skills.ts2.TS2Skill4;
   
   public class TS2Entity extends RoleEntity
   {
      
      public static const dmgRateEff2Buffid:Array = [19001701,19001801,19001901,19002001,19002101];
      
      private var _effect3_1:BitmapSprite;
      
      private var _effect4:TsSkill4;
      
      private var _effect5_1:SkillEntity;
      
      private var _effect5_3:SkillEntity;
      
      private var _effect5_2:SkillEntity;
      
      private var _effect52:BitmapSprite;
      
      private var _effect53:BitmapSprite;
      
      private var _effect21:BitmapSprite;
      
      private var _eff4s:Vector.<TS2Skill4> = new Vector.<TS2Skill4>();
      
      private var _eff3:TS2Skill3;
      
      private var _zhSons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _sondir:int;
      
      private var _sonPos:Vector2D;
      
      private var _skill2Awake1:Boolean = false;
      
      private var _skill2Awake2:Boolean = false;
      
      private var _skill4Awake1:Boolean = false;
      
      private var _skill4Awake2:Boolean = false;
      
      private var _skill5Awake1:Boolean = false;
      
      private var _skill5Awake2:Boolean = false;
      
      public function TS2Entity()
      {
         super();
         _maxAttak = 43;
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         var _loc4_:int = 0;
         var _loc3_:RoleEntity = null;
         super.setUserVo(param1,param2);
         if(!param1.luoHan)
         {
            param1.luoHan = [];
         }
         else
         {
            _loc4_ = this.userVo.luoHan.length - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.luoHan[_loc4_]) as RoleEntity;
               if(!_loc3_)
               {
                  this.userVo.luoHan.splice(_loc4_,1);
               }
               _loc4_--;
            }
         }
      }
      
      override public function canCollide() : Boolean
      {
         return super.canCollide();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(_loc2_ == 75)
         {
            if(_effect5_1)
            {
               return;
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
      }
      
      override protected function hurt() : void
      {
         super.hurt();
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      override protected function toRunAttack() : void
      {
         super.toRunAttack();
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_body)
         {
            if(this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
      }
      
      override protected function onAttacking() : void
      {
         this._skillConfigVo5 = getSkillConfigVo(75);
         super.onAttacking();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc4_:* = null;
         var _loc9_:* = null;
         var _loc2_:ArrowShenJinStay = null;
         var _loc8_:int = 0;
         var _loc5_:Vector2D = null;
         var _loc3_:SkillEntity = null;
         super.skill2();
         _skill2Awake2 = false;
         if(skillConfigVo.id == 1104220)
         {
            _skill2Awake2 = true;
         }
         skillConfigVo.isZhaoHuan = true;
         var _loc7_:SkillConfigVO = skillConfigVo;
         var _loc6_:int = int(this._attackedSys.length);
         var _loc1_:Number = -1;
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            if(!_attackedSys[_loc8_].isDie)
            {
               if(_attackedSys[_loc8_].currentFrame > _loc1_)
               {
                  _loc2_ = _attackedSys[_loc8_];
                  _loc1_ = _loc2_.currentFrame;
               }
            }
            _loc8_++;
         }
         if(_loc2_)
         {
            if(_loc2_.target)
            {
               _loc5_ = _loc2_.target.position.clone();
               _loc5_.y = _loc5_.y - 50;
               _loc3_ = addSKillEntity(_loc7_.assetLink[0],_loc7_,_loc5_,false,this.userVo.campId);
               _loc3_.deletedDelBuff = BuffModelManager.getIns().getManBuffById(_loc2_.target.userVo.entitieId,dmgRateEff2Buffid[_loc1_]);
               _loc3_.updateDirection(1);
               this.removeHitSYEntitys(_loc2_);
               _loc2_.target.removeAllArrowts();
            }
         }
      }
      
      override public function onCreateAfter() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MonsterEntity = null;
         super.onCreateAfter();
         var _loc2_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1();
         if(this.userVo.campId == 2)
         {
            _loc2_ = BattleModelManager.getIns().getCamp2();
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_] as MonsterEntity;
            if(_loc1_)
            {
               if(_loc1_.userVo.iszhaohuan)
               {
                  _zhSons.push(_loc1_);
               }
            }
            _loc3_++;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc3_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc2_:RoleEntity = null;
         super.addSon(param1);
         if(param1.userVo.configVo.classType == 3407)
         {
            param1.bodyPosition.y -= 20;
            _loc3_ = param1.userVo.configVo;
            param1.userVo.campId = this.userVo.campId;
            param1.userVo.level = this.userVo.level;
            param1.userVo.hp += this._skillConfigVo5.getSkillCountAdd(this._skillConfigVo5.getRealLevel);
            param1.userVo.hpMax = param1.userVo.hp;
            SimpleTextLog.getIns().log2("mid=3407的hp=",param1.userVo.hpMax);
            param1.userVo.atk = this.userVo.atk;
            param1.userVo.hit = this.userVo.hit;
            param1.userVo.critical = this.userVo.critical;
            param1.userVo.toughness = this.userVo.toughness;
            param1.userVo.lucky = this.userVo.lucky;
            param1.userVo.guardian = this.userVo.guardian;
            param1.userVo.magRes = this.userVo.magRes;
            param1.userVo.reduceMagDef = this.userVo.reduceMagDef;
            param1.userVo.protectedData.build(param1.userVo.cloneToObject());
            SkillConfigVO(_loc3_.skills["attack1"]).level = this._skillConfigVo5.getRealLevel;
            param1.userVo.isLuoHan_ChenShi = this.userVo.isLuoHan_ChenShi;
            param1.userVo.oldAtk = param1.userVo.atk;
            if(SkillConfigVO(_loc3_.skills["effect1"]))
            {
               SkillConfigVO(_loc3_.skills["effect1"]).level = this._skillConfigVo5.getRealLevel;
            }
            if(!this.userVo.luoHan)
            {
               this.userVo.luoHan = [];
            }
            this.userVo.luoHan.push(param1.userVo.entitieId);
            if(_skill5Awake2)
            {
               E3407(param1).setLifeTime(30000);
            }
            else
            {
               E3407(param1).setLifeTime(20000);
            }
         }
         else if(param1.userVo.iszhaohuan)
         {
            _zhSons.push(param1);
            _loc4_ = 4;
            if(_skill2Awake2)
            {
               _loc4_ = 6;
            }
            if(_zhSons.length > _loc4_)
            {
               _loc2_ = _zhSons.shift() as RoleEntity;
               _loc2_.goToDie();
            }
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      private function addeff3() : void
      {
         if(_eff3)
         {
            _eff3.destroy();
            _eff3 = null;
         }
         var _loc3_:Vector.<Texture> = _assetDict["ac"]["effect3_1"];
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["effect3_2"];
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect3_3"];
         skillConfigVo.isBati = true;
         _eff3 = new TS2Skill3(_loc3_,_loc2_,_loc1_,skillConfigVo,this.position.clone(),this);
      }
      
      override protected function skill4() : void
      {
         var _loc1_:TS2Skill4 = null;
         super.skill4();
         _skill4Awake1 = false;
         _skill4Awake2 = false;
         if(skillConfigVo.id == 1104140)
         {
            _skill4Awake1 = true;
         }
         else if(skillConfigVo.id == 1104240)
         {
            _skill4Awake2 = true;
         }
         var _loc3_:int = 1;
         if(_skill4Awake1)
         {
            _loc3_ = 2;
         }
         if(_eff4s.length >= _loc3_)
         {
            _loc1_ = _eff4s.shift();
            if(_loc1_)
            {
               _loc1_.destroy();
            }
         }
         var _loc5_:Vector.<Texture> = _assetDict["ac"]["effect4_1"];
         var _loc4_:Vector.<Texture> = _assetDict["ac"]["effect4_2"];
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["effect4_3"];
         var _loc6_:SkillConfigVO = skillConfigVo.clone();
         _loc6_.myBuff = [210026,80080];
         if(_skill4Awake2)
         {
            _loc6_.myBuff = [210026,80082];
         }
         _loc6_.MyBuff_Old = _loc6_.myBuff.concat();
         _loc6_.updateBuff(this.userVo.buff_add_skill_level,this.userVo.isLuoHan_ChenShi ? 1 : -1);
         _eff4s.push(new TS2Skill4(_loc5_,_loc4_,_loc2_,_loc6_,this.position.clone(),this));
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         _skill5Awake1 = false;
         _skill5Awake2 = false;
         if(skillConfigVo.isAwake && skillConfigVo.id == 1104250)
         {
            _skill5Awake2 = true;
         }
         else if(skillConfigVo.isAwake && skillConfigVo.id == 1104150)
         {
            _skill5Awake1 = true;
         }
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         if(param1.configVo.classType == 3407)
         {
            param1.campId = this.userVo.campId;
         }
         super.onCreateUVOAtZhaoHuan(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1.id == this._skillConfigVo5.id)
         {
            if(!_effect5_1)
            {
               return;
            }
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
         if(param2.id == this._skillConfigVo5.id)
         {
            param3.scaleX = _sondir;
            param1.x = _sonPos.x;
            param1.y = _sonPos.y;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_actionState != 73)
         {
            if(_actionState == 74)
            {
            }
         }
         if(_effect5_1 && _effect5_1.nowAnimation && _effect5_1.nowAnimation.currentFrame >= 15)
         {
            _sondir = _effect5_1.direction;
            _sonPos = _effect5_1.position.clone();
            checkZhaoHuan(this._skillConfigVo5);
            _effect5_1 = null;
         }
         _loc2_ = 0;
         while(_loc2_ < _zhSons.length)
         {
            if(_zhSons[_loc2_].isDie || _zhSons[_loc2_].deleted)
            {
               _zhSons.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:RoleEntity = null;
         if(param1 == "effect1_1" && param10 == null)
         {
            param10 = TS2Skill1;
         }
         else if(param1 == "effect3_1")
         {
            addeff3();
            return null;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect5_1")
         {
            _effect5_1 = _loc14_;
            if(this.userVo.luoHan.length >= 2)
            {
               _loc15_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.luoHan.shift()) as RoleEntity;
               if(_loc15_)
               {
                  _loc15_.goToDie();
               }
            }
         }
         return _loc14_;
      }
      
      override protected function onDie() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:RoleEntity = null;
         _loc3_ = 0;
         while(_loc3_ < _zhSons.length)
         {
            RoleEntity(_zhSons[_loc3_]).goToDie();
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.userVo.luoHan.length)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.luoHan[_loc2_]) as RoleEntity;
            if(_loc1_)
            {
               _loc1_.goToDie();
            }
            _loc2_++;
         }
         this.userVo.luoHan.length = 0;
         super.onDie();
      }
      
      override public function transferChildren(param1:Number, param2:Number) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:RoleEntity = null;
         super.transferChildren(param1,param2);
         _loc5_ = 0;
         while(_loc5_ < _zhSons.length)
         {
            try
            {
               RoleEntity(_zhSons[_loc5_]).body.position.setxy(param1,param2);
            }
            catch(error:Error)
            {
            }
            _loc5_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.userVo.luoHan.length)
         {
            _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.luoHan[_loc4_]) as RoleEntity;
            if(_loc3_)
            {
               try
               {
                  _loc3_.body.position.setxy(param1,param2);
               }
               catch(error:Error)
               {
               }
            }
            _loc4_++;
         }
      }
      
      override public function destory() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TS2Skill4 = null;
         _zhSons.length = 0;
         super.destory();
         if(_effect5_1)
         {
            _effect5_1.destory();
            _effect5_1 = null;
         }
         if(_eff4s)
         {
            _loc2_ = 0;
            while(_loc2_ < this._eff4s.length)
            {
               _loc1_ = _eff4s.shift();
               if(_loc1_)
               {
                  _loc1_.destroy();
               }
            }
         }
      }
   }
}

