package viewers.container.uis
{
   import com.game.engine.tile.model.ObjectVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import org.moon.TipsManager;
   
   public class YanwupaiTip extends Sprite
   {
      
      public function YanwupaiTip(param1:ObjectVO)
      {
         super();
         this.x = param1.x;
         this.y = param1.y;
         this.graphics.beginFill(16711680,0);
         this.graphics.drawRect(0,0,param1.width,param1.height);
         this.graphics.endFill();
         this.addEventListener("mouseOver",this.onMouseOver);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(187);
         _loc2_ = TipsManager.white(_loc2_);
         TipsManager.getIns().showSimple(_loc2_,param1.currentTarget as DisplayObject);
      }
   }
}

