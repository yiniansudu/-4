package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.RaySkill3508;
   import viewers.entitys.others.OutDeleteBuffEntity;
   
   public class E3508 extends MonsterEntity
   {
      
      private static const ADD_HP_PER:Number = -0.1;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _mpSons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _hpSons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var outbuff:OutDeleteBuffEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _rayskills:Vector.<RaySkill3508> = new Vector.<RaySkill3508>();
      
      public function E3508()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onAttacking() : void
      {
         if(currentActionState == 72)
         {
         }
         if(currentActionState == 71)
         {
         }
         super.onAttacking();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:* = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         super.advanceTime(param1);
         var _loc4_:int = 0;
         var _loc2_:int = -1;
         _loc4_ = 0;
         while(_loc4_ < _hpSons.length)
         {
            _loc2_ = -1;
            if(_hpSons[_loc4_].isDie)
            {
               UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_per = UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_per - -0.1;
               if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_per = UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_per - -0.1;
                  _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_target.indexOf(_hpSons[_loc4_]);
                  if(_loc2_ > -1)
                  {
                     UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_target.splice(_loc2_,1);
                  }
               }
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_target.indexOf(_hpSons[_loc4_]);
               if(_loc2_ > -1)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_target.splice(_loc2_,1);
               }
               _hpSons.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         _loc4_ = 0;
         while(_loc4_ < _mpSons.length)
         {
            _loc2_ = -1;
            if(_mpSons[_loc4_].isDie)
            {
               UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_per = UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_per - -0.1;
               if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_per = UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_per - -0.1;
                  _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_target.indexOf(_mpSons[_loc4_]);
                  if(_loc2_ > -1)
                  {
                     UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_target.splice(_loc2_,1);
                  }
               }
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_target.indexOf(_mpSons[_loc4_]);
               if(_loc2_ > -1)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_target.splice(_loc2_,1);
               }
               _mpSons.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
         var _loc5_:Boolean = false;
         if(currentActionState == 71)
         {
            _buff_ba_ti2 = true;
            if(_rayskills.length > 0)
            {
               _loc8_ = 0;
               while(_loc8_ < _rayskills.length)
               {
                  if(_rayskills[_loc8_].inRange)
                  {
                     _loc5_ = true;
                     break;
                  }
                  _loc8_++;
               }
               if(_loc5_ == false)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _rayskills.length)
                  {
                     _rayskills[_loc6_].Destroy();
                     _loc6_++;
                  }
                  _rayskills.length = 0;
                  toIdle();
               }
            }
         }
         else
         {
            _buff_ba_ti2 = false;
            _loc7_ = 0;
            while(_loc7_ < _rayskills.length)
            {
               _rayskills[_loc7_].Destroy();
               _loc7_++;
            }
            _rayskills.length = 0;
         }
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
         if(outbuff)
         {
            outbuff.destory();
         }
         var _loc1_:Rectangle = new Rectangle(0,0,800,400);
         _loc1_.x = this.position.x + this.direction * this.skillConfigVo.x;
         _loc1_.y = this.position.y;
         outbuff = new OutDeleteBuffEntity(_loc1_,0,0);
         GameFrame.juggler.delayCall(addeffect1_1,660);
      }
      
      private function addeffect1_1() : void
      {
         var _loc1_:SkillEntity = null;
         var _loc2_:SkillEntity = null;
         var _loc3_:SkillEntity = null;
         var _loc4_:SkillConfigVO = _skillConfigVo1.clone();
         for each(var _loc5_:ICollide in BattleModelManager.getIns().getCamp1())
         {
            _loc1_ = addSKillEntity("effect1_1",_loc4_,this.position.clone(),true,this.userVo.campId);
            _loc2_ = addSKillEntity("effect1_2",_loc4_,this.position.clone(),true,this.userVo.campId);
            _loc3_ = addSKillEntity("effect1_2",_loc4_,this.position.clone(),true,0);
            _loc1_.setLayerIndex(1000);
            _loc2_.setLayerIndex(1000);
            _loc3_.setLayerIndex(2000);
            _loc1_.updateDirection(1);
            _loc2_.updateDirection(1);
            _loc3_.updateDirection(1);
            _rayskills.push(new RaySkill3508(_loc1_,_loc2_,_loc3_,_loc5_ as PlayerEntity));
         }
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
         var _loc1_:Number = 330;
         effeff21(_loc1_);
         _loc1_ += 1000;
         effeff22(_loc1_);
         _loc1_ += 1000;
         effeff23(_loc1_);
         _loc1_ += 1000;
         effeff24(_loc1_);
      }
      
      private function toeffect21(param1:Number) : void
      {
         var _loc2_:int = 0;
         _loc2_ = BattleModelManager.getIns().getRandom() * 4 + 1;
         if(_loc2_ == 1)
         {
            effeff21(param1);
         }
         else if(_loc2_ == 2)
         {
            effeff22(param1);
         }
         else if(_loc2_ == 3)
         {
            effeff23(param1);
         }
         else if(_loc2_ == 4)
         {
            effeff24(param1);
         }
      }
      
      private function getRandX() : Number
      {
         return BattleModelManager.getIns().getRandom() * this.screenRange.width + this.screenRange.x;
      }
      
      private function getRandY() : Number
      {
         return BattleModelManager.getIns().getRandom() * this.screenRange.height + this.screenRange.y;
      }
      
      private function effeff21(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
      }
      
      private function effeff22(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
      }
      
      private function effeff23(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
      }
      
      private function effeff24(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff2_1,param1,_loc2_);
      }
      
      private function addEff2_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc3_:Vector2D = _loc5_.subtract(param1);
         _loc4_.shootTime = Math.abs(_loc3_.length) / _loc4_.shootSpeedX * 1000 / 3;
         _loc3_.normalize();
         _loc4_.shootSpeedY = Math.sin(_loc3_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc3_.angle) * _loc4_.shootSpeedX;
         var _loc2_:SkillEntity = addSKillEntity(_skillConfigVo2.assetLink[0],_loc4_,param1,true,this.userVo.campId);
         _loc2_.updateDirection(1);
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
         var _loc1_:Number = 330;
         effeff31(_loc1_);
         _loc1_ += 1000;
         effeff32(_loc1_);
         _loc1_ += 1000;
         effeff33(_loc1_);
         _loc1_ += 1000;
         effeff34(_loc1_);
      }
      
      private function toeffect31(param1:Number) : void
      {
         var _loc2_:int = 0;
         _loc2_ = BattleModelManager.getIns().getRandom() * 4 + 1;
         if(_loc2_ == 1)
         {
            effeff31(param1);
         }
         else if(_loc2_ == 2)
         {
            effeff32(param1);
         }
         else if(_loc2_ == 3)
         {
            effeff33(param1);
         }
         else if(_loc2_ == 4)
         {
            effeff34(param1);
         }
      }
      
      private function effeff31(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
      }
      
      private function effeff32(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
      }
      
      private function effeff33(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
      }
      
      private function effeff34(param1:Number) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x - 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(this.screenRange.x + this.screenRange.width + 100,getRandY());
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),-100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
         _loc2_ = new Vector2D(getRandX(),this.screenRange.height + 100);
         GameFrame.juggler.delayCall(addEff3_1,param1,_loc2_);
      }
      
      private function addEff3_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc3_:Vector2D = param1.subtract(_loc5_);
         _loc4_.shootTime = Math.abs(_loc3_.length) / _loc4_.shootSpeedX * 1000 / 3;
         _loc3_.normalize();
         _loc4_.shootSpeedY = Math.sin(_loc3_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc3_.angle) * _loc4_.shootSpeedX;
         var _loc2_:SkillEntity = addSKillEntity(_skillConfigVo3.assetLink[0],_loc4_,_loc5_,true,this.userVo.campId);
         _loc2_.updateDirection(1);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(_hpSons.length >= 4)
         {
            _hpSons[0].goToDie();
            _mpSons.shift();
         }
         if(_mpSons.length >= 4)
         {
            _mpSons[0].goToDie();
            _mpSons.shift();
         }
         if(param1 is E3509)
         {
            _hpSons.push(param1 as MonsterEntity);
            UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_per = UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_per + -0.1;
            UserModelManager.getIns().getCurretPlayerInfo().p1.addbuff_hurt_add_hp_target(param1);
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_per = UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_per + -0.1;
               UserModelManager.getIns().getCurretPlayerInfo().p2.addbuff_hurt_add_hp_target(param1);
            }
         }
         else if(param1 is E3510)
         {
            _mpSons.push(param1 as MonsterEntity);
            UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_per = UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_per + -0.1;
            UserModelManager.getIns().getCurretPlayerInfo().p1.addbuff_useSkill_add_mp_target(param1);
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_per = UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_per + -0.1;
               UserModelManager.getIns().getCurretPlayerInfo().p2.addbuff_useSkill_add_mp_target(param1);
            }
         }
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = BattleModelManager.getIns().getRandom() * (this.screenRange.width - 200) + 100;
         param1.y += BattleModelManager.getIns().getRandom() * -250;
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function destory() : void
      {
         if(outbuff)
         {
            outbuff.destory();
         }
         while(_hpSons.length > 0)
         {
            _hpSons.shift().goToDie();
         }
         while(_mpSons.length > 0)
         {
            _mpSons.shift().goToDie();
         }
         UserModelManager.getIns().getCurretPlayerInfo().p1.buff_hurt_add_hp_per = 0;
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            UserModelManager.getIns().getCurretPlayerInfo().p2.buff_hurt_add_hp_per = 0;
            UserModelManager.getIns().getCurretPlayerInfo().p2.addbuff_hurt_add_hp_target(null,true);
         }
         UserModelManager.getIns().getCurretPlayerInfo().p1.addbuff_hurt_add_hp_target(null,true);
         UserModelManager.getIns().getCurretPlayerInfo().p1.buff_useSkill_add_mp_per = 0;
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            UserModelManager.getIns().getCurretPlayerInfo().p2.buff_useSkill_add_mp_per = 0;
            UserModelManager.getIns().getCurretPlayerInfo().p2.addbuff_useSkill_add_mp_target(null,true);
         }
         UserModelManager.getIns().getCurretPlayerInfo().p1.addbuff_useSkill_add_mp_target(null,true);
         super.destory();
      }
   }
}

