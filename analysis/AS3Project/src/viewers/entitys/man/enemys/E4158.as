package viewers.entitys.man.enemys
{
   import com.game.engine.tile.model.ObjectVO;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.constants.GroupType;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.MassMode;
   import nape.shape.Shape;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4158 extends MonsterEntity
   {
      
      private var wall1:Body;
      
      private var shapeScale:Number = 2;
      
      public function E4158()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         this.properties = new ObjectVO();
         this.properties.properties = new Dictionary();
         wall1 = BattleMap.Ins.map.createItem(new Rectangle(this.position.x,this.position.y + 40,100,1),GroupType.WALL2,BodyType.KINEMATIC);
         wall1.align();
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.group = GroupType.WALL2;
         wall1.userData.data = _loc2_;
         _loc2_.entity = this;
         wall1.mass = 0.1;
         wall1.massMode = MassMode.FIXED;
         wall1.shapes.at(0).filter.collisionMask = -1;
         wall1.shapes.at(0).scale(1,shapeScale);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Shape = null;
         if(deleted || isDie)
         {
            return;
         }
         if(wall1)
         {
            _loc2_ = wall1.shapes.at(0);
            if(_loc2_.bounds.height < 230)
            {
               shapeScale += 20;
               _loc2_.scale(1,shapeScale / _loc2_.bounds.height);
            }
            wall1.position.setxy(this.bodyPosition.x,this.bodyPosition.y + 100 - _loc2_.bounds.height / 2);
         }
         super.advanceTime(param1);
      }
      
      override public function destory() : void
      {
         if(wall1 && wall1.space)
         {
            wall1.space.bodies.remove(wall1);
            wall1 = null;
         }
         super.destory();
      }
      
      override public function toDie() : void
      {
         super.toDie();
         if(wall1 && wall1.space)
         {
            wall1.space.bodies.remove(wall1);
            wall1 = null;
         }
      }
      
      override public function getCollideWall2(param1:BodyUserData) : Boolean
      {
         if(param1.entity == this)
         {
            return false;
         }
         if(param1.entity is E4158)
         {
            return false;
         }
         if(param1.group == "role" || param1.group == "monster")
         {
            return true;
         }
         return super.getCollideWall2(param1);
      }
   }
}

