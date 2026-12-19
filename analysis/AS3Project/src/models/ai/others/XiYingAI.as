package models.ai.others
{
   import com.game.utils.Vector2D;
   import models.ai.acs.AIBasic;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class XiYingAI extends AIBasic
   {
      
      private var pos:Vector2D;
      
      private var buff:BuffVO;
      
      private var speed:Number;
      
      public function XiYingAI(param1:ManEntity, param2:Vector2D, param3:BuffVO, param4:Number)
      {
         this.speed = param4;
         this.buff = param3;
         this.pos = param2;
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         var _loc3_:Vector2D = target.position;
         var _loc2_:Vector2D = pos.subtract(_loc3_);
         PlayerEntity(target).updateXIYing(_loc2_,buff);
         if(_loc2_.length <= 10)
         {
            BuffModelManager.getIns().del(this.buff);
            destroy();
         }
      }
   }
}

