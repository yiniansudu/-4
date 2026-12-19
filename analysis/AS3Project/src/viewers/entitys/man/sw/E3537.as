package viewers.entitys.man.sw
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.SkillConfigVO;
   import modules.skywars.SWManEntity;
   
   public class E3537 extends SWManEntity
   {
      
      private var _rect:Rectangle = new Rectangle(550,75,350,445);
      
      private var _end:Boolean;
      
      private var _attind:int = 41;
      
      public function E3537()
      {
         super();
         this._maxAttak = 42;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
      }
      
      override public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc4_:SkillConfigVO = null;
         if(param1 == 41)
         {
            _loc4_ = skillConfigVo;
            _loc4_.arrow = 3;
            _loc4_.arrowDisAngle = 15;
            _loc4_.circleSize = 80;
         }
         super.RelaseSkill(param1,param2,param3);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function setPath(param1:Vector.<Vector2D>) : void
      {
         super.setPath(param1);
      }
   }
}

