package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4244 extends MonsterEntity
   {
      
      private var _sonMonsterId:int = 0;
      
      private var _son:MonsterEntity;
      
      private var _logic:Object;
      
      private var _isSkill5:Boolean = false;
      
      private var effect5_1:SkillEntity;
      
      private var subHpMpDict:Object;
      
      private var isAttack2:Boolean;
      
      private var isSkill5:Boolean;
      
      public function E4244()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            this._sonMonsterId = this.userVo.configVo.param2.logic.sonMonsterId || 4251;
            this._logic = this.userVo.configVo.param2.logic;
            this._logic.currTime = this._logic.interval;
            this._logic.skill5.currTime = 0;
         }
         catch(error:Error)
         {
         }
         this.subHpMpDict = {};
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc5_:PlayerEntity = null;
         var _loc3_:PlayerEntity = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:PlayerEntity = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         super.advanceTime(param1);
         if(this.isAttack2 && this.currentActionState != 42)
         {
            this.toShow(null);
            this.isAttack2 = false;
            toResumeAI();
            this.isCloseAI = false;
         }
         else if(this.isSkill5 && this.currentActionState != 75)
         {
            this.isSkill5 = false;
            toResumeAI();
            this.isCloseAI = false;
            this.isHide = false;
         }
         if(this._son)
         {
            this._logic.currTime += param1;
            if(this._logic.currTime >= this._logic.interval)
            {
               this._logic.currTime -= this._logic.interval;
               _loc5_ = this.getPlayer1();
               _loc3_ = this.getPlayer2();
               _loc9_ = 0;
               _loc8_ = 0;
               if(_loc5_)
               {
                  _loc9_ = calHp(_loc5_);
               }
               if(_loc3_)
               {
                  _loc8_ = calHp(_loc3_);
               }
               _loc2_ = _loc9_ + _loc8_;
               _loc2_ = _loc2_ * this._logic.hp_y + this._logic.hpFixed;
               this._son.userVo.hpMax += _loc2_;
               this._son.userVo.protectedData.setValue("hpMax",this._son.userVo.hpMax);
               this._son.userVo.updateHP(_loc2_,true);
            }
         }
         if(this._isSkill5)
         {
            this._logic.skill5.currTime += param1;
            if(this._logic.skill5.currTime >= this._logic.skill5.interval)
            {
               this._isSkill5 = false;
               this._logic.skill5.currTime = 0;
               this.toHide();
               this.toAttack(42);
               this.isAttack2 = true;
               if(this._son && this._son.userVo.hp > 0)
               {
                  this._son.goToDie();
               }
               this._son = null;
            }
            else if(this._son && this._son.userVo.isDie)
            {
               this.toHide();
               this.toAttack(42);
               this.isAttack2 = true;
               if(this.effect5_1)
               {
                  this.effect5_1.destory();
                  this.effect5_1 = null;
               }
               for(var _loc10_ in this.subHpMpDict)
               {
                  _loc6_ = this.subHpMpDict[_loc10_][0];
                  _loc7_ = int(this.subHpMpDict[_loc10_][1]);
                  _loc4_ = int(this.subHpMpDict[_loc10_][2]);
                  if(_loc6_)
                  {
                     _loc6_.userVo.updateHP(_loc7_,true);
                     _loc6_.userVo.updateMp(_loc4_,true);
                  }
               }
               this._son = null;
               this._isSkill5 = false;
            }
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:RoleConfigVO = null;
         super.addSon(param1);
         if(param1)
         {
            this._logic.currTime = this._logic.interval;
            this.subHpMpDict = {};
            _loc2_ = param1.userVo.configVo;
            if(_loc2_ && _loc2_.id == this._sonMonsterId)
            {
               this._son = param1 as MonsterEntity;
            }
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         this._isSkill5 = true;
         this.isHide = true;
         this._logic.skill5.currTime = 0;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect5_1")
         {
            this.effect5_1 = _loc14_;
         }
         return _loc14_;
      }
      
      private function calHp(param1:PlayerEntity) : int
      {
         var _loc4_:UserVO = param1.userVo;
         var _loc3_:int = _loc4_.allhpMax * this._logic.hpPercent;
         if(_loc4_.hp - _loc3_ < 1)
         {
            _loc3_ = _loc4_.hp - 1;
         }
         var _loc2_:int = _loc4_.allmpMax * this._logic.mpPercent;
         _loc4_.updateHP(-_loc3_,true);
         _loc4_.updateMp(-_loc2_,true);
         if(!this.subHpMpDict.hasOwnProperty(param1.entitieId))
         {
            this.subHpMpDict[param1.entitieId] = [param1,0,0];
         }
         this.subHpMpDict[param1.entitieId][1] += _loc3_;
         this.subHpMpDict[param1.entitieId][2] += _loc2_;
         return _loc3_;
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
      
      protected function toHide() : void
      {
         toPauseAI();
         this._isHide = true;
         this.Enabled = false;
         this.isCloseAI = true;
      }
      
      public function toShow(param1:Vec2) : void
      {
         if(this.isDie)
         {
            return;
         }
         this.isReadyCanAI = true;
         this.isCloseAI = false;
         this.Enabled = true;
         this._isHide = false;
      }
   }
}

