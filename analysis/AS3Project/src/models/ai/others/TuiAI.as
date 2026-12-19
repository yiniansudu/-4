package models.ai.others
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.ai.acs.AIBasic;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class TuiAI extends AIBasic
   {
      
      private var pos:Vector2D = new Vector2D();
      
      private var buff:BuffVO;
      
      private var attState:uint;
      
      private var atte:PlayerEntity;
      
      public function TuiAI(param1:ManEntity, param2:PlayerEntity, param3:BuffVO)
      {
         this.atte = param2;
         this.buff = param3;
         this.attState = param2.currentActionState;
         PlayerEntity(param1).setYun(true);
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         var _loc3_:Vector2D = target.position;
         if(buff.config.offset)
         {
            pos.x = atte.direction * buff.config.offset.x;
            pos.y = buff.config.offset.y;
         }
         pos = pos.add(this.atte.position);
         var _loc2_:Vector2D = pos.subtract(_loc3_);
         PlayerEntity(target).updatetui(new Vector2D(buff.config.attributeV1 * atte.direction + _loc2_.x,0));
         if(atte.currentActionState != this.attState)
         {
            BuffModelManager.getIns().del(this.buff);
            destroy();
         }
      }
      
      override public function destroy() : void
      {
         PlayerEntity(this.target).setYun(false);
         GameFrame.juggler.remove(this);
      }
   }
}

