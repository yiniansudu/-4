package viewers.entitys.man.enemys
{
   import com.ywxgame.models.manager.EventManager;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class E4169 extends MonsterEntity
   {
      
      private var mids:Object;
      
      private var _midFollow:Boolean = false;
      
      private var _checkSurvival:Boolean = true;
      
      private var logic:Object;
      
      private var _checkSurvivalTime:int = 0;
      
      private var mid2:int;
      
      private var us:Array;
      
      private var _addBuffTime:int;
      
      private var skill3Cfg:Object;
      
      public function E4169()
      {
         EventManager.on("on_pet_buffs2",this.on_pet_buffs2);
         super();
      }
      
      private function on_pet_buffs2(param1:UserVO) : void
      {
         if(this.userVo.entitieId == param1.entitieId)
         {
            this.userVo.canNotAddBuff = true;
            this.userVo.noAddBuff = true;
            EventManager.off("on_pet_buffs2",this.on_pet_buffs2);
         }
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.isHide = true;
         if(this.userVo.configVo.param2)
         {
            if(this.userVo.configVo.param2.control_mid)
            {
               this.mids = this.userVo.configVo.param2.control_mid;
            }
            if(this.userVo.configVo.param2.control_mid2)
            {
               this.mid2 = this.userVo.configVo.param2.control_mid2;
            }
            if(this.userVo.configVo.param2.logic)
            {
               this.logic = this.userVo.configVo.param2.logic;
            }
         }
         if(!this.mids)
         {
            this.mids = [4167,4168];
         }
         if(!this.mid2)
         {
            this.mid2 = 4170;
         }
         if(!this.logic)
         {
            this.logic = {
               "addBuffs":[9903701,9903801],
               "reviveState":{
                  "hp":0.1,
                  "max":2,
                  "buffId":9903801
               },
               "addBuffDelayTime":10000
            };
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc4_:RoleEntity = null;
         var _loc7_:RoleEntity = null;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:UserVO = null;
         super.advanceTime(param1);
         if(!_midFollow)
         {
            _loc3_ = 0;
            if(!us)
            {
               us = [];
            }
            us.length = 0;
            for each(_loc5_ in this.mids)
            {
               _loc4_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc5_) as RoleEntity;
               if(_loc4_)
               {
                  _loc3_++;
                  us.push(_loc4_.userVo);
                  _loc4_.setUseAttUserVo(_loc4_.userVo);
                  _loc4_.userVo.shareUvo = this.userVo;
                  if(_loc5_ == 4168 || _loc5_ == 90161)
                  {
                     _loc4_.userVo.shareBuffHpPer = 0.02;
                  }
                  else
                  {
                     _loc4_.userVo.shareBuffHpPer = 0.01;
                  }
               }
            }
            _loc7_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mid2) as RoleEntity;
            if(_loc7_)
            {
               _loc3_++;
               us.push(_loc7_.userVo);
            }
            if(_loc3_ == 3)
            {
               _midFollow = true;
               _addBuffTime = 0;
            }
         }
         if(_midFollow && _addBuffTime >= 0)
         {
            _addBuffTime -= param1;
            if(_addBuffTime <= 0)
            {
               _loc6_ = 0;
               while(_loc6_ < us.length - 1)
               {
                  _loc2_ = us[_loc6_];
                  BuffModelManager.getIns().createBuff([this.logic.addBuffs[_loc6_]],null,1,_loc2_);
                  _loc6_++;
               }
               this.logic.addBuffs.reverse();
               _addBuffTime = this.logic.addBuffDelayTime;
               _loc7_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mid2) as RoleEntity;
               if(_loc7_)
               {
                  _loc7_.playAni(71);
               }
            }
         }
         if(this.isDie || this.deleted)
         {
            for each(_loc5_ in this.mids)
            {
               _loc4_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc5_) as RoleEntity;
               if(_loc4_)
               {
                  _loc4_.userVo.shareUvo = null;
                  _loc4_.goToDie();
               }
            }
         }
      }
      
      private function getNeedCheckSurvival() : Boolean
      {
         return _checkSurvivalTime >= 1000;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:RoleEntity = null;
         var _loc4_:RoleEntity = null;
         super.toAttack(param1);
         for each(var _loc3_:int in this.mids)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc3_) as RoleEntity;
            if(_loc2_)
            {
               _loc2_.toAttack(param1);
            }
         }
         if(currentActionState == 74)
         {
            _loc4_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mid2) as RoleEntity;
            if(_loc4_)
            {
               _loc4_.toAttack(72);
            }
         }
      }
      
      override public function OnUpdateHpBy(param1:UserVO) : void
      {
         var _loc4_:Entity = null;
         var _loc3_:BuffVO = null;
         var _loc2_:int = 0;
         super.OnUpdateHpBy(param1);
         if(this.userVo.isDie)
         {
            _loc4_ = BattleModelManager.getIns().getPlayerByEntityId(param1.entitieId) as RoleEntity;
            _loc3_ = BuffModelManager.getIns().getManBuffById(param1.entitieId,this.logic.reviveState.buffId);
            if(_loc3_)
            {
               if(this.logic.reviveState.max > 0)
               {
                  param1.setHP(param1.allhpMax);
                  this.userVo.isDie = false;
                  _loc2_ = this.logic.reviveState.hp * this.userVo.hpMax;
                  this.userVo.updateHP(_loc2_,false);
                  ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
               }
               this.logic.reviveState.max--;
            }
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         var _loc1_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityChar(this.mid2) as RoleEntity;
         if(_loc1_)
         {
            _loc1_.toAttack(72);
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(us)
         {
            while(us.length > 0)
            {
               us.shift();
            }
            us = null;
         }
      }
   }
}

