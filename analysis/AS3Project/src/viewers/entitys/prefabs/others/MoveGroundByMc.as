package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import modules.skywars.RigidBody;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class MoveGroundByMc extends WTrigger
   {
      
      private var layerName:String;
      
      private var bg:MovieClip;
      
      private var f:int = 1;
      
      private var qiao1:RigidBody;
      
      private var offset:Point = new Point();
      
      private var lastPos:Point = new Point();
      
      private var moveGrounds:Array;
      
      private var qiaos:Array = [];
      
      public function MoveGroundByMc(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:MovieClip = null;
         var _loc8_:int = 0;
         var _loc7_:RigidBody = null;
         var _loc3_:Point = null;
         var _loc6_:int = 0;
         var _loc5_:RigidBody = null;
         super.advanceTime(param1);
         if(!this.bg)
         {
            _loc2_ = getBgByName(this.layerName);
            _loc4_ = _loc2_.getChildAt(0) as MovieClip;
            if(_loc4_)
            {
               this.bg = _loc4_;
               _loc8_ = 0;
               while(_loc8_ < moveGrounds.length)
               {
                  _loc7_ = Prefab.getObjByName(moveGrounds[_loc8_]);
                  if(_loc7_)
                  {
                     this.qiaos.push(_loc7_);
                  }
                  _loc8_++;
               }
            }
         }
         else
         {
            this.bg.gotoAndStop(f);
            if(this.lastPos.length != 0)
            {
               _loc3_ = new Point(this.bg.getChildByName("qiao").x,this.bg.getChildByName("qiao").y);
               offset.x = _loc3_.x - lastPos.x;
               offset.y = _loc3_.y - lastPos.y;
               _loc6_ = 0;
               while(_loc6_ < this.qiaos.length)
               {
                  _loc5_ = this.qiaos[_loc6_];
                  _loc5_.body.velocity.y = offset.y * 30 * GameFrame.getRealBodyVelocityRatio();
                  _loc6_++;
               }
            }
            this.lastPos.setTo(this.bg.getChildByName("qiao").x,this.bg.getChildByName("qiao").y);
            f = f + 1;
            if(f > this.bg.totalFrames)
            {
               f = 1;
            }
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this.layerName = this.objvo.properties.layerName;
         this.moveGrounds = this.objvo.properties.moveGrounds.split(",");
      }
   }
}

