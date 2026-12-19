package models.ai.acs
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import viewers.entitys.man.ManEntity;
   
   public class WalkInRectangleAI extends AIBasic
   {
      
      private var _dir:int = 0;
      
      private var _to:Number = -1;
      
      private var _rect:Rectangle;
      
      private var dir:Vector2D;
      
      public function WalkInRectangleAI(param1:ManEntity, param2:int, param3:Number, param4:Rectangle)
      {
         this._dir = param2;
         this._totalTime = param3;
         this._rect = param4;
         super(param1);
      }
      
      override protected function init() : void
      {
         dir = new Vector2D(1,0);
         dir.angle = Math.random() * 3.141592653589793 * 2;
         if(target.userVo.isPk)
         {
            target.toRun();
         }
         else
         {
            target.toWalk();
         }
         target.setVelocity(target.userVo.walkSpeed * dir.x,target.userVo.walkSpeed * dir.y,target.userVo.isPk);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         _nowTime += param1;
         if(_nowTime >= _totalTime || !this.target.body)
         {
            destroy();
            return;
         }
         if(this.target.position.x <= this._rect.x)
         {
            this.target.bodyPosition.setxy(this._rect.x + 6,this.target.bodyPosition.y);
            dir.x = 0;
         }
         if(this.target.position.x >= this._rect.x + this._rect.width)
         {
            this.target.bodyPosition.setxy(this._rect.x + this._rect.width - 6,this.target.bodyPosition.y);
            dir.x = 0;
         }
         if(this.target.position.y <= this._rect.y)
         {
            this.target.bodyPosition.setxy(this.target.bodyPosition.x,this._rect.y + 6);
            dir.y = 0;
         }
         if(this.target.position.y >= this._rect.y + this._rect.height)
         {
            this.target.bodyPosition.setxy(this.target.bodyPosition.x,this._rect.y + this._rect.height - 6);
            dir.y = 0;
         }
         target.setVelocity(target.userVo.walkSpeed * dir.x,target.userVo.walkSpeed * dir.y,target.userVo.isPk);
         super.advanceTime(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

