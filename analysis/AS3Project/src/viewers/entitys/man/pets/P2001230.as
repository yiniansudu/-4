package viewers.entitys.man.pets
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.PetUserVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class P2001230 extends PetEntity
   {
      
      private var _sons:Array = [];
      
      private var _deadNum:int;
      
      private var _effect3Time:Number;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      protected var sonPos:Array;
      
      protected var tsonPos:Array;
      
      private var effect5:Boolean;
      
      private var cd:int = 0;
      
      public function P2001230()
      {
         super();
         this.sonPos = [100,150,200];
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:RoleEntity = null;
         if(this.effect5)
         {
            this.isReadyCanAI = false;
         }
         super.advanceTime(param1);
         _loc4_ = _sons.length - 1;
         while(_loc4_ >= 0)
         {
            var _loc5_:int = 1;
            var _loc6_:Number = _sons[_loc4_][_loc5_] + param1;
            _sons[_loc4_][_loc5_] = _loc6_;
            if(_sons[_loc4_][1] >= this.getSonTime() || isDie)
            {
               _loc3_ = this._sons.splice(_loc4_,1);
               _loc2_ = _loc3_[0][0];
               _loc2_.goToDie();
            }
            _loc4_--;
         }
         if(currentActionState == 73)
         {
            this._effect3Time += param1;
            if(this._effect3Time >= this.getSummonTime())
            {
               this.ZhaoHuan2(this._skillConfigVo3);
               this._effect3Time = NaN;
            }
         }
         if(effect5 && this.currentActionState != 756)
         {
            isUnbeatable = false;
            effect5 = false;
            this._actionState = 0;
            toIdle();
            this.isReadyCanAI = true;
            removeAI();
            clearStiff();
            this.removeallai();
         }
      }
      
      private function removeallai() : void
      {
         var _loc1_:int = 0;
         if(_AIs && _AIs.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < _AIs.length)
            {
               _AIs[_loc1_].clear();
               _loc1_++;
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(effect5 || this.currentActionState == 756)
         {
            isUnbeatable = false;
            effect5 = false;
            this._actionState = 0;
            toIdle();
            this.isReadyCanAI = true;
            removeAI();
            clearStiff();
            this.removeallai();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         this._effect3Time = 0;
         this._skillConfigVo3 = this.skillConfigVo;
         this.tsonPos = this.sonPos.concat();
      }
      
      protected function getSonTime() : int
      {
         return 10000;
      }
      
      protected function getSummonTime() : int
      {
         return 627;
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         super.onCreateUVOAtZhaoHuan(param1);
         if(param1)
         {
            _loc2_ = 0.1;
            _loc3_ = 1;
            param1.hp = this.userVo.hpMax * _loc2_;
            param1.hpMax = param1.hp;
            param1.atk = this.userVo.allatk * _loc3_;
            param1.critical = this.userVo.allcritical * _loc3_;
            param1.dodge = this.userVo.alldodge * _loc3_;
            param1.hit = this.userVo.allhit * _loc3_;
            param1.phyDef = this.userVo.allphyDef * _loc3_;
            param1.toughness = this.userVo.alltoughness * _loc3_;
            param1.lucky = this.userVo.alllucky * _loc3_;
            param1.guardian = this.userVo.allguardian * _loc3_;
            param1.reHP = this.userVo.allreHP * _loc3_;
            param1.protectedData.build(param1.cloneToObject());
            SkillConfigVO(param1.configVo.skills["attack1"]).level = this._skillConfigVo3.getRealLevel;
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         this._skillConfigVo3 = param1;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         var _loc4_:Vector2D = this.position.clone();
         if(tsonPos.length > 0)
         {
            _loc4_.x += tsonPos.shift() * _direction;
         }
         _loc4_.y += param2.summonCoord.y;
         param1.setXY(_loc4_.x,param1.y);
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      protected function ZhaoHuan2(param1:SkillConfigVO) : void
      {
         this.checkZhaoHuan2(param1);
         this.checkZhaoHuan2(param1);
         this.checkZhaoHuan2(param1);
      }
      
      protected function checkZhaoHuan2(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _sons.push([param1,0]);
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         var _loc3_:String = this.userVo.entitieId + "";
         try
         {
            _loc3_ = PetUserVO(this.userVo).petInfo.petItemVo.entityId;
         }
         catch(error:Error)
         {
         }
         var _loc4_:SkillConfigVO = _manConfigVo.skills[ActionState.getName(756)];
         if(!BattleModelManager.getIns().gameData.hasOwnProperty(_loc3_))
         {
            BattleModelManager.getIns().gameData[_loc3_] = {};
         }
         if(!BattleModelManager.getIns().gameData[_loc3_].hasOwnProperty("cd"))
         {
            BattleModelManager.getIns().gameData[_loc3_]["cd"] = 0;
         }
         if(!BattleModelManager.getIns().gameData[_loc3_].hasOwnProperty("deadNum"))
         {
            BattleModelManager.getIns().gameData[_loc3_]["deadNum"] = 0;
         }
         this.cd = BattleModelManager.getIns().gameData[_loc3_]["cd"];
         this._deadNum = BattleModelManager.getIns().gameData[_loc3_]["deadNum"];
         var _loc2_:int = GameFrame.time - cd;
         this._deadNum++;
         BattleModelManager.getIns().gameData[_loc3_]["deadNum"] = this._deadNum;
         if(isKillByDeadEntity)
         {
            _loc2_ = 0;
            this._deadNum = 0;
         }
         if(_loc2_ >= 60000 || this._deadNum == 1)
         {
            if(_loc4_ && _loc4_.level > 0)
            {
               removeAI();
               clearStiff();
               BattleModelManager.getIns().gameData[_loc3_]["cd"] = GameFrame.time;
               _loc1_ = this.userVo.hpMax * (0.3 + (_loc4_.level - 1) * 0.03);
               SimpleTextLog.getIns().log2("per=",0.3 + (_loc4_.level - 1) * 0.03);
               SimpleTextLog.getIns().log2("hp=",_loc1_);
               this.userVo.isDie = false;
               this.userVo.updateHP(_loc1_,false);
               this.isReadyCanAI = false;
               isUnbeatable = true;
               BuffModelManager.getIns().createBuff([1001301],null,1,this.userVo);
               if(!effect5)
               {
                  this._isAttack = false;
                  this._actionState = 0;
                  this.setVelocity(0,0);
                  toAttack(756);
                  effect5 = true;
                  return;
               }
            }
            else
            {
               super.setToDie();
            }
         }
         else
         {
            super.setToDie();
         }
      }
      
      override public function canCollide() : Boolean
      {
         return super.canCollide();
      }
      
      protected function getCD(param1:String) : int
      {
         return this.cd;
      }
      
      override public function destory() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc1_:RoleEntity = null;
         _loc3_ = _sons.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = this._sons[_loc3_];
            _loc1_ = _loc2_[0];
            _loc1_.goToDie();
            _loc3_--;
         }
         _sons.length = 0;
         super.destory();
      }
      
      override public function getBuffToRole() : Array
      {
         var _loc1_:SkillConfigVO = null;
         if(this.userVo && this.userVo.charID)
         {
            if(this.userVo.charID == 2001230 || this.userVo.charID == 2001231)
            {
               _loc1_ = _manConfigVo.skills[ActionState.getName(756)];
               if(_loc1_ && _loc1_.level > 0)
               {
                  return [5016101];
               }
            }
         }
         return [];
      }
   }
}

