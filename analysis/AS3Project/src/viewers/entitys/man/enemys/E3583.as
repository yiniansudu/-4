package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3583 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3583()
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
         while(_loc6_ < 5)
         {
            GameFrame.juggler.delayCall(addeff1,(17 + _loc6_ * 3) * 33,_loc5_);
            _loc6_++;
         }
      }
      
      override protected function skill2() : void
      {
         super.skill1();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
            _skillConfigVo2 = skillConfigVo;
            _skillConfigVo2.assetLink = ["effect1_1"];
            _skillConfigVo2.arrow = 1;
         }
         GameFrame.juggler.delayCall(addeff22,495);
      }
      
      private function addeff22() : void
      {
         var _loc4_:Vector2D = null;
         var _loc5_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc8_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc7_:PlayerEntity = this.getHatredEntity();
         var _loc3_:Number = 0.7853981633974483;
         if(_loc7_)
         {
            _loc4_ = _loc7_.position.clone();
            _loc4_.y = _loc4_.y - 60;
            _loc5_ = this.position.clone();
            _loc5_.x = _loc5_.x + _skillConfigVo2.x * this.direction;
            _loc5_.y += _skillConfigVo2.y;
            _loc6_ = _loc4_.subtract(_loc5_);
            _loc3_ = _loc6_.angle;
         }
         var _loc9_:Number = 0.10471975511965977;
         _loc3_ -= 2 * _loc9_;
         var _loc2_:Number = Math.cos(_loc3_);
         var _loc1_:Number = Math.sin(_loc3_);
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            addeff2(_loc2_ * _skillConfigVo2.shootSpeedX,_loc1_ * _skillConfigVo2.shootSpeedX);
            _loc3_ += _loc9_;
            _loc2_ = Math.cos(_loc3_);
            _loc1_ = Math.sin(_loc3_);
            _loc8_++;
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
      
      private function addeff2(param1:Number, param2:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         _loc4_.shootSpeedX = param1;
         _loc4_.shootSpeedY = param2;
         var _loc5_:Vector2D = this.position.clone();
         var _loc3_:SkillEntity = addSKillEntity(_loc4_.assetLink[0],_loc4_,_loc5_,true,this.userVo.campId);
         _loc3_.updateDirection(1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:* = null;
         var _loc15_:* = null;
         var _loc17_:* = null;
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

