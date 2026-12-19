package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3499 extends MonsterEntity
   {
      
      private var _eff3:Boolean;
      
      private var _sonsPos:Vector.<Vector2D>;
      
      private var _hurt5Hp:int;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _hurt3Hp:int = 0;
      
      private var _eff31:SkillEntity;
      
      private var _eff51:SkillEntity;
      
      public function E3499()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _buff_ba_ti = false;
         _sonsPos = null;
         super.toAttack(param1);
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 73)
         {
            _buff_ba_ti = true;
            if(nowAnimation && nowAnimation.currentFrame >= 18)
            {
               eff3();
            }
         }
         else if(currentActionState == 75)
         {
            _buff_ba_ti = true;
         }
         if(currentActionState != 75)
         {
            if(_eff51)
            {
               if(_eff51.deleted == false)
               {
                  _eff51.destory();
               }
               _eff51 = null;
               this.display.visible = true;
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         if(_eff31)
         {
            return;
         }
         if(_eff51)
         {
            if(!_eff51.deleted)
            {
               return;
            }
            _eff51 = null;
            this.display.visible = true;
         }
         if(currentActionState == 73)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p1.entitieId) as PlayerEntity;
            if(_loc2_ && _loc2_.canNotMJSBuff)
            {
               _eff31 = addSKillEntity("effect3_1",_skillConfigVo3,this.position,true,0);
               return;
            }
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p2.entitieId) as PlayerEntity;
               if(_loc1_ && _loc1_.canNotMJSBuff)
               {
                  _eff31 = addSKillEntity("effect3_1",_skillConfigVo3,this.position,true,0);
                  return;
               }
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function hurt() : void
      {
         if(currentActionState == 75)
         {
            return;
         }
         if(currentActionState == 73)
         {
            return;
         }
         super.hurt();
      }
      
      override protected function skill2() : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         super.skill2();
         var _loc1_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc3_)
         {
            _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            if(!_loc3_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
            }
         }
         if(_loc3_)
         {
            _loc1_.x = _loc3_.position.x;
            _loc1_.y = _loc3_.position.y - 40;
         }
         _loc4_ = skillConfigVo.clone();
         _loc4_.y = -42;
         _loc2_ = _loc1_.subtract(new Vector2D(this.position.x + this.direction * _loc4_.x,this.position.y + _loc4_.y));
         _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         GameFrame.juggler.delayCall(addEff2_1,396,_loc4_);
         _loc4_ = skillConfigVo.clone();
         _loc4_.y = -114;
         _loc2_ = _loc1_.subtract(new Vector2D(this.position.x + this.direction * _loc4_.x,this.position.y + _loc4_.y));
         _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         GameFrame.juggler.delayCall(addEff2_1,396,_loc4_);
      }
      
      private function addEff2_1(param1:SkillConfigVO) : void
      {
         var _loc2_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId);
         _loc2_.updateDirection(1);
      }
      
      override protected function skill3() : void
      {
         _hurt3Hp = 0;
         _eff31 = null;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         _eff3 = false;
         super.skill3();
         GameFrame.juggler.delayCall(eff3Over,6000);
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(currentActionState == 1)
         {
            this._buff_ba_ti = false;
         }
      }
      
      protected function eff3() : void
      {
         var _loc1_:Vector2D = null;
         if(_eff3 || isDie || deleted)
         {
            return;
         }
         _eff3 = true;
         var _loc2_:PlayerEntity = this.getPlayer();
         var _loc3_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            _loc1_ = _loc3_.subtract(this.position);
            if(_loc1_.x > 0)
            {
               _loc3_.x -= 100;
            }
            else
            {
               _loc3_.x += 100;
            }
         }
         if(_loc3_.x < this.screenRange.x + 100)
         {
            _loc3_.x = this.screenRange.x + 100;
         }
         if(_loc3_.x > this.screenRange.x + this.screenRange.width - 100)
         {
            _loc3_.x = this.screenRange.x + this.screenRange.width - 100;
         }
         this.bodyPosition.setxy(_loc3_.x,_loc3_.y - 70);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      private function calSonPos() : void
      {
         var _loc10_:Vector2D = null;
         var _loc9_:int = 0;
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc4_:Rectangle = new Rectangle(75,100,1050,400);
         _loc10_ = new Vector2D(BattleModelManager.getIns().getRandom() * _loc4_.width + _loc4_.x,_loc4_.y + BattleModelManager.getIns().getRandom() * _loc4_.height);
         var _loc5_:int = 150;
         var _loc3_:int = _loc4_.width / _loc5_;
         var _loc7_:int = _loc4_.height / _loc5_;
         var _loc2_:Array = MathUtil.randNum(1,_loc3_);
         var _loc1_:Array = MathUtil.randNum(1,_loc7_);
         _sonsPos = new Vector.<Vector2D>();
         _loc9_ = 0;
         while(_loc9_ < 3)
         {
            _loc8_ = _loc2_[_loc9_] * _loc5_ + _loc4_.x;
            _loc6_ = _loc4_.y + BattleModelManager.getIns().getRandom() * _loc4_.height;
            _loc10_ = new Vector2D(_loc8_ + this.screenRange.x,_loc6_);
            _sonsPos.push(_loc10_);
            _loc9_++;
         }
      }
      
      override protected function skill5() : void
      {
         _hurt5Hp = 0;
         super.skill5();
         this._buff_ba_ti = true;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(currentActionState == 74)
         {
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         var _loc4_:Vector2D = null;
         if(currentActionState == 74)
         {
            if(!_sonsPos)
            {
               calSonPos();
            }
            _loc4_ = _sonsPos.shift();
            param1.x = _loc4_.x;
            param1.y = _loc4_.y;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(currentActionState == 73)
         {
            _hurt3Hp += param1;
            if(_hurt3Hp >= 15000)
            {
               eff3Over();
            }
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         if(currentActionState == 75)
         {
            _hurt5Hp += param1;
            this.userVo.updateHP(param1,true);
            return 0;
         }
         return super.onCalDamage(param1,param2,param3);
      }
      
      private function eff3Over() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PlayerEntity = null;
         BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,5005501);
         var _loc2_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_] as PlayerEntity;
            if(_loc1_)
            {
               BuffModelManager.getIns().delByconfigId(_loc1_.userVo.entitieId,35000101);
               BuffModelManager.getIns().delByconfigId(_loc1_.userVo.entitieId,5005501);
            }
            _loc3_++;
         }
         if(_eff31)
         {
            _eff31.destory();
            _eff31 = null;
         }
         toIdle();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect5_1")
         {
            _eff51 = _loc14_;
            this.display.visible = false;
         }
         return _loc14_;
      }
   }
}

