package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class E3896 extends MonsterEntity
   {
      
      private var mids:Object;
      
      private var _midFollow:Boolean = false;
      
      private var survival1:Object;
      
      private var survival:Object;
      
      private var _checkSurvival:Boolean = true;
      
      private var logic:Object;
      
      private var _checkSurvivalTime:int = 0;
      
      public function E3896()
      {
         super();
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
            if(this.userVo.configVo.param2.survival1_add_buff)
            {
               this.survival1 = this.userVo.configVo.param2.survival1_add_buff;
            }
            if(this.userVo.configVo.param2.survival_add_buff)
            {
               this.survival = this.userVo.configVo.param2.survival_add_buff;
            }
            if(this.userVo.configVo.param2.logic)
            {
               this.logic = this.userVo.configVo.param2.logic;
            }
            else
            {
               this.logic = {"3891":{"skill4":{
                  "frame":118,
                  "killMid":3895
               }}};
            }
         }
         else
         {
            this.mids = {
               "3888":3890,
               "3889":3891
            };
            this.survival1 = {
               "3888":[9900217],
               "3889":[9900217]
            };
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc7_:RoleEntity = null;
         var _loc9_:RoleEntity = null;
         var _loc11_:RoleEntity = null;
         var _loc5_:RoleEntity = null;
         var _loc6_:Vector.<Entity> = undefined;
         var _loc10_:int = 0;
         super.advanceTime(param1);
         if(this.getNeedCheckSurvival1())
         {
            checkSurvival1();
         }
         this._checkSurvivalTime += param1;
         if(this.getNeedCheckSurvival())
         {
            this._checkSurvivalTime -= 1000;
            checkSurvival();
         }
         if(!_midFollow)
         {
            _loc2_ = 0;
            for(var _loc8_:String in this.mids)
            {
               _loc7_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc8_)) as RoleEntity;
               _loc9_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc8_]) as RoleEntity;
               if(_loc9_)
               {
                  _loc2_++;
                  _loc9_.setUseAttUserVo(_loc7_.userVo);
               }
            }
            if(_loc2_ == 2)
            {
               _midFollow = true;
               for(var _loc3_:String in this.mids)
               {
                  _loc11_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc3_]) as RoleEntity;
                  if(_loc11_)
                  {
                     _loc11_.isHide = true;
                  }
               }
            }
         }
         for(var _loc4_:String in this.logic)
         {
            _loc5_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc4_)) as RoleEntity;
            if(_loc5_)
            {
               if(_loc5_.currentActionState == 74)
               {
                  if(!_loc5_.userVo.otherData)
                  {
                     _loc5_.userVo.otherData = {"release":true};
                  }
                  if(_loc5_.nowAnimation.currentFrame >= this.logic[_loc4_].skill4.frame)
                  {
                     _loc6_ = BattleModelManager.getIns().getPlayerByEntityChars(this.logic[_loc4_].skill4.killMid).concat();
                     _loc10_ = 0;
                     while(_loc10_ < _loc6_.length)
                     {
                        ManEntity(_loc6_[_loc10_]).toAttack(74);
                        _loc10_++;
                     }
                  }
               }
               else
               {
                  if(!_loc5_.userVo.otherData)
                  {
                     _loc5_.userVo.otherData = {"release":false};
                  }
                  if(_loc5_.userVo.otherData.release)
                  {
                     _loc5_.userVo.otherData.release = false;
                  }
               }
            }
         }
      }
      
      private function getNeedCheckSurvival() : Boolean
      {
         return _checkSurvivalTime >= 1000;
      }
      
      private function checkSurvival() : void
      {
         var _loc3_:RoleEntity = null;
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         var _loc5_:RoleEntity = null;
         for(var _loc4_:String in this.survival)
         {
            _loc3_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc4_)) as RoleEntity;
            if(_loc3_)
            {
               _loc2_ = getPlayer1();
               if(_loc2_ && !BuffModelManager.getIns().getManBuffById(_loc2_.userVo.entitieId,this.survival[_loc4_][0]))
               {
                  BuffModelManager.getIns().createBuff(this.survival[_loc4_],[],1,_loc2_.userVo);
               }
               _loc1_ = getPlayer2();
               if(_loc1_ && !BuffModelManager.getIns().getManBuffById(_loc1_.userVo.entitieId,this.survival[_loc4_][0]))
               {
                  BuffModelManager.getIns().createBuff(this.survival[_loc4_],[],1,_loc1_.userVo);
               }
            }
            else
            {
               _loc5_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc4_]) as RoleEntity;
               if(_loc5_)
               {
                  _loc5_.goToDie();
               }
            }
         }
      }
      
      private function getNeedCheckSurvival1() : Boolean
      {
         return _checkSurvival;
      }
      
      private function checkSurvival1() : void
      {
         var _loc4_:RoleEntity = null;
         var _loc6_:RoleEntity = null;
         var _loc3_:PlayerEntity = null;
         var _loc2_:PlayerEntity = null;
         _loc4_ = null;
         var _loc7_:RoleEntity = null;
         var _loc1_:int = 0;
         for(var _loc5_:String in this.survival1)
         {
            _loc4_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc5_)) as RoleEntity;
            if(_loc4_)
            {
               _loc1_++;
            }
            else
            {
               _loc6_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc5_]) as RoleEntity;
               if(_loc6_)
               {
                  _loc6_.goToDie();
               }
               _loc3_ = getPlayer1();
               if(_loc3_ && BuffModelManager.getIns().getManBuffById(_loc3_.userVo.entitieId,this.survival[_loc5_][0]))
               {
                  BuffModelManager.getIns().del(BuffModelManager.getIns().getManBuffById(_loc3_.userVo.entitieId,this.survival[_loc5_][0]));
               }
               _loc2_ = getPlayer2();
               if(_loc2_ && BuffModelManager.getIns().getManBuffById(_loc2_.userVo.entitieId,this.survival[_loc5_][0]))
               {
                  BuffModelManager.getIns().del(BuffModelManager.getIns().getManBuffById(_loc2_.userVo.entitieId,this.survival[_loc5_][0]));
               }
            }
         }
         if(_loc1_ == 1)
         {
            for(_loc5_ in this.survival1)
            {
               _loc4_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc5_)) as RoleEntity;
               if(_loc4_)
               {
                  BuffModelManager.getIns().createBuff(this.survival1[_loc5_],[],1,_loc4_.userVo);
                  _loc7_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc5_]) as RoleEntity;
                  BuffModelManager.getIns().createBuff(this.survival1[_loc5_],[],1,_loc7_.userVo);
               }
            }
            _checkSurvival = false;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:RoleEntity = null;
         var _loc4_:RoleEntity = null;
         super.toAttack(param1);
         for(var _loc3_:String in this.mids)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc3_)) as RoleEntity;
            if(_loc2_)
            {
               _loc2_.toAttack(param1);
               if(_loc2_.currentActionState == param1)
               {
                  _loc4_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc3_]) as RoleEntity;
                  if(_loc4_)
                  {
                     _loc4_.toAttack(param1);
                  }
               }
            }
         }
      }
      
      override public function GetChildNum() : int
      {
         var _loc2_:RoleEntity = null;
         var _loc1_:int = 0;
         for(var _loc3_:String in this.survival1)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(int(_loc3_)) as RoleEntity;
            if(_loc2_)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
   }
}

