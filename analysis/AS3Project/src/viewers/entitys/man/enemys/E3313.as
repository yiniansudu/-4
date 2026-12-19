package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.E3301_Attack;
   
   public class E3313 extends MonsterEntity
   {
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _sonEffs:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _eff4:Boolean;
      
      public function E3313()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc2_:Vector2D = null;
         if(currentActionState == 74)
         {
            if(nowAnimation && nowAnimation.currentFrame > 20)
            {
               addEff4();
            }
         }
         _loc4_ = _sonEffs.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _sonEffs[_loc4_];
            if(_loc3_ && _loc3_.deleted)
            {
               _sonEffs.splice(_loc4_,1);
               _loc2_ = _loc3_.position;
               if(_loc2_.x > this.screenRange.x + this.screenRange.width - 100)
               {
                  _loc2_.x = this.screenRange.x + this.screenRange.width - 100;
               }
               else if(_loc2_.x < this.screenRange.x + 50)
               {
                  _loc2_.x = this.screenRange.x + 50;
               }
               createSonMonster(_loc3_.skillConfigVo,_loc3_.position);
            }
            _loc4_--;
         }
         super.advanceTime(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         _eff4 = false;
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:PlayerEntity = null;
         var _loc14_:Vector2D = null;
         if(param1 == "effect2_1")
         {
            param2 = param2.clone();
            _loc15_ = this.userVo.getHatredEntity();
            if(_loc15_)
            {
               _loc14_ = _loc15_.position.subtract(this.position);
               _loc14_.normalize();
               param2.shootSpeedY = Math.sin(_loc14_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.cos(_loc14_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.abs(param2.shootSpeedX);
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,currentActionState == 72 ? E3301_Attack : null,param11);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function addEff4() : void
      {
         var _loc8_:int = 0;
         var _loc4_:Number = NaN;
         var _loc6_:SkillConfigVO = null;
         var _loc2_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Vector2D = null;
         if(_eff4)
         {
            return;
         }
         _eff4 = true;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo.clone();
         }
         _sonEffs.length = 0;
         var _loc1_:int = 1;
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc1_ = (1 - _loc3_.userVo.hp / _loc3_.userVo.hpMax) * 5;
            if(_loc1_ < 1)
            {
               _loc1_ = 1;
            }
         }
         _loc8_ = 0;
         while(_loc8_ < _loc1_)
         {
            _loc4_ = (-60 + Math.random() * 30) * 3.141592653589793 / 180;
            _loc6_ = _skillConfigVo4.clone();
            _loc2_ = _loc6_.shootSpeedX;
            _loc6_.shootSpeedX = Math.cos(_loc4_) * _loc2_;
            _loc6_.shootSpeedX = Math.abs(_loc6_.shootSpeedX);
            _loc6_.shootSpeedY = Math.sin(_loc4_) * _loc2_;
            _loc5_ = 100 * _loc8_;
            _loc7_ = this.position.clone();
            _loc7_.x = _loc7_.x + this.direction * 77;
            _loc7_.y -= 93;
            GameFrame.juggler.delayCall(addEff41,_loc5_,_loc6_,_loc7_);
            _loc8_++;
         }
      }
      
      private function addEff41(param1:SkillConfigVO, param2:Vector2D) : void
      {
         var _loc3_:SkillEntity = addSKillEntity("effect4_1",param1,param2,true,0);
         _sonEffs.push(_loc3_);
      }
   }
}

