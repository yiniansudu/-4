package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3481 extends MonsterEntity
   {
      
      private var _son3482:Entity;
      
      private var _onTree:Boolean;
      
      private var _sons3483:Vector.<Entity> = new Vector.<Entity>();
      
      private var _effect4_3:SkillEntity;
      
      public function E3481()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.advanceTime(param1);
         if(_onTree)
         {
            this._buff_ba_ti = true;
            isReadyCanAI = false;
         }
         if(_effect4_3 && _effect4_3.deleted)
         {
            _loc2_ = getSkillConfigVo(74).clone();
            _loc2_.shootSpeedX = _loc2_.shootSpeedY = 0;
            _loc2_.shootTime = 100;
            addSKillEntity("effect4_3",_loc2_,new Vector2D(_effect4_3.position.x,_effect4_3.position.y + 60),true,this.userVo.campId);
            _effect4_3 = null;
         }
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(_onTree)
         {
            this._buff_ba_ti = true;
            isReadyCanAI = false;
         }
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
         if(_onTree)
         {
            this._buff_ba_ti = true;
            isReadyCanAI = false;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         GameFrame.juggler.delayCall(super.checkZhaoHuan,726,getSkillConfigVo(73));
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         GameFrame.juggler.delayCall(addeffect41,2000);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         _onTree = true;
         isReadyCanAI = false;
         GameFrame.juggler.delayCall(super.checkZhaoHuan,33,getSkillConfigVo(75));
         GameFrame.juggler.delayCall(toAttack1,2000);
      }
      
      private function toAttack1() : void
      {
         if(isDie || deleted || !_son3482)
         {
            return;
         }
         if(_son3482 && _son3482.isDie)
         {
            _onTree = false;
            isReadyCanAI = true;
            this._buff_ba_ti = false;
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,8008801);
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,8008901);
            return;
         }
         toAttack(41);
         updateManDir();
         var _loc1_:Number = 2000;
         if(manConfigVo.id == 90040)
         {
            _loc1_ = 1200;
         }
         GameFrame.juggler.delayCall(toAttack1,_loc1_);
      }
      
      protected function updateManDir() : void
      {
         var _loc1_:int = 1;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc2_)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
            }
         }
         if(_loc2_)
         {
            if(_loc2_.position.x < this.position.x)
            {
               _loc1_ = -1;
            }
            ManEntity(this).updateDirection(_loc1_);
         }
      }
      
      override protected function onAttacking() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         if(currentActionState == 75)
         {
         }
         super.onAttacking();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:Vector2D = null;
         var _loc18_:PlayerEntity = null;
         var _loc15_:Number = NaN;
         var _loc16_:Vector2D = null;
         if(param1 == "attack1_1")
         {
            _loc17_ = this.position.clone();
            _loc18_ = this.userVo.getHatredEntity();
            if(!_loc18_)
            {
               _loc18_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               if(!_loc18_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  _loc18_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
               }
            }
            if(_loc18_)
            {
               _loc17_.x = _loc18_.position.x;
               _loc17_.y = _loc18_.position.y;
            }
            param2 = param2.clone();
            param2.arrow = 1;
            _loc15_ = param2.shootSpeedX;
            _loc16_ = _loc17_.subtract(this.position);
            param2.shootSpeedY = _loc15_ * Math.sin(_loc16_.angle);
            param2.shootSpeedX = Math.abs(_loc15_ * Math.cos(_loc16_.angle));
            if(param2.shootTime <= 0)
            {
               param2.shootTime = 1000;
            }
            param10 = SkillArrowGround;
         }
         else if(param1 == "effect2_1")
         {
            param2 = param2.subs[0];
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "attack1_1")
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 2048;
         }
         return _loc14_;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
         if(param2.id == getSkillConfigVo(73).id)
         {
            param1.x = this.screenRange.x + 100 + BattleModelManager.getIns().getRandom() * (this.screenRange.width - 200);
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E3482)
         {
            _son3482 = param1;
         }
         if(param1 is E3483)
         {
            _sons3483.push(param1);
            if(_sons3483.length > 2)
            {
               PlayerEntity(_sons3483.shift()).goToDie();
            }
         }
      }
      
      private function addeffect41() : void
      {
         var _loc2_:SkillConfigVO = getSkillConfigVo(74).clone();
         _loc2_.shootSpeedY = -_loc2_.shootSpeedY;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.y = 0;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc3_.x = _loc1_.position.x;
         }
         if(manConfigVo.id == 90040)
         {
            _effect4_3 = addSKillEntity("effect4_3",_loc2_,_loc3_,true,this.userVo.campId);
         }
         else
         {
            addSKillEntity("effect4_3",_loc2_,_loc3_,true,this.userVo.campId);
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
   }
}

