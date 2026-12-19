package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class BattleExitGateway extends Trigger
   {
      
      private var _battleId:int;
      
      private var _man:RoleEntity;
      
      private var _in:Boolean;
      
      public function BattleExitGateway()
      {
         super();
      }
      
      public function set battleId(param1:int) : void
      {
         _battleId = param1;
      }
      
      override public function draw() : void
      {
         var _loc1_:Array = null;
         super.draw();
         _battleId = this.properties.properties.bId;
         if(this.properties.properties.hasOwnProperty("bIds"))
         {
            _loc1_ = String(this.properties.properties.bIds).split(",");
            _battleId = _loc1_[int(BattleModelManager.getIns().getRandom() * _loc1_.length)];
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(GameFrame.juggler)
         {
            GameFrame.juggler.delayCall(createbody,1000);
         }
      }
      
      private function createbody() : void
      {
         var _loc4_:ObjectVO = null;
         var _loc3_:Point = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Rectangle = null;
         if(this.isDie || this.deleted)
         {
            return;
         }
         if(this.properties.properties.hasOwnProperty("needRoleLevel"))
         {
            if(UserModelManager.getIns().playerUserVo1.level < int(this.properties.properties.needRoleLevel))
            {
               if(GameFrame.juggler)
               {
                  GameFrame.juggler.delayCall(createbody,5000);
               }
               return;
            }
         }
         if(this.properties.properties.hasOwnProperty("autoOpen") && this.properties.properties.autoOpen == 1)
         {
            _loc4_ = this.properties;
            _loc3_ = new Point();
            _loc3_.x = _loc4_.x;
            _loc3_.y = _loc4_.y;
            _loc2_ = _loc4_.width;
            _loc5_ = _loc4_.height;
            _loc1_ = new Rectangle(_loc3_.x + _loc2_ / 2,_loc3_.y + _loc5_ / 2,_loc2_,_loc5_);
            try
            {
               this.setPhysicsBody(BattleMap.Ins.map.createExitBattleGateway(_loc1_));
            }
            catch(error:Error)
            {
               if(GameFrame.juggler)
               {
                  GameFrame.juggler.delayCall(createbody,1000);
               }
            }
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc2_:Array = null;
         super.setPhysicsBody(param1);
         _display.visible = true;
         _battleId = this.properties.properties.bId;
         if(this.properties.properties.hasOwnProperty("bIds"))
         {
            _loc2_ = String(this.properties.properties.bIds).split(",");
            _battleId = _loc2_[int(BattleModelManager.getIns().getRandom() * _loc2_.length)];
         }
         if(this.properties.properties.hasOwnProperty("addChildManId"))
         {
            GameFrame.juggler.delayCall(this.setDisplayLayer,100);
         }
      }
      
      private function setDisplayLayer() : void
      {
         var _loc2_:int = int(this.properties.properties.addChildManId);
         var _loc1_:Entity = BattleModelManager.getIns().getPlayerByEntityChar(_loc2_);
         if(_loc1_)
         {
            _loc1_.display.addChild(this.display);
            this.display.x = this.properties.properties.displayOffsetX || 0;
            this.display.y = this.properties.properties.displayOffsetY || 0;
         }
      }
      
      override public function updateDisplay() : void
      {
         if(this.properties.properties.hasOwnProperty("addChildManId"))
         {
            return;
         }
         super.updateDisplay();
      }
      
      public function get battleId() : int
      {
         return _battleId;
      }
      
      public function manIn(param1:RoleEntity) : void
      {
         if(this.properties.properties.hasOwnProperty("autoEnter"))
         {
            if(this.properties.properties.autoEnter == "1")
            {
               if(BattleModelManager.getIns().levelInfo)
               {
                  if(BattleModelManager.getIns().levelInfo.isSeaWar())
                  {
                     BattleModelManager.getIns().addSearWarClearMap(BattleModelManager.getIns().levelInfo.id);
                  }
               }
               ApplicationFacade.getInstance().sendNotification("enterGateway",{
                  "battleId":this.battleId,
                  "down":this.properties.properties.down,
                  "objvo":this.properties
               });
            }
         }
         else if(this.properties.properties.hasOwnProperty("delayEnter"))
         {
            _man = param1;
            if(GameFrame.juggler)
            {
               GameFrame.juggler.delayCall(delayEnter,int(this.properties.properties.delayEnter));
            }
         }
      }
      
      private function delayEnter() : void
      {
         if(!_man)
         {
            return;
         }
         if(_in)
         {
            return;
         }
         _in = true;
         if(BattleModelManager.getIns().levelInfo)
         {
            if(BattleModelManager.getIns().levelInfo.isSeaWar())
            {
               BattleModelManager.getIns().addSearWarClearMap(BattleModelManager.getIns().levelInfo.id);
            }
         }
         ApplicationFacade.getInstance().sendNotification("enterGateway",{
            "battleId":this.battleId,
            "down":this.properties.properties.down,
            "objvo":this.properties
         });
      }
      
      public function manOut(param1:RoleEntity) : void
      {
         _man = null;
      }
   }
}

