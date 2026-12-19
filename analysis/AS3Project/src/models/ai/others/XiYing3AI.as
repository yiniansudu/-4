package models.ai.others
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.ai.acs.AIBasic;
   import models.vo.BuffVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class XiYing3AI extends AIBasic
   {
      
      private var pos:Vector2D;
      
      public var buff:BuffVO;
      
      public function XiYing3AI(param1:ManEntity, param2:Vector2D, param3:BuffVO)
      {
         this.buff = param3;
         this.pos = param2;
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         var _loc3_:Vector2D = target.position;
         var _loc2_:Vector2D = pos.subtract(_loc3_);
         PlayerEntity(target).updateXIYing3(_loc2_,buff);
      }
      
      override public function destroy() : void
      {
         GameFrame.juggler.remove(this);
      }
   }
}

