package viewers.entitys.prefabs
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   
   public class WWindEntity extends WTrigger
   {
      
      private var buffid:int;
      
      private var time:int;
      
      private var _ins:Array = [];
      
      private var buffids:Array;
      
      private var _delayTrigger:DelayedCall;
      
      private var entity:Entity;
      
      private var _velo:Vec2;
      
      private var _velocity:Vector2D;
      
      public function WWindEntity(param1:ObjectVO)
      {
         var _loc5_:Array = null;
         super(param1);
         var _loc2_:Number = Number(param1.properties.speedX);
         var _loc3_:Number = Number(param1.properties.speedY);
         var _loc4_:Number = Number(param1.properties.moveTime);
         _velo = new Vec2(_loc2_,_loc3_);
         if(!this._velocity)
         {
            if(this.objvo.properties.hasOwnProperty("velocity"))
            {
               _loc5_ = this.objvo.properties.velocity.split(",");
               this._velocity = new Vector2D(_loc5_[0],_loc5_[1]);
            }
            else
            {
               this._velocity = new Vector2D();
            }
         }
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(true,512,1 | 2 | 0x80);
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         var _loc2_:ManEntity = param1.entity as ManEntity;
         stayTrigger(param1);
      }
      
      private function stayTrigger(param1:*) : void
      {
         var _loc3_:ManEntity = param1.entity as ManEntity;
         var _loc2_:int = this._enters.indexOf(param1);
         if(_loc2_ > -1)
         {
            _loc3_.additionalWinVelocity.setxy(this._velocity.x,this._velocity.y);
         }
      }
      
      override protected function onExitByMan(param1:ManEntity) : void
      {
         super.onExitByMan(param1);
         param1.additionalWinVelocity.setxy(0,0);
      }
      
      public function changeVel(param1:Number, param2:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ManEntity = null;
         this._velocity.setXY(param1,param2);
         _loc4_ = 0;
         while(_loc4_ < _enters.length)
         {
            try
            {
               _loc3_ = _enters[_loc4_].entity as ManEntity;
               _loc3_.additionalWinVelocity.setxy(0,0);
               _loc3_.additionalWinVelocity.setxy(this._velocity.x,this._velocity.y);
            }
            catch(error:Error)
            {
            }
            _loc4_++;
         }
      }
      
      public function changeAnimation(param1:String) : void
      {
         if(_armature)
         {
            _armature.animation.gotoAndPlay(param1);
         }
      }
   }
}

