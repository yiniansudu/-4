package viewers.entitys.prefabs
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import viewers.container.BattleMap;
   
   public class LookAt2 implements IAnimatable
   {
      
      public static var Curr:LookAt2;
      
      private var _stagerec:Rectangle;
      
      private var _moveCamera:int;
      
      private var _oldrec:Rectangle;
      
      private var _moveCamera2:int;
      
      private var _stageyTime:int;
      
      private var times:Array;
      
      private var _delayMoveCamera:int;
      
      private var deleted:Boolean;
      
      public var realWidth:int;
      
      public function LookAt2(param1:Rectangle, param2:Array, param3:int = 0)
      {
         super();
         this.times = param2;
         this._delayMoveCamera = param3;
         this._stagerec = param1;
         this.moveTo();
      }
      
      public function moveTo() : void
      {
         this._oldrec = BattleModelManager.getIns().stagePort.clone();
         this._moveCamera = this.times[0] || 1000;
         BattleMap.Ins.setNoUpdateWall(true);
         BattleMap(BattleMap.Ins).camera.JustMoveView(true);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(deleted)
         {
            return;
         }
         if(this._delayMoveCamera > 0)
         {
            this._delayMoveCamera -= param1;
            return;
         }
         if(this._moveCamera > 0)
         {
            BattleModelManager.getIns().stagePort.height = BattleModelManager.getIns().stagePort.height + (this._stagerec.height - BattleModelManager.getIns().stagePort.height) / 10;
            BattleModelManager.getIns().stagePort.width = BattleModelManager.getIns().stagePort.width + (this._stagerec.x + this._stagerec.width - BattleModelManager.getIns().stagePort.width) / 10;
            BattleModelManager.getIns().stagePort.x = BattleModelManager.getIns().stagePort.x + (this._stagerec.x - BattleModelManager.getIns().stagePort.x) / 10;
            BattleModelManager.getIns().stagePort.y = BattleModelManager.getIns().stagePort.y + (this._stagerec.y - BattleModelManager.getIns().stagePort.y) / 10;
            this._moveCamera -= param1;
            if(this._moveCamera <= 0)
            {
               this._stageyTime = this.times[1] || 1700;
            }
         }
         else if(_stageyTime > 0)
         {
            _stageyTime -= param1;
            if(_stageyTime <= 0)
            {
               this._moveCamera2 = this.times[2] || 1000;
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
               if(realWidth > 0)
               {
                  this._stagerec.width = realWidth;
               }
               BattleModelManager.getIns().stagePort.height = this._stagerec.height;
               BattleModelManager.getIns().stagePort.width = this._stagerec.width;
               BattleModelManager.getIns().stagePort.x = this._stagerec.x;
               BattleModelManager.getIns().stagePort.y = this._stagerec.y;
               BattleMap(BattleMap.Ins).camera.JustMoveView(false);
               BattleMap.Ins.setNoUpdateWall(false);
               this.destroy();
            }
         }
      }
      
      public function destroy() : void
      {
         if(deleted)
         {
            return;
         }
         this.deleted = true;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         BattleModelManager.getIns().stagePort.height = this._stagerec.height;
         BattleModelManager.getIns().stagePort.width = this._stagerec.width;
         BattleModelManager.getIns().stagePort.x = this._stagerec.x;
         BattleModelManager.getIns().stagePort.y = this._stagerec.y;
         BattleMap(BattleMap.Ins).camera.JustMoveView(false);
         BattleMap.Ins.setNoUpdateWall(false);
      }
   }
}

