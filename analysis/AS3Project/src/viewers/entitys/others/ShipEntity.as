package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   
   public class ShipEntity extends BattleItemEntity
   {
      
      private var _manIn:Boolean;
      
      public function ShipEntity()
      {
         super();
         BattleMap.Ins.addEventListener("nfGoToNextScreen",onGoNextScreen);
      }
      
      override public function destory() : void
      {
         super.destory();
         if(BattleMap.Ins)
         {
            BattleMap.Ins.removeEventListener("nfGoToNextScreen",onGoNextScreen);
         }
      }
      
      override protected function updateUserVoXY() : void
      {
      }
      
      protected function onGoNextScreen(param1:Event) : void
      {
      }
      
      public function stmove() : void
      {
         _manIn = true;
      }
      
      override public function toWalk() : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         if(this._body)
         {
            _loc4_ = String(properties.properties.moveScreen).split(",");
            if(this._body.position.x + this._body.bounds.width / 2 >= BattleModelManager.getIns().stagePort.width)
            {
               endMove();
               _body.position.x = BattleModelManager.getIns().stagePort.width - this._body.bounds.width / 2;
            }
            else
            {
               _loc2_ = BattleModelManager.getIns().nowScreen;
               _loc3_ = _loc4_.indexOf(String(_loc2_));
               if(_manIn && _loc3_ >= 0)
               {
                  setVelocity(10,0);
               }
               else
               {
                  setVelocity(0,0);
               }
            }
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.add(this);
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         super.updateBodyVelocity(param1);
      }
      
      override public function endMove() : void
      {
         setVelocity(0,0);
      }
      
      public function manOut() : void
      {
         _manIn = false;
         setVelocity(0,0);
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
      }
   }
}

