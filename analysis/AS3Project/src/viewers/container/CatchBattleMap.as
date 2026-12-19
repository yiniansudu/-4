package viewers.container
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.HorseConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class CatchBattleMap extends BattleMap
   {
      
      private var _inHorseNum:int = 0;
      
      private var mcs:Array;
      
      private var pm:int;
      
      private var _objectC:ObjectLayerContainer;
      
      protected var _boss:MonsterEntity;
      
      protected var _runTip2:MovieClip;
      
      private var _timer:Timer;
      
      private var _triggerID:int = 100;
      
      protected var _catchTip1:MovieClip;
      
      protected var _catchTip2:MovieClip;
      
      protected var _hasCatch1:Boolean;
      
      protected var _hasCatch2:Boolean;
      
      protected var itemvo:*;
      
      private var _clearHurt:Boolean;
      
      protected var _bossposition:Vector2D;
      
      protected var _bossArr:Array = [];
      
      public function CatchBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.configVo.canCatch == 1)
         {
            _boss = _loc7_;
            _bossArr.unshift(_loc7_);
         }
         return _loc7_;
      }
      
      private function gameOver() : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         _map.getExitBattleGateway();
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         oldOnKeyDown(param1);
      }
      
      protected function oldOnKeyDown(param1:KeyboardEvent) : void
      {
         super.onKeyDown(param1);
      }
      
      override protected function OnCheckKey_E(param1:KeyboardEvent) : void
      {
      }
      
      protected function removeCatchTIp() : void
      {
         if(tipsprite)
         {
            tipsprite.removeChildren();
         }
         _catchTip1 = null;
         _catchTip2 = null;
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         check(param1);
         super.onKeyUp(param1);
      }
      
      protected function check(param1:KeyboardEvent) : void
      {
         var _loc4_:HorseConfigVO = null;
         var _loc3_:Number = NaN;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         if((_catchTip1 && _catchTip1.parent && _catchTip1.parent.contains(_catchTip1) || _catchTip2 && _catchTip2.parent && _catchTip2.parent.contains(_catchTip2)) && (_hasCatch1 == false || _hasCatch2 == false) && _levInfo.horseId > 0)
         {
            _loc4_ = ManModelManager.getIns().getManById(_levInfo.horseId,ManType.HORSE) as HorseConfigVO;
            _loc3_ = _loc4_.likeId;
            itemvo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc3_);
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().horseListVo.itemCount;
            SimpleTextLog.getIns().log("maxCount=" + _loc5_);
            if(UserModelManager.getIns().getCurretPlayerInfo().horseListVo.horseInfoVos.length >= _loc5_)
            {
               CreateComponent.createAutoWarnBar("",3,16);
               return;
            }
            if(!itemvo)
            {
               if((param1.keyCode == 83 || param1.keyCode == 40) && _hasCatch2 == false)
               {
                  CreateComponent.createAutoWarnBar("",3,17);
                  _hasCatch2 = true;
               }
            }
            SimpleTextLog.getIns().log("event.keyCode=" + param1.keyCode,_hasCatch1,_hasCatch2);
            _loc2_ = {};
            _loc2_.copyId = BattleModelManager.getIns().levelInfo.id;
            if((param1.keyCode == 87 || param1.keyCode == 38) && _hasCatch1 == false)
            {
               _loc2_.cType = 1;
               ApplicationFacade.getInstance().sendNotification("cmdCatchHorse",_loc2_);
               _hasCatch1 = true;
            }
            else if((param1.keyCode == 83 || param1.keyCode == 40) && _hasCatch2 == false)
            {
               _loc2_.cType = 2;
               ApplicationFacade.getInstance().sendNotification("cmdCatchHorse",_loc2_);
               _hasCatch2 = true;
            }
            if(_hasCatch1 && _hasCatch2)
            {
               if(_boss)
               {
                  _boss.destory();
               }
               _boss = null;
               removeCatchTIp();
            }
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         checkBoss();
      }
      
      protected function checkBoss() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         if(_boss && _player1)
         {
            _bossposition = _boss.position;
            _loc1_ = 0;
            if(_player1.isDie == false)
            {
               _loc2_ = _boss.position.subtract(_player1.position).x;
            }
            if(_player2 && _player2.isDie == false)
            {
               _loc4_ = _boss.position.subtract(_player2.position).x;
            }
            if(isNaN(_loc2_) == false && isNaN(_loc4_) == false)
            {
               if(_loc4_ < _loc2_)
               {
                  _loc1_ = _loc4_;
               }
               else
               {
                  _loc1_ = _loc2_;
               }
            }
            else if(isNaN(_loc2_) == false && isNaN(_loc4_))
            {
               _loc1_ = _loc2_;
            }
            else if(isNaN(_loc4_) == false && isNaN(_loc2_))
            {
               _loc1_ = _loc4_;
            }
            if(_boss.isDie && _boss.isKillByDeadEntity == false)
            {
               showCatch(int(_loc2_),int(_loc4_));
               clearHurtEntity();
               return;
            }
            showCatchPet(int(_loc2_),int(_loc4_));
            if(_runTip2)
            {
               updateTip2(int(_loc1_));
               if(_loc1_ >= 1200)
               {
                  createTip3();
               }
               else
               {
                  removeTip3();
               }
            }
            checkBossAfter(_loc1_);
         }
      }
      
      protected function checkBossAfter(param1:Number) : void
      {
      }
      
      protected function showCatchPet(param1:int, param2:int) : void
      {
      }
      
      protected function createTip3() : void
      {
      }
      
      protected function removeTip3() : void
      {
      }
      
      protected function updateTip2(param1:int) : void
      {
      }
      
      protected function showCatch(param1:int, param2:int, param3:int = 100) : void
      {
         var _loc4_:Class = null;
         var _loc5_:Point = null;
         param1 = Math.abs(param1);
         param2 = Math.abs(param2);
         if(param1 < param3 && _player1.isDie == false && _player1.userVo.type == "role")
         {
            _loc5_ = _player1.display.localToGlobal(new Point());
            if(!_catchTip1)
            {
               _loc4_ = getCathtip1Class();
               _catchTip1 = new _loc4_();
               _catchTip1.gotoAndStop(1);
            }
            tipsprite.addChild(_catchTip1);
            _catchTip1.x = _loc5_.x;
            _catchTip1.y = _loc5_.y - 200;
         }
         else if(_catchTip1 && _catchTip1.parent)
         {
            _catchTip1.parent.removeChild(_catchTip1);
         }
         if(param2 < param3 && _player2 && _player2.isDie == false && _player2.userVo.type == "role")
         {
            _loc5_ = _player2.display.localToGlobal(new Point());
            if(!_catchTip2)
            {
               _loc4_ = getCathtip2Class();
               _catchTip2 = new _loc4_();
               _catchTip2.gotoAndStop(2);
            }
            tipsprite.addChild(_catchTip2);
            _catchTip2.x = _loc5_.x;
            _catchTip2.y = _loc5_.y - 200;
         }
         else if(_catchTip2 && _catchTip2.parent)
         {
            _catchTip2.parent.removeChild(_catchTip2);
         }
         if(_clearHurt == false)
         {
            clearHurtEntity();
         }
      }
      
      protected function getCathtip1Class() : Class
      {
         return AssetManager.getIns().getClass("mission","catch_tip1");
      }
      
      protected function getCathtip2Class() : Class
      {
         return AssetManager.getIns().getClass("mission","catch_tip2");
      }
      
      protected function clearHurtEntity() : void
      {
      }
      
      override public function completeCatch(param1:int, param2:int) : void
      {
         if(param2 == 1)
         {
            _hasCatch1 = _hasCatch2 = true;
         }
         else if(param1 == 1)
         {
            if(!itemvo)
            {
               _hasCatch2 = true;
            }
         }
         if(_hasCatch1 && _hasCatch2)
         {
            if(_boss)
            {
               _boss.destory();
            }
            _boss = null;
            removeCatchTIp();
         }
      }
      
      override public function pause() : void
      {
      }
   }
}

