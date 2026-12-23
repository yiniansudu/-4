package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import flash.geom.Rectangle;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import viewers.container.BattleMap;
   import viewers.entitys.man.enemys.E3013;
   
   public class WStagePortTrigger extends WTrigger
   {
      
      private var _stagerec:Rectangle;
      
      private var _int:uint;
      
      private var __totalTime:int = 2000;
      
      private var __ydir:int;
      
      private var enters:Array = [];
      
      private var sameTo:Boolean;
      
      public function WStagePortTrigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         if(this.objvo.properties.time)
         {
            __totalTime = this.objvo.properties.time;
         }
         this.sameTo = this.objvo.properties.sameTo;
         for each(var _loc4_ in BattleModelManager.getIns().getCamp2())
         {
            if(_loc4_ is E3013)
            {
               _loc4_.goToDie();
               break;
            }
         }
         if(LookAt.Curr)
         {
            LookAt.Curr.destroy();
         }
         var _loc2_:Array = String(this.objvo.properties.stageRec).split(",");
         _stagerec = new Rectangle(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]);
         if(this.objvo.properties.hasOwnProperty("lockRec"))
         {
            if(BattleModelManager.getIns().lockStagePort)
            {
               _loc2_ = String(this.objvo.properties.lockRec).split(",");
               BattleModelManager.getIns().lockStagePort.x = int(_loc2_[0]);
               BattleModelManager.getIns().lockStagePort.y = int(_loc2_[1]);
               BattleModelManager.getIns().lockStagePort.width = int(_loc2_[2]);
               BattleModelManager.getIns().lockStagePort.height = int(_loc2_[3]);
            }
         }
         var _loc3_:Boolean = true;
         if(this.objvo.properties.hasOwnProperty("updateRightWall2"))
         {
            _loc3_ = Boolean(this.objvo.properties.updateRightWall2);
         }
         if(_loc3_)
         {
            if(BattleMap(BattleMap.Ins))
            {
               BattleMap(BattleMap.Ins).updateRightWall2(_stagerec.x + _stagerec.width);
            }
         }
         stopStageTimer();
         if(__totalTime == 0)
         {
            this.ddd();
         }
         else
         {
            _int = setInterval(ddd,33);
         }
         super.onEnter(param1);
      }
      
      override public function destroy() : void
      {
         stopStageTimer();
         super.destroy();
      }

      private function stopStageTimer() : void
      {
         if(_int)
         {
            clearInterval(_int);
            _int = 0;
         }
      }

      private function ddd() : void
      {
         if(deleted)
         {
            stopStageTimer();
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
               stopStageTimer();
               if(this.objvo.properties.resetTime)
               {
                  __totalTime = this.objvo.properties.time;
               }
            }
         }
      }
   }
}

