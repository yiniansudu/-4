package viewers.entitys.man.enemys
{
   import com.greensock.TweenMax;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   
   public class E3328 extends E3319
   {
      
      private var _canZ:Boolean;
      
      public function E3328()
      {
         super();
      }
      
      override protected function onDieAfterVel() : void
      {
         var _loc1_:Vec2 = _body.velocity;
         _loc1_.x = _loc1_.y = 0;
         updateBodyVelocity(_loc1_);
      }
      
      override protected function hide(param1:Number) : void
      {
         param1 = 0.1;
         _tweeHide = TweenMax.to(_display,0.01,{
            "alpha":1,
            "onComplete":destory,
            "delay":2.1
         });
      }
      
      override public function destory() : void
      {
         _canZ = true;
         checkZhaoHuan(dieSkillConfigVo);
         super.destory();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_canZ == false)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
   }
}

