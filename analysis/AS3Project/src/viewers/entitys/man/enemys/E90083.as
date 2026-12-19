package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3575_3;
   
   public class E90083 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _canSummon:Boolean;
      
      public function E90083()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff1,1386);
         GameFrame.juggler.delayCall(addeff1,2112);
      }
      
      private function addeff1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(_skillConfigVo1.assetLink[0],_skillConfigVo1,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff3,1782);
      }
      
      private function addeff3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(_skillConfigVo3.assetLink[0],_skillConfigVo3,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(!_canSummon)
         {
            return;
         }
         super.checkZhaoHuan(param1);
         if(this.dieSkillConfigVo && param1.id == this.dieSkillConfigVo.id)
         {
            _loc2_ = param1.clone();
            _loc2_.summonMonster = 90085;
            _loc2_.x = -150;
            super.checkZhaoHuan(_loc2_);
            _loc2_ = param1.clone();
            _loc2_.summonMonster = 90086;
            _loc2_.x = 150;
            super.checkZhaoHuan(_loc2_);
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:Vector2D = null;
         var _loc15_:Vector2D = null;
         var _loc17_:Vector2D = null;
         var _loc19_:PlayerEntity = null;
         var _loc18_:PlayerEntity = null;
         if(param1 == "effect1_1")
         {
            param2 = param2.clone();
            _loc19_ = this.getHatredEntity();
            if(_loc19_)
            {
               _loc16_ = _loc19_.position.clone();
               _loc16_.y = _loc16_.y - 40;
               _loc15_ = this.position.clone();
               _loc15_.x = _loc15_.x + param2.x * this.direction;
               _loc15_.y += param2.y;
               _loc17_ = _loc16_.subtract(_loc15_);
               param2.shootSpeedY = Math.sin(_loc17_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.cos(_loc17_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.abs(param2.shootSpeedX);
            }
         }
         if(param1 == "effect3_1")
         {
            _loc15_ = this.position.clone();
            _loc15_.x = _loc15_.x + param2.x * this.direction;
            _loc15_.y += param2.y;
            _loc18_ = this.userVo.getHatredEntity();
            _loc16_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc18_)
            {
               _loc16_ = _loc18_.position.clone();
            }
            _loc17_ = _loc15_.subtract(_loc16_);
            param2.shootSpeedX = Math.abs(_loc17_.x) / (param2.shootTime / 1000) / 3;
            param10 = Skill3575_3;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override public function toDie() : void
      {
         super.toDie();
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function hide(param1:Number) : void
      {
         param1 = 1;
         super.hide(param1);
         _canSummon = true;
         checkZhaoHuan(dieSkillConfigVo);
      }
   }
}

