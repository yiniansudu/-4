package viewers.container.teamhorse
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.utils.SimpleTextLog;
   import controllers.team2.TeamHorseModelManager;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.entitys.prefabs.Item;
   
   public class LookAtFengYin implements IAnimatable
   {
      
      private var _fragmentCount:int = 0;
      
      private var fragmentTotal:int = 1;
      
      private var _stagerec:Rectangle;
      
      private var _moveCamera:int;
      
      private var lookItem:Item;
      
      private var _oldrec:Rectangle;
      
      private var _moveCamera2:int;
      
      private var _stageyTime:int;
      
      public function LookAtFengYin()
      {
         super();
         this.moveTo();
         TeamHorseModelManager.getIns().Pause();
      }
      
      public function moveTo() : void
      {
         var _loc1_:String = "洪荒锁链石";
         lookItem = BattleMap.Ins.map.getEntityByName(_loc1_) as Item;
         this._stagerec = new Rectangle(0,0,940,590);
         this._stagerec.x = lookItem.properties.x + lookItem.properties.width / 2 - 940 / 2;
         this._stagerec.y = lookItem.properties.y + lookItem.properties.height / 2 - 590 / 2;
         this._stagerec.x = Math.max(this._stagerec.x,0);
         this._stagerec.y = Math.max(this._stagerec.y,0);
         this._oldrec = BattleModelManager.getIns().stagePort.clone();
         this._moveCamera = 1000;
         BattleMap(BattleMap.Ins).camera.JustMoveView(true);
         BattleMap.Ins.setNoUpdateWall(true);
         BattleMap(BattleMap.Ins).camera.removeW12();
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         if(this._moveCamera > 0)
         {
            BattleModelManager.getIns().stagePort.height = BattleModelManager.getIns().stagePort.height + (this._stagerec.height - BattleModelManager.getIns().stagePort.height) / 10;
            BattleModelManager.getIns().stagePort.width = BattleModelManager.getIns().stagePort.width + (this._stagerec.x + this._stagerec.width - BattleModelManager.getIns().stagePort.width) / 10;
            BattleModelManager.getIns().stagePort.x = BattleModelManager.getIns().stagePort.x + (this._stagerec.x - BattleModelManager.getIns().stagePort.x) / 10;
            BattleModelManager.getIns().stagePort.y = BattleModelManager.getIns().stagePort.y + (this._stagerec.y - BattleModelManager.getIns().stagePort.y) / 10;
            this._moveCamera -= param1;
            if(this._moveCamera <= 0)
            {
               _loc3_ = "open";
               _loc2_ = int(TeamHorseModelManager.getIns().getProgress()[0]);
               _loc2_++;
               SimpleTextLog.getIns().log("look TeamHorseModelManager.getIns().getProgress=" + TeamHorseModelManager.getIns().getProgress());
               if(_loc2_ > 0)
               {
                  _loc3_ += _loc2_;
               }
               lookItem.ToPlay(_loc3_);
               this._stageyTime = 1700;
            }
         }
         else if(_stageyTime > 0)
         {
            _stageyTime -= param1;
            if(_stageyTime <= 0)
            {
               this._moveCamera2 = 1000;
               _stagerec = this._oldrec;
            }
         }
         else if(_moveCamera2 > 0)
         {
            _moveCamera2 -= param1;
            BattleModelManager.getIns().stagePort.height = BattleModelManager.getIns().stagePort.height + (this._stagerec.height - BattleModelManager.getIns().stagePort.height) / 10;
            BattleModelManager.getIns().stagePort.width = BattleModelManager.getIns().stagePort.width + (this._stagerec.x + this._stagerec.width - BattleModelManager.getIns().stagePort.width) / 10;
            BattleModelManager.getIns().stagePort.x = BattleModelManager.getIns().stagePort.x + (this._stagerec.x - BattleModelManager.getIns().stagePort.x) / 10;
            BattleModelManager.getIns().stagePort.y = BattleModelManager.getIns().stagePort.y + (this._stagerec.y - BattleModelManager.getIns().stagePort.y) / 10;
            if(this._moveCamera2 <= 0)
            {
               BattleMap(BattleMap.Ins).camera.JustMoveView(false);
               ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":1});
            }
         }
      }
   }
}

