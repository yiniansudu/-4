package viewers.entitys.others
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.geom.Rectangle;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.managers.BattleModelManager;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.enemys.E3013;
   import viewers.entitys.prefabs.LookAt;
   
   public class StagePortTrigger extends Trigger
   {
      
      private var _stagerec:Rectangle;
      
      private var _int:int;
      
      private var __totalTime:int = 2000;
      
      private var __ydir:int;
      
      private var enters:Array = [];
      
      private var sameTo:Boolean;
      
      public function StagePortTrigger()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc5_:String = null;
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:Boolean = false;
         super.trigger(param1);
         if(this.properties.properties.time)
         {
            __totalTime = this.properties.properties.time;
         }
         this.sameTo = this.properties.properties.sameTo;
         if(param1 is RoleEntity)
         {
            _loc5_ = param1.userVo.type;
            _loc4_ = String(this.properties.properties.whoChange).split("|");
            if(_loc4_.indexOf(_loc5_) > -1)
            {
               for each(var _loc6_ in BattleModelManager.getIns().getCamp2())
               {
                  if(_loc6_ is E3013)
                  {
                     _loc6_.goToDie();
                     break;
                  }
               }
               if(LookAt.Curr)
               {
                  LookAt.Curr.destroy();
               }
               _loc2_ = String(this.properties.properties.stageRec).split(",");
               _stagerec = new Rectangle(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]);
               if(this.properties.properties.hasOwnProperty("lockRec"))
               {
                  if(BattleModelManager.getIns().lockStagePort)
                  {
                     _loc2_ = String(this.properties.properties.lockRec).split(",");
                     BattleModelManager.getIns().lockStagePort.x = int(_loc2_[0]);
                     BattleModelManager.getIns().lockStagePort.y = int(_loc2_[1]);
                     BattleModelManager.getIns().lockStagePort.width = int(_loc2_[2]);
                     BattleModelManager.getIns().lockStagePort.height = int(_loc2_[3]);
                  }
               }
               _loc3_ = true;
               if(this.properties.properties.hasOwnProperty("updateRightWall2"))
               {
                  _loc3_ = Boolean(this.properties.properties.updateRightWall2);
               }
               if(_loc3_)
               {
                  if(BattleMap(BattleMap.Ins))
                  {
                     BattleMap(BattleMap.Ins).updateRightWall2(_stagerec.x + _stagerec.width);
                  }
               }
               if(__totalTime == 0)
               {
                  this.ddd();
               }
               else
               {
                  _int = setInterval(ddd,33);
               }
            }
         }
      }
      
      private function ddd() : void
      {
         if(deleted || isDie)
         {
            clearInterval(_int);
            return;
         }
         if(BattleModelManager.getIns().stagePort)
         {
            BattleModelManager.getIns().stagePort.height = BattleModelManager.getIns().stagePort.height + (this._stagerec.height - BattleModelManager.getIns().stagePort.height) / 10;
            BattleModelManager.getIns().stagePort.width = BattleModelManager.getIns().stagePort.width + (this._stagerec.x + this._stagerec.width - BattleModelManager.getIns().stagePort.width) / 10;
            BattleModelManager.getIns().stagePort.x = BattleModelManager.getIns().stagePort.x + (this._stagerec.x - BattleModelManager.getIns().stagePort.x) / 10;
            BattleModelManager.getIns().stagePort.y = BattleModelManager.getIns().stagePort.y + (this._stagerec.y - BattleModelManager.getIns().stagePort.y) / 10;
            SimpleTextLog.getIns().log2("BattleModelManager.getIns().stagePort",BattleModelManager.getIns().stagePort);
            __totalTime -= 33;
            if(__totalTime <= 0)
            {
               if(this.sameTo)
               {
                  BattleModelManager.getIns().stagePort.height = this._stagerec.y + this._stagerec.height;
                  BattleModelManager.getIns().stagePort.width = this._stagerec.x + this._stagerec.width;
                  BattleModelManager.getIns().stagePort.x = this._stagerec.x;
                  BattleModelManager.getIns().stagePort.y = this._stagerec.y;
               }
               clearInterval(_int);
               if(this.properties.properties.resetTime)
               {
                  __totalTime = this.properties.properties.time;
               }
            }
         }
      }
   }
}

