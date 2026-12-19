package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3630 extends MonsterEntity
   {
      
      private var mBody:Body;
      
      public function E3630()
      {
         super();
         this.body;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,30000);
         mBody = Physics.Ins.createCircle2(new Rectangle(0,0,100,100),new Vec2(0,20));
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.gameObject = this;
         mBody.userData.data = _loc2_;
         _loc2_.data = "ban";
         mBody.type = BodyType.KINEMATIC;
         mBody.shapes.at(0).sensorEnabled = true;
         mBody.shapes.at(0).filter.sensorGroup = 1;
         mBody.shapes.at(0).filter.sensorMask = -1;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(mBody && this.body)
         {
            mBody.position = this.body.position;
         }
      }
      
      public function OnSensorEnter(param1:Object) : void
      {
      }
      
      public function OnSensorEnter2(param1:Object, param2:Object) : void
      {
         var _loc3_:E3628 = null;
         if(param1 && param1.entity && param2 && param2.data == "ban")
         {
            _loc3_ = param1.entity as E3628;
            if(_loc3_)
            {
               _loc3_.EatBan();
               this.goToDie();
            }
         }
      }
      
      override public function toDie() : void
      {
         super.toDie();
         if(mBody)
         {
            if(mBody && mBody.space)
            {
               mBody.space.bodies.remove(mBody);
            }
            mBody = null;
         }
      }
      
      public function OnSensorExit(param1:Object) : void
      {
      }
   }
}

