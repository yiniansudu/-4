package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Point;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3885 extends MonsterEntity
   {
      
      private var offset:Point = new Point();
      
      private var lastPos:Point = new Point();
      
      private var devLocal_path:Array = [0.1,-1.05,-3.55,-4.7,-7.15,-8.3,-10.75,-11.95,-14.35,-15.55,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,20.45,-1.75,49.35,15,78.3,31.3,107.4,47.3,136.75,62.6,166.7,76.3,197.55,87.65,229,96.45,260.6,103.5,293.5,107.2,305.45,106.05,344.65,99.9,381.95,84.65,415.35,61.25,443.55,32.05,467.1,-0.9,489.4,-35.1,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4];
      
      private var currPath:Array = [0.1,-1.05,-3.55,-4.7,-7.15,-8.3,-10.75,-11.95,-14.35,-15.55,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,-17.9,-19.1,20.45,-1.75,49.35,15,78.3,31.3,107.4,47.3,136.75,62.6,166.7,76.3,197.55,87.65,229,96.45,260.6,103.5,293.5,107.2,305.45,106.05,344.65,99.9,381.95,84.65,415.35,61.25,443.55,32.05,467.1,-0.9,489.4,-35.1,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4,506.4,-69.4];
      
      public function E3885()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         this.lastPos.setTo(0,0);
         currPath = devLocal_path.concat();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Vec2 = null;
         var _loc4_:Vec2 = null;
         super.advanceTime(param1);
         if(currentActionState == 72 && this.currPath.length > 1)
         {
            if(this.body)
            {
               if(this.lastPos.length != 0)
               {
                  _loc2_ = new Point(this.currPath.shift(),this.currPath.shift());
                  offset.x = _loc2_.x - lastPos.x;
                  offset.y = _loc2_.y - lastPos.y;
                  _loc3_ = new Vec2();
                  _loc3_.x = offset.x * 30 * GameFrame.getRealBodyVelocityRatio() * this.direction;
                  _loc3_.y = offset.y * 30 * GameFrame.getRealBodyVelocityRatio();
                  _loc4_ = PlayerEntity(this).maxVelocity;
                  _loc4_.x = Math.abs(_loc3_.x);
                  _loc4_.y = Math.abs(_loc3_.y);
                  this.updateBodyVelocityNow(_loc3_);
                  lastPos.setTo(_loc2_.x,_loc2_.y);
               }
               else
               {
                  this.lastPos.setTo(1,0);
               }
            }
         }
      }
   }
}

