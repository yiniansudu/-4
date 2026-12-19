package viewers.component
{
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.GameData;
   
   public class Drag
   {
      
      private var _mc:Sprite;
      
      private var _mouseDown:Boolean;
      
      private var sx:Number;
      
      private var sy:Number;
      
      private var oy:Number;
      
      private var ox:Number;
      
      public function Drag(param1:Sprite)
      {
         super();
         this._mc = param1;
         param1.addEventListener("mouseDown",this.onMouseDown);
         GameData.stage.addEventListener("releaseOutside",this.onRelaseOutSide);
      }
      
      protected function onRelaseOutSide(param1:MouseEvent) : void
      {
         this.onMouseUp(null);
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         _mouseDown = true;
         ox = _mc.x;
         oy = _mc.y;
         sx = param1.stageX;
         sy = param1.stageY;
         GameData.stage.addEventListener("mouseMove",this.onMouseMove);
         GameData.stage.addEventListener("mouseUp",this.onMouseUp);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         var _loc3_:Number = Number(NaN);
         var _loc2_:Number = Number(NaN);
         if(_mouseDown)
         {
            _loc3_ = ox + param1.stageX - sx;
            _loc2_ = oy + param1.stageY - sy;
            if(_loc3_ > 0)
            {
               _loc3_ = 0;
            }
            else if(_loc3_ < -(this._mc.width - 940))
            {
               _loc3_ = -(this._mc.width - 940);
            }
            if(_loc2_ > 0)
            {
               _loc2_ = 0;
            }
            else if(_loc2_ < -(this._mc.height - 590))
            {
               _loc2_ = -(this._mc.height - 590);
            }
            _mc.x = _loc3_;
            _mc.y = _loc2_;
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         _mouseDown = false;
         GameData.stage.removeEventListener("mouseUp",this.onMouseUp);
         GameData.stage.removeEventListener("mouseMove",this.onMouseMove);
         EventManager.emit("onDragEnd",new Point(_mc.x,_mc.y));
      }
      
      public function destroy() : void
      {
         _mc.removeEventListener("mouseDown",this.onMouseDown);
         GameData.stage.removeEventListener("mouseMove",this.onMouseMove);
         GameData.stage.removeEventListener("mouseUp",this.onMouseUp);
         GameData.stage.removeEventListener("releaseOutside",this.onRelaseOutSide);
      }
      
      public function setX(param1:Number) : void
      {
         _mc.x = param1;
      }
      
      public function setY(param1:Number) : void
      {
         _mc.y = param1;
      }
   }
}

