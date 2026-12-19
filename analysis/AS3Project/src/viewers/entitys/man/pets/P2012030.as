package viewers.entitys.man.pets
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffConfigVO;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.enemys.skills.Buff9902101;
   import viewers.entitys.man.enemys.skills.SeekSkill;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class P2012030 extends PetEntity
   {
      
      private var currAtkNode:int = 0;
      
      private var currAddAtk:int = 0;
      
      private var buff_atk:int;
      
      private var bid:int;
      
      private var buffEff:BuffEffectEntity;
      
      private var buff:BuffVO;
      
      private var skillConfigVo2:SkillConfigVO;
      
      private var seeks:Array = [];
      
      private var _skill3Lv:int;
      
      private var buff3cd:int = -1;
      
      private var ts:Vector.<ICollide>;
      
      private var buff2Time:int;
      
      private var _buff9902101:Array = [];
      
      public function P2012030()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         checkUpdateHp(param1);
      }
      
      private function checkUpdateHp(param1:Number) : void
      {
         var _loc2_:RoleEntity = null;
         var _loc5_:int = 0;
         var _loc3_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,5008701);
         if(!_loc3_)
         {
            return;
         }
         if(buff2Time < 1000)
         {
            buff2Time += param1;
            return;
         }
         buff2Time -= 1000;
         var _loc4_:Array = [5008701];
         _loc5_ = 0;
         while(_loc5_ < ts.length)
         {
            _loc2_ = ts[_loc5_] as RoleEntity;
            if(_loc2_)
            {
               if(_loc2_.userVo.enabled != false)
               {
                  updatehp(_loc2_.userVo,_loc4_[0],_skill3Lv);
               }
            }
            _loc5_++;
         }
      }
      
      override protected function skill2() : void
      {
         var _loc4_:RoleEntity = null;
         var _loc1_:Buff9902101 = null;
         var _loc9_:int = 0;
         var _loc7_:BuffEffectEntity = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:BuffEffectEntity = null;
         var _loc8_:Buff9902101 = null;
         super.skill2();
         if(!skillConfigVo2)
         {
            skillConfigVo2 = skillConfigVo;
         }
         bid = 9902101;
         buff_atk = skillConfigVo.skillDefault + skillConfigVo.skillAdd * skillConfigVo.getRealLevel;
         SimpleTextLog.getIns().log2("skillConfigVo.getRealLevel",skillConfigVo.skillDefault,skillConfigVo.skillAdd,skillConfigVo.getRealLevel);
         var _loc2_:Vector.<ICollide> = getMeSameCamp();
         if(_buff9902101 && _buff9902101.length > 0)
         {
            while(_buff9902101.length > 0)
            {
               _loc1_ = _buff9902101.shift();
               _loc1_.destroy();
            }
         }
         _buff9902101 = [];
         this.ts = _loc2_;
         _loc9_ = 0;
         while(_loc9_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc9_] as RoleEntity;
            if(_loc4_)
            {
               if(!(_loc4_.userVo.enabled == false || _loc4_.isDie || _loc4_.deleted))
               {
                  BuffModelManager.getIns().createBuff([9902101],[],1,_loc4_.userVo);
                  _loc7_ = null;
                  _loc5_ = _loc4_.getDisplayLayer(1).numChildren;
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_)
                  {
                     _loc3_ = _loc4_.getDisplayLayer(1).getChildAt(_loc6_) as BuffEffectEntity;
                     if(_loc3_ && _loc3_.buffvo && _loc3_.buffvo.config.id == 9902101)
                     {
                        _loc7_ = _loc3_;
                     }
                     _loc6_++;
                  }
                  _loc8_ = new Buff9902101(this,_loc4_,skillConfigVo2,_loc7_,this.userVo.allatk,buff_atk,4);
                  _loc4_.addBuff9902101(_loc8_);
                  _buff9902101.push(_loc8_);
               }
            }
            _loc9_++;
         }
      }
      
      private function updateAtk() : void
      {
         trace("this.currAddAtk",this.currAddAtk);
         this.userVo.updatePropertyByBuff(-this.currAddAtk,"atk");
         trace("this.userVo.allatk 1  ",this.userVo.allatk);
         if(currAtkNode > 0)
         {
            this.currAddAtk = this.userVo.allatk * 0.025 + buff_atk * this.currAtkNode;
            this.userVo.updatePropertyByBuff(this.currAddAtk,"atk");
         }
         trace("this.userVo.allatk 2 ",this.userVo.allatk);
      }
      
      override protected function skill3() : void
      {
         var _loc2_:RoleEntity = null;
         var _loc4_:int = 0;
         super.skill3();
         var _loc1_:Vector.<ICollide> = getMeSameCamp();
         var _loc3_:Array = [5008601,5008701,5008801];
         _skill3Lv = skillConfigVo.getRealLevel;
         this.ts = _loc1_;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc4_] as RoleEntity;
            if(_loc2_)
            {
               if(!(_loc2_.userVo.enabled == false || _loc2_.isDie || _loc2_.deleted))
               {
                  BuffModelManager.getIns().createBuff([5008701],[],1,_loc2_.userVo);
                  updatehp(_loc2_.userVo,_loc3_[0],_skill3Lv);
                  updatehp(_loc2_.userVo,_loc3_[1],_skill3Lv);
                  updatehp(_loc2_.userVo,_loc3_[2],_skill3Lv);
                  if(_loc2_.userVo.hp / _loc2_.userVo.allhpMax <= 0.3)
                  {
                     if(this.buff3cd == -1 || GameFrame.time - this.buff3cd >= 60000)
                     {
                        updatehp(_loc2_.userVo,_loc3_[2],_skill3Lv);
                     }
                  }
               }
            }
            _loc4_++;
         }
         this.buff3cd = GameFrame.time;
      }
      
      private function getMeSameCamp() : Vector.<ICollide>
      {
         var _loc1_:Vector.<ICollide> = undefined;
         var _loc2_:* = null;
         if(this.userVo.campId == 1)
         {
            _loc1_ = BattleModelManager.getIns().getCamp1();
         }
         else if(this.userVo.campId == 2)
         {
            _loc1_ = BattleModelManager.getIns().getCamp2();
         }
         return _loc1_;
      }
      
      private function updatehp(param1:UserVO, param2:int, param3:int) : void
      {
         var _loc6_:BuffConfigVO = BuffModelManager.getIns().getBuffById(param2);
         var _loc4_:Number = this.userVo.hpMax * (_loc6_.attributeV1 + _loc6_.attributeV2 * (param3 - 1));
         if(param1.isPk || param1.isQc)
         {
            _loc4_ *= CommonConfig.pkReHpRate;
         }
         _loc4_ = checkCanNotUpdateHp(this.userVo,_loc4_);
         _loc4_ = param1.getHpValue(_loc4_);
         param1.updateHP(_loc4_,false);
         if(isNaN(param1.buff_reduce_hpPer))
         {
            param1.buff_reduce_hpPer = 1;
         }
         var _loc5_:Number = _loc4_;
         if(_loc5_ < 0)
         {
            _loc5_ *= param1.buff_reduce_hpPer;
            _loc5_ = this.reduce_debuff_per(_loc5_,param1);
            param1.buff_reduce_hpTotal += _loc5_;
         }
         ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
            "userVo":param1,
            "hp":_loc4_,
            "from":"t4"
         });
      }
      
      private function reduce_debuff_per(param1:Number, param2:UserVO) : Number
      {
         if(param1 < 0 && param2.propertyVo)
         {
            param1 *= param2.propertyVo.reduce_debuff_per;
         }
         return param1;
      }
      
      private function checkCanNotUpdateHp(param1:UserVO, param2:int) : int
      {
         if(param1.isDie)
         {
            return 0;
         }
         if(param2 < 0)
         {
            return param2;
         }
         if(param1.canAddHp == false)
         {
            return 0;
         }
         return param2;
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:int = currentActionState;
         super.onHurt();
      }
      
      private function checkAtk() : void
      {
         var _loc1_:int = 0;
         var _loc2_:RoleEntity = null;
         var _loc3_:SkillConfigVO = null;
         if(this.currAtkNode > 0)
         {
            this.currAtkNode--;
            this.updateAtk();
            if(buffEff)
            {
               _loc1_ = 4 - this.currAtkNode + 1;
               if(_loc1_ == 5)
               {
                  buffEff.GotoAndPlay(_loc1_);
                  this.buff = null;
               }
               else
               {
                  buffEff.GotoAndStop(_loc1_);
               }
            }
            if(_attackUserVo)
            {
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(_attackUserVo.entitieId) as RoleEntity;
               if(_loc2_)
               {
                  _loc3_ = skillConfigVo2.subs[0].clone();
                  _loc3_.assetLink = ["effect2_1"];
                  _loc3_.arrow = 1;
                  _loc3_.shootThrough = 0;
                  _loc3_.x = 0;
                  _loc3_.y = 0;
                  _loc3_.shootTime = 8000;
                  this.seeks.push(new SeekSkill(this.position.clone(),_loc2_,this.direction,_loc3_,this.addSKillEntity("effect2_1",_loc3_,this.position,true,this.userVo.campId),this.userVo.campId));
               }
            }
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.addBuff(param1,param2);
      }
   }
}

