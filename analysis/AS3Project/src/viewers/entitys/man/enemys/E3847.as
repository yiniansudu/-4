package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3847 extends MonsterEntity
   {
      
      private var effect1HideTime:int;
      
      private var temp_effect1HideTime:int;
      
      private var skill2_addAttackedBuffs:Array;
      
      private var skill5_monsterIds:Array;
      
      private var skill5_attackChance:int;
      
      private var skill5_limitAttack:Object;
      
      private var skill5_noFindAddBuffs:Array;
      
      private var skill5_monsterBirths:Array;
      
      private var sons5:Array = [];
      
      private var sons5RightMonsterId:int;
      
      private var attackNum:int;
      
      private var _son1:PlayerEntity;
      
      private var _son1_pos:Vec2 = new Vec2();
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var skill5_hideAddBuffs:Array = [];
      
      private var skill5_showRemoveBuffs:Array = [];
      
      public function E3847()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.effect1HideTime = 12000;
         this.skill2_addAttackedBuffs = [];
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.effect1HideTime = this.userVo.configVo.param2.skill1.hideTime;
               this.skill2_addAttackedBuffs = this.userVo.configVo.param2.skill2.addAttackedBuffs;
               this.skill5_monsterIds = this.userVo.configVo.param2.skill5.monsterIds;
               this.skill5_attackChance = this.userVo.configVo.param2.skill5.attackChance;
               this.skill5_limitAttack = this.userVo.configVo.param2.skill5.limitAttack;
               this.skill5_noFindAddBuffs = this.userVo.configVo.param2.skill5.noFindAddBuffs;
               this.skill5_monsterBirths = this.userVo.configVo.param2.skill5.monsterBirths;
               this.skill5_hideAddBuffs = this.userVo.configVo.param2.skill5.hideAddBuffs;
               this.skill5_showRemoveBuffs = this.userVo.configVo.param2.skill5.showRemoveBuffs;
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            }
         }
         catch(error:Error)
         {
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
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
         var _loc3_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc7_:int = 0;
         var _loc2_:MonsterEntity = null;
         var _loc4_:int = 0;
         var _loc6_:MonsterEntity = null;
         super.advanceTime(param1);
         if(this.temp_effect1HideTime > 0)
         {
            this.temp_effect1HideTime -= param1;
            if(this._son1 && _son1.body)
            {
               _son1_pos.setxy(_son1.body.position.x,_son1.body.position.y);
            }
            if(this.temp_effect1HideTime <= 0)
            {
               this.show(_son1_pos);
            }
         }
         if(this.sons5.length > 0)
         {
            _loc3_ = false;
            _loc5_ = false;
            _loc7_ = 0;
            while(_loc7_ < this.sons5.length)
            {
               _loc2_ = this.sons5[_loc7_].man;
               if(_loc2_ && _loc2_.userVo && _loc2_.isDie)
               {
                  if(_loc2_.manConfigVo.id == this.sons5RightMonsterId)
                  {
                     _loc3_ = true;
                  }
                  else
                  {
                     this.sons5[_loc7_].man = null;
                     _loc5_ = true;
                  }
                  this.attackNum++;
               }
               _loc7_++;
            }
            if(_loc3_ && attackNum < 3)
            {
               this.removeSons5();
               this.show(null);
            }
            else if(attackNum >= this.skill5_attackChance)
            {
               this.removeSons5();
               this.show(null);
               BuffModelManager.getIns().createBuff(this.skill5_noFindAddBuffs,[],1,this.userVo);
            }
            else if(_loc5_ && !_loc3_)
            {
               _loc4_ = 0;
               while(_loc4_ < this.sons5.length)
               {
                  _loc6_ = this.sons5[_loc4_].man;
                  if(_loc6_)
                  {
                     if(_loc6_.userVo.configVo.id == this.sons5RightMonsterId)
                     {
                        _loc6_.playAni(41,false);
                     }
                     else
                     {
                        _loc6_.playAni(71,false);
                     }
                  }
                  _loc4_++;
               }
            }
         }
      }
      
      private function removeSons5() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MonsterEntity = null;
         _loc2_ = 0;
         while(_loc2_ < this.sons5.length)
         {
            if(this.sons5[_loc2_])
            {
               _loc1_ = this.sons5[_loc2_].man;
               if(_loc1_)
               {
                  _loc1_.destory();
               }
            }
            _loc2_++;
         }
         this.sons5.length = 0;
      }
      
      private function show(param1:Vec2) : void
      {
         var _loc3_:int = 0;
         if(this.isDie)
         {
            return;
         }
         this.isReadyCanAI = true;
         this.active = true;
         this.Enabled = true;
         this._isHide = false;
         if(param1 && this.body)
         {
            this.body.position = param1;
         }
         var _loc2_:Array = this.skill5_showRemoveBuffs;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toHide")
         {
            this.toHide();
            this.temp_effect1HideTime = this.effect1HideTime;
         }
         if(param1.frameLabel == "toSummonMonster")
         {
            this.attackNum = 0;
            this.addeffect1son();
            this.toHide();
            BuffModelManager.getIns().createBuff(this.skill5_hideAddBuffs,[],1,this.userVo);
         }
      }
      
      private function toHide() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         this.toIdle();
         this.display.visible = false;
         this._isHide = true;
         this.Enabled = false;
         this.isReadyCanAI = false;
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:int = currentActionState;
         super.onHurt();
         if(_loc1_ == 72)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            this.toIdle();
            this.toAttack(43);
            if(_attackUserVo && this.skill2_addAttackedBuffs.length > 0)
            {
               BuffModelManager.getIns().createBuff(this.skill2_addAttackedBuffs,[],1,_attackUserVo);
            }
         }
      }
      
      private function addeffect1son() : void
      {
         var _loc5_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         this.removeSons5();
         var _loc3_:int = BattleModelManager.getIns().getRandom() * this.skill5_monsterIds.length;
         this.sons5RightMonsterId = this.skill5_monsterIds[_loc3_];
         SimpleTextLog.getIns().log2("sons5RightMonsterId=",sons5RightMonsterId);
         var _loc1_:Number = 0;
         _loc5_ = 0;
         while(_loc5_ < this.skill5_monsterIds.length)
         {
            _loc2_ = new SkillConfigVO();
            _loc2_.summonMonster = this.skill5_monsterIds[_loc5_];
            _loc2_.summonBuff = [];
            _loc2_.summonCoord = new Point();
            _loc4_ = new Vector2D(this.skill5_monsterBirths[_loc5_][0],this.skill5_monsterBirths[_loc5_][1]);
            this.createSonMonster(_loc2_,_loc4_);
            _loc5_++;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = null;
         var _loc4_:* = null;
         super.addSon(param1);
         param1.isHide = true;
         if(skill5_monsterIds.indexOf(param1.userVo.configVo.id) > -1)
         {
            sons5.push({"man":param1});
            if(param1.userVo.configVo.id == this.sons5RightMonsterId)
            {
               param1.playAni(41,false);
            }
            else
            {
               param1.playAni(71,false);
            }
         }
         if(param1 is E3850)
         {
            _son1 = param1 as PlayerEntity;
         }
      }
      
      override public function destory() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MonsterEntity = null;
         super.destory();
         _loc2_ = 0;
         while(_loc2_ < this.sons5.length)
         {
            if(this.sons5[_loc2_])
            {
               _loc1_ = this.sons5[_loc2_].man;
               if(_loc1_)
               {
                  _loc1_.destory();
               }
            }
            _loc2_++;
         }
         this.sons5.length = 0;
         if(_son1)
         {
            _son1.goToDie();
            _son1 = null;
         }
      }
   }
}

