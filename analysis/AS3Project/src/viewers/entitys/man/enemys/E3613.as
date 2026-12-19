package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.E3301_Attack;
   import viewers.entitys.man.enemys.skills.E3613_Effect4;
   
   public class E3613 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3613()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         var _loc1_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc6_:int = 0;
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
            _skillConfigVo1.assetLink = ["effect1_1"];
            _skillConfigVo1.arrow = 1;
            _skillConfigVo1.shootFrame = -1;
            _skillConfigVo1.x = 60;
            _skillConfigVo1.y = -42;
         }
         var _loc4_:PlayerEntity = this.getHatredEntity();
         var _loc5_:SkillConfigVO = _skillConfigVo1.clone();
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
            _loc1_.y -= 60;
            _loc2_ = this.position.clone();
            _loc2_.x += _loc5_.x * this.direction;
            _loc2_.y += _loc5_.y;
            _loc3_ = _loc1_.subtract(_loc2_);
            _loc5_.shootSpeedY = Math.sin(_loc3_.angle) * _loc5_.shootSpeedX;
            _loc5_.shootSpeedX = Math.cos(_loc3_.angle) * _loc5_.shootSpeedX;
            _loc5_.shootSpeedX = Math.abs(_loc5_.shootSpeedX);
         }
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            GameFrame.juggler.delayCall(addeff1,(38 + _loc6_ * 30) * 33,_loc5_);
            _loc6_++;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(currentActionState == 72)
         {
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = skillConfigVo;
               _skillConfigVo2 = skillConfigVo;
               _skillConfigVo2.assetLink = ["effect2_1"];
               _skillConfigVo2.arrow = 1;
               _skillConfigVo2.x = 69;
               _skillConfigVo2.y = -28;
               _skillConfigVo2.shootFrame = 17;
            }
         }
         super.onBeginSkil();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
      }
      
      private function addeff1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(_skillConfigVo1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId);
      }
      
      private function addeff4() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillConfigVO = this._skillConfigVo4.clone();
         var _loc3_:Vector2D = new Vector2D(this.screenRange.x + this.screenRange.width / 2,600);
         var _loc1_:SkillEntity = addSKillEntity(_loc2_.assetLink[0],_loc2_,_loc3_,true,this.userVo.campId);
         _loc1_.updateDirection(1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:* = null;
         var _loc15_:* = null;
         var _loc17_:* = null;
         if(param1 == "effect2_1")
         {
            param10 = E3301_Attack;
         }
         else if(param1 == "effect4_1")
         {
            param10 = E3613_Effect4;
            param3.x = this.screenRange.x + this.screenRange.width / 2;
            param3.y = 600;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

