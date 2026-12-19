package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.constants.GroupType;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3482 extends MonsterEntity
   {
      
      private var _standBody:Body;
      
      public function E3482()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_standBody)
         {
            _standBody.position.y = this.position.y - 200;
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(addbody,800);
      }
      
      private function addbody() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Rectangle = new Rectangle();
         _loc2_.x = this.position.x;
         _loc2_.y = this.position.y - 200;
         _loc2_.width = 250;
         _loc2_.height = 30;
         _standBody = BattleMap.Ins.map.createItem(_loc2_,GroupType.EDGE,BodyType.KINEMATIC);
         var _loc1_:BodyUserData = new BodyUserData();
         _loc1_.entity = this;
         _loc1_.group = GroupType.EDGE;
         _standBody.userData.data = _loc1_;
         this.properties = new ObjectVO();
         this.properties.properties = new Dictionary();
         this.properties.properties.isStand = true;
         this.setLayerIndex(9);
         BattleMap.Ins.swapManLayerChild();
      }
      
      private function getup() : void
      {
         _actionState = ActionState.GET_UP;
         updateAnimation();
         _nowAnimation.loop = false;
      }
      
      override protected function idle() : void
      {
         super.idle();
         this.isUnbeatable = false;
      }
      
      override protected function buildIdle() : void
      {
         super.buildIdle();
         getup();
         this.isUnbeatable = true;
      }
      
      override public function destory() : void
      {
         if(_standBody)
         {
            if(_standBody.space)
            {
               _standBody.space.bodies.remove(_standBody);
            }
            _standBody = null;
         }
         super.destory();
      }
   }
}

