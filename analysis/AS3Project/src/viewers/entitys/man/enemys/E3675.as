package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3675 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var angs:Array;
      
      private var _effect4_1:SkillEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect4_1s:Array = [];
      
      public function E3675()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:Array = null;
         var _loc2_:SkillEntity = null;
         var _loc4_:Number = NaN;
         var _loc3_:SkillEntity = null;
         var _loc7_:SkillConfigVO = null;
         var _loc5_:SkillEntity = null;
         super.advanceTime(param1);
         if(this.isDie || deleted)
         {
            return;
         }
         if(this.angs)
         {
            if(this.angs.length > 0)
            {
               _loc6_ = this.angs[0];
               _loc2_ = _loc6_[0];
               _loc4_ = Number(_loc6_[1]);
               if(_loc2_ && _loc2_.deleted)
               {
                  addskill32(_loc2_.position,_loc4_);
                  this.angs.shift();
               }
            }
         }
         if(_effect4_1 && _effect4_1.deleted)
         {
            while(this._effect4_1s.length >= 5)
            {
               _loc3_ = this._effect4_1s.shift();
               _loc3_.destory();
            }
            _loc7_ = _skillConfigVo4.clone();
            _loc7_.assetLink = ["effect4_2"];
            _loc7_.shootTime = 120000;
            _loc7_.shootSpeedX = 0;
            _loc7_.shootSpeedY = 0;
            _loc7_.shootThrough = 1;
            _loc7_.stiff = 100;
            _loc7_.targetMove.x = 50;
            _loc7_.targetMove.y = 50;
            _loc7_.x = _loc7_.y = 0;
            _loc5_ = addSKillEntity(_loc7_.assetLink[0],_loc7_,_effect4_1.position,true,this.userVo.campId);
            if(_loc5_)
            {
               this._effect4_1s.push(_loc5_);
            }
            _effect4_1 = null;
         }
      }
      
      override protected function skill1() : void
      {
         var _loc2_:int = 0;
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         var _loc1_:Array = [20,38,58];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(this.addskill1_2,_loc1_[_loc2_] * 33);
            GameFrame.juggler.delayCall(this.addskill1,(_loc1_[_loc2_] + 2) * 33);
            _loc2_++;
         }
      }
      
      private function addskill1_2() : void
      {
         if(isDie || deleted || currentActionState != 71)
         {
            return;
         }
         var _loc1_:Vector2D = this.devLocal_getTargetPos().subtract(this.position);
         if(_loc1_.x > 0)
         {
            this.updateDirection(1);
         }
         else if(_loc1_.x < 0)
         {
            this.updateDirection(-1);
         }
         var _loc2_:SkillConfigVO = _skillConfigVo1.clone();
         _loc2_.x = 75;
         _loc2_.y = -94;
         _loc2_.shootSpeedX = 0;
         _loc2_.shootTime = 300;
         _loc2_.arrow = 0;
         addSKillEntity("effect1_2",_loc2_,this.position.clone(),false,this.userVo.campId,1,2,2,this.layerIndex + 1);
      }
      
      private function addskill1() : void
      {
         if(isDie || deleted || currentActionState != 71)
         {
            return;
         }
         addSKillEntity(_skillConfigVo1.assetLink[0],_skillConfigVo1,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Vector2D = null;
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo2.clone();
         _loc1_.assetLink = ["effect2_3"];
         _loc1_.shootTime = 0;
         _loc1_.shootSpeedX = 0;
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.arrow = 0;
         addSKillEntity("effect2_3",_loc1_,this.position.clone(),false,this.userVo.campId);
         var _loc5_:int = BattleModelManager.getIns().stagePort.x;
         var _loc2_:Array = [[24,new Vector2D(417,50)],[25,new Vector2D(_loc5_ + 783,50)],[31,new Vector2D(_loc5_ + 51,50)],[32,new Vector2D(_loc5_ + 600,50)],[33,new Vector2D(_loc5_ + 1149,50)],[39,new Vector2D(_loc5_ + 234,50)],[40,new Vector2D(_loc5_ + 966,50)]];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_][1];
            GameFrame.juggler.delayCall(addskill2,_loc2_[_loc4_][0] * 33,_loc3_);
            _loc4_++;
         }
      }
      
      private function addskill2(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity(_skillConfigVo2.assetLink[0],_skillConfigVo2,param1,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         if(_loc2_)
         {
            _loc2_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc2_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(this.addskill3,561);
      }
      
      private function addskill3() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Vector2D = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:SkillConfigVO = _skillConfigVo3.clone();
         _loc3_.shootSpeedX = 0;
         _loc3_.shootSpeedY = 0;
         _loc3_.shootTime = 0;
         _loc3_.x = 0;
         _loc3_.y = 0;
         var _loc1_:Number = 0.22689280275926282;
         var _loc2_:Number = 0.7853981633974483;
         if(this.direction == -1)
         {
            _loc1_ = 0.9277777777777778 * 3.141592653589793;
            _loc2_ = -_loc2_;
         }
         this.angs = [];
         _loc5_ = 0;
         while(_loc5_ < 8)
         {
            _loc4_ = this.position.clone();
            _loc4_.y = _loc4_.y - 200;
            _loc4_.x += 150 * Math.cos(_loc1_);
            _loc4_.y += 150 * Math.sin(_loc1_);
            GameFrame.juggler.delayCall(addskill31,_loc5_ * 4 * 33,_loc3_,_loc4_,_loc1_);
            _loc1_ += _loc2_;
            _loc5_++;
         }
      }
      
      private function addskill31(param1:SkillConfigVO, param2:Vector2D, param3:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity("effect3_2",param1,param2,false,this.userVo.campId);
         this.angs.push([_loc4_,param3]);
      }
      
      private function addskill32(param1:Vector2D, param2:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:Vector2D = new Vector2D(1,0);
         _loc4_.angle = param2;
         if(_loc4_.x > 0)
         {
            param2 = 0;
         }
         else
         {
            param2 = 3.141592653589793;
         }
         var _loc5_:SkillConfigVO = _skillConfigVo3.clone();
         _loc5_.shootSpeedX = Math.cos(param2) * 280;
         _loc5_.shootSpeedY = Math.sin(param2) * 280;
         _loc5_.shootTime = 2000;
         _loc5_.x = 0;
         _loc5_.y = 0;
         var _loc3_:SkillEntity = addSKillEntity("effect3_1",_loc5_,param1,false,this.userVo.campId,1,2,2,-1,null,1);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
      }
      
      private function addskill41Back(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect4_3",param1,param2,true,this.userVo.campId,1,2,2,-1,null,1);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      private function devLocal_getTargetPos() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
            if(this.body)
            {
               _loc3_.y -= 10;
            }
         }
         return _loc3_;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:Vector2D = null;
         var _loc16_:Vector2D = null;
         var _loc18_:Vector2D = null;
         var _loc15_:Number = NaN;
         _loc17_ = null;
         if(isDie || deleted)
         {
            return null;
         }
         if(param1 == "effect4_1")
         {
            param2 = param2.clone();
            _loc17_ = this.devLocal_getTargetPos();
            _loc16_ = this.devLocal_getTargetPos().subtract(new Vector2D(param3.x,param3.y));
            if(_loc16_.x > 0)
            {
               this.updateDirection(1);
            }
            else if(_loc16_.x < 0)
            {
               this.updateDirection(-1);
            }
            _loc18_ = _loc17_.subtract(new Vector2D(param3.x + param2.x * this.direction,param3.y + param2.y));
            _loc15_ = param2.shootSpeedX;
            param2.shootSpeedX = Math.cos(_loc18_.angle) * _loc15_;
            param2.shootSpeedY = Math.sin(_loc18_.angle) * _loc15_;
            param11 = 1;
            param10 = SkillArrowGround;
            param2.x *= direction;
         }
         else if(param1 == "effect5_1")
         {
            param2 = param2.clone();
            _loc17_ = this.devLocal_getTargetPos();
            param3 = _loc17_.clone();
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(_loc14_ && param1 == "effect4_1")
         {
            this._effect4_1 = _loc14_;
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100 | 0x0400;
         }
         if(BattleMap.Ins)
         {
            BattleMap.Ins.swapManLayerChild();
         }
         return _loc14_;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         super.toAttack(param1);
         if(isDie || deleted)
         {
            return;
         }
         if(_actionState == 44)
         {
            _loc6_ = 0;
            while(_loc6_ < this._effect4_1s.length)
            {
               _loc5_ = _skillConfigVo4.clone();
               _loc5_.x = 0;
               _loc5_.y = 0;
               _loc5_.shootTime = 600;
               _loc5_.shootSpeedX = 0;
               _loc5_.shootSpeedY = 0;
               _loc5_.shootThrough = 1;
               _loc4_ = this.position.clone();
               _loc4_.x = _loc4_.x + this.direction * 42;
               _loc4_.y += -151;
               _loc4_ = _loc4_.subtract(_effect4_1s[_loc6_].position);
               _loc2_ = _loc4_.angle;
               _loc3_ = 300;
               _loc5_.shootSpeedX = _loc3_ * Math.cos(_loc2_);
               _loc5_.shootSpeedY = _loc3_ * Math.sin(_loc2_);
               _loc5_.shootTime = Math.abs(_loc4_.length) / (_loc3_ / 1000) / 3;
               this.addskill41Back(_loc5_,_effect4_1s[_loc6_].position);
               this._effect4_1s[_loc6_].destory();
               _loc6_++;
            }
            this._effect4_1s.length = 0;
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
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            toAttack(41);
         }
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(isReadyCanAI == false)
         {
            if(_AI && _AI.isPause)
            {
               _AI.start();
            }
            isReadyCanAI = true;
         }
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
         isReadyCanAI = true;
      }
      
      override protected function idle() : void
      {
         super.idle();
         isReadyCanAI = true;
      }
   }
}

