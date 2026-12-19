package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.proxys.SummerSurfingProxy;
   import models.vo.SummerSurfingVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.PanTaoRoleEntity;
   import viewers.entitys.man.SummerRoleEntity;
   import viewers.entitys.prefabs.WTrigger;
   
   public class PanTaoGameTrigger extends WTrigger
   {
      
      private var tempCd:int = 1000;
      
      private var maxScale:int = 1;
      
      private var gameObj:Object;
      
      private var _stop:Boolean;
      
      private var _curTime:Number = 0;
      
      private var currStopObj:Object = {};
      
      private var speedScale:Number = 1;
      
      private var proxy:SummerSurfingProxy;
      
      private var cfg:SummerSurfingVO;
      
      private var level:LevelConfigVO;
      
      private var _win:Boolean;
      
      private var ID:int = 1;
      
      private var _roleCfg:Object;
      
      private var test:Object;
      
      private var taozhi:int = 0;
      
      public var bags:Object = {};
      
      private var _progress1:MovieClip;
      
      private var _currDelaySend:Array = [];
      
      private var _currDelaySendTime:Number;
      
      public var useItemCount:int;
      
      public function PanTaoGameTrigger(param1:ObjectVO)
      {
         super(param1);
         proxy = ApplicationFacade.getInstance().retrieveProxy("SummerSurfingProxy") as SummerSurfingProxy;
         proxy.parseAllGroup_Item();
         level = BattleModelManager.getIns().levelInfo;
         cfg = proxy.getConfigByStageId(level.id);
         if(this.objvo.properties.hasOwnProperty("test"))
         {
            test = JSON.parse(this.objvo.properties.test);
         }
      }
      
      public function Start() : void
      {
      }
      
      public function get isWin() : Boolean
      {
         return _win;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_currDelaySendTime > 0)
         {
            _currDelaySendTime -= param1;
            if(_currDelaySendTime <= 0)
            {
               EventManager.emit("onGiveItemByPantao",this._currDelaySend);
               this._currDelaySend.length = 0;
            }
         }
      }
      
      public function ToCatch(param1:PanTaoRoleEntity, param2:*, param3:Boolean = false) : void
      {
         var _loc8_:Object = null;
         var _loc4_:Object = null;
         var _loc6_:Object = null;
         var _loc5_:Object = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:Array = null;
         if(param2 is PanTaoTreeItemEntity)
         {
            _loc8_ = JSON.parse(param2.objvo.properties.giveItems);
            try
            {
               _loc4_ = JSON.parse(param2.objvo.properties.consume_giveItems);
            }
            catch(error:Error)
            {
            }
            if(param2.objvo.properties.consumeItems)
            {
               _loc6_ = JSON.parse(param2.objvo.properties.consumeItems);
            }
            else if(param2.objvo.properties.wconsumeItems)
            {
               _loc6_ = JSON.parse(param2.objvo.properties.wconsumeItems);
            }
            _loc5_ = param3 ? _loc4_ : _loc8_;
            this._currDelaySendTime = param2.objvo.properties.delayShowGive || 500;
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length)
            {
               if(!this.bags.hasOwnProperty(_loc5_[_loc10_][0]))
               {
                  this.bags[_loc5_[_loc10_][0]] = 0;
               }
               var _loc13_:* = _loc5_[_loc10_][0];
               var _loc14_:* = this.bags[_loc13_] + _loc5_[_loc10_][1];
               this.bags[_loc13_] = _loc14_;
               if(this.bags[3] > 5)
               {
                  this.bags[3] = 5;
               }
               this._currDelaySend.push([_loc5_[_loc10_],this.bags,param1.display.localToGlobal(new Point())]);
               _loc10_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               if(!this.bags.hasOwnProperty(_loc6_[_loc7_][0]))
               {
                  this.bags[_loc6_[_loc7_][0]] = 0;
               }
               _loc14_ = _loc6_[_loc7_][0];
               _loc13_ = this.bags[_loc14_] - _loc6_[_loc7_][1];
               this.bags[_loc14_] = _loc13_;
               if(_loc6_[_loc7_][0] == 3)
               {
                  EventManager.emit("onConsumeGulu");
               }
               _loc7_++;
            }
         }
         else if(param2 is PanTaoNpcEntity)
         {
            _loc9_ = String(param2.objvo.properties.buffids).split(",");
            BuffModelManager.getIns().createBuff(_loc9_,null,1,param1.userVo);
         }
      }
      
      public function ToExit(param1:SummerRoleEntity, param2:SummerItemEntity) : void
      {
         if(param2.effectType == 4)
         {
            this.stop(false);
         }
      }
      
      private function stop(param1:Boolean) : void
      {
         _stop = param1;
         this.gameObj.currSpeedX = 0;
      }
      
      private function calPrize() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = cfg.perPrize.split(";");
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_].split(",");
            _loc2_[0] = int(_loc2_[0]);
            _loc2_[1] = int(_loc2_[1]);
            _loc4_++;
         }
         level.fu2 = _loc1_;
      }
      
      public function setProgressUI(param1:MovieClip) : void
      {
         _progress1 = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         _progress1 = null;
      }
   }
}

