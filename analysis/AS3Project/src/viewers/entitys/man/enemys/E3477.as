package viewers.entitys.man.enemys
{
   import flash.geom.Rectangle;
   import models.constants.GroupType;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3477 extends MonsterEntity
   {
      
      private var _bms:Array = [];
      
      private var _arrs:Array;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var wall1:Body;
      
      private var _par:Entity;
      
      public function E3477()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         wall1 = BattleMap.Ins.map.createItem(new Rectangle(0,500,70,300),GroupType.EDGE_ROLE,BodyType.DYNAMIC);
         wall1.gravMass = 0;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(wall1 && this._body)
         {
            wall1.velocity.setxy(0,0);
            wall1.position.x = this._body.position.x;
            wall1.position.y = this._body.position.y - 90;
         }
         if(_par)
         {
            if(_par.isDie || _par.deleted)
            {
               if(_AI)
               {
                  _AI.destroy();
               }
               _AI = null;
               setToDie();
               goToDie();
               _par = null;
            }
         }
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         _par = param1;
      }
      
      override public function setToDie() : void
      {
         if(wall1)
         {
            if(wall1.space)
            {
               wall1.space.bodies.remove(wall1);
            }
         }
         wall1 = null;
         super.setToDie();
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.y = 0;
         param1.x = 0;
         super.onHurtVelocity(param1);
      }
   }
}

