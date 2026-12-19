package viewers.entitys.horses
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class YangZhiEntity extends HorseEntity
   {
      
      private var _eff31:Boolean;
      
      private var _eff32:Boolean;
      
      private var _eff33:Boolean;
      
      public function YangZhiEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 14)
            {
               addeff3(1);
               _eff31 = true;
            }
            if(_nowAnimation && _nowAnimation.currentFrame >= 28)
            {
               addeff3(2);
               _eff32 = true;
            }
            if(_nowAnimation && _nowAnimation.currentFrame >= 42)
            {
               addeff3(3);
               _eff33 = true;
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeff3(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Vector2D = null;
         var _loc2_:SkillConfigVO = null;
         if(this["_eff3" + param1])
         {
            return;
         }
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc4_ = this.position.clone();
            _loc2_ = skillConfigVo.clone();
            _loc2_.shootSpeedY += _loc3_;
            _loc3_ += 80;
            addSKillEntity("effect3_1",_loc2_,_loc4_,true,this.userVo.campId);
            _loc5_++;
         }
      }
      
      override protected function skill3() : void
      {
         _eff31 = false;
         _eff32 = false;
         _eff33 = false;
         super.skill3();
      }
   }
}

