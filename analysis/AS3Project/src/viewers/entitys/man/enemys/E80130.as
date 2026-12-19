package viewers.entitys.man.enemys
{
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E80130 extends MonsterEntity
   {
      
      private var _eff21:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff31:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E80130()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff21 = _eff31 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 28)
            {
               addeff21();
            }
         }
         else if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 25)
            {
               addeff31();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeff31() : void
      {
         var _loc5_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         if(_eff31)
         {
            return;
         }
         _eff31 = true;
         var _loc1_:Array = [100,200,400,600,800,1000];
         MathUtil.randArr(_loc1_);
         var _loc3_:Array = _loc1_.slice(0,4);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _skillConfigVo3.clone();
            _loc4_ = new Vector2D(_loc3_[_loc5_],this.position.y);
            addSKillEntity("effect3_1",_loc2_,_loc4_,true,this.userVo.campId);
            _loc5_++;
         }
      }
      
      private function addeff21() : void
      {
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(_eff21)
         {
            return;
         }
         _eff21 = true;
         var _loc3_:Array = [-34,-20,1,10];
         var _loc6_:Vector2D = this.position.clone();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _skillConfigVo2.clone();
            _loc1_ = _loc3_[_loc5_] / 180 * 3.141592653589793;
            _loc2_ = _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.cos(_loc1_) * _loc2_;
            _loc4_.shootSpeedY = Math.sin(_loc1_) * _loc2_;
            addSKillEntity("effect2_1",_loc4_,_loc6_,true,this.userVo.campId);
            _loc5_++;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
   }
}

