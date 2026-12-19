package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.others.PlatformHurtEntity;
   
   public class DownBattleMap extends BattleMap
   {
      
      private var _objectC:ObjectLayerContainer;
      
      private var _totalN:int = 0;
      
      private var _items:Object = {};
      
      protected var _hh:Number = 590;
      
      protected var _bitmap:Bitmap;
      
      private var _triggerID:int = 100;
      
      private var _platformArr:Array = [];
      
      private var _boss:MonsterEntity;
      
      private var _endY:Number;
      
      public function DownBattleMap()
      {
         super();
         screenHeight = 9 * 590;
      }
      
      override protected function reStart() : void
      {
         super.reStart();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         _loc2_ = 0;
         while(_loc2_ < _bgContainer.tmxLayers.length)
         {
            if(_bgContainer.tmxLayers[_loc2_] is ObjectLayerContainer)
            {
               _objectC = _bgContainer.tmxLayers[_loc2_] as ObjectLayerContainer;
               break;
            }
            _loc2_++;
         }
         createUI();
         drawNext();
      }
      
      private function drawNext() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BattleItemEntity = null;
         var _loc10_:Point = null;
         var _loc2_:ObjectVO = null;
         var _loc4_:int = 0;
         var _loc14_:int = 0;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc16_:int = 0;
         var _loc8_:ObjectVO = null;
         var _loc6_:int = 0;
         var _loc11_:ObjectVO = null;
         if(_totalN > 0)
         {
            return;
         }
         _nowScreen = _nowScreen + 1;
         var _loc15_:Vector.<Entity> = BattleModelManager.getIns().entitys.concat();
         _loc3_ = 0;
         for(; _loc3_ < _loc15_.length; _loc3_++)
         {
            _loc1_ = _loc15_[_loc3_] as BattleItemEntity;
            if(_loc1_)
            {
               if(_loc1_ is PlatformHurtEntity)
               {
                  if(_platformArr.indexOf(_loc1_) == -1)
                  {
                     _platformArr.push(_loc1_);
                  }
               }
               if(_loc1_.properties.properties.hasOwnProperty("deleted"))
               {
                  if(_loc1_.properties.properties.deleted == "0")
                  {
                     continue;
                  }
               }
               _loc10_ = _loc1_.display.localToGlobal(new Point());
               _loc10_.x;
               if(_loc10_.y < -600)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc1_.Id,true);
               }
            }
         }
         _loc15_.length = 0;
         _loc15_ = null;
         _objectC.items.length = 0;
         _objectC.jiTriggers.length = 0;
         _objectC.camps[0].length = 0;
         _objectC.camps[1].length = 0;
         _objectC.camps[2].length = 0;
         createBG();
         var _loc7_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc9_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc12_:int = createRand();
         _loc12_ = onRand(_loc12_);
         if(!_items[_loc12_])
         {
            _loc4_ = 0;
            while(_loc4_ < _objectC.layerVO.objects.length)
            {
               _loc2_ = _objectC.layerVO.objects[_loc4_];
               if(_loc2_.properties.hasOwnProperty("screen"))
               {
                  if(_loc2_.properties.screen == _loc12_)
                  {
                     _loc9_.push(_loc2_);
                  }
               }
               _loc4_++;
            }
            _items[_loc12_] = _loc9_;
         }
         _loc7_.length = 0;
         _loc14_ = 0;
         while(_loc14_ < _items[_loc12_].length)
         {
            _loc2_ = _items[_loc12_][_loc14_];
            _loc2_ = _loc2_.clone();
            _loc2_.y += _hh - 590;
            _loc7_.push(_loc2_);
            _loc14_++;
         }
         _hh += 590;
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc2_ = _loc7_[_loc5_];
            if(_loc2_.properties.hasOwnProperty("trigger"))
            {
               _loc13_ = int(_loc2_.properties.trigger);
               _triggerID = _triggerID + 1;
               _loc16_ = 0;
               while(_loc16_ < _loc7_.length)
               {
                  _loc8_ = _loc7_[_loc16_];
                  if(_loc8_.properties.hasOwnProperty("triggerID"))
                  {
                     if(_loc8_.properties.triggerID == _loc13_)
                     {
                        _loc2_.properties.trigger = _loc8_.properties.triggerID = _triggerID;
                        break;
                     }
                  }
                  _loc16_++;
               }
            }
            _loc5_++;
         }
         _totalN = _loc7_.length;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc11_ = _loc7_[_loc6_];
            if(_loc11_.properties.hasOwnProperty("triggerIDArr"))
            {
               delete _loc11_.properties["triggerIDArr"];
            }
            if(_loc11_.type != "viewers.component.CreateMonsterTrigger" && _loc11_.type != "viewers.entitys.others.BattleExitGateway" && _loc11_.type != "models.vo.MonsterBirthVO")
            {
               GameFrame.juggler.delayCall(delayDraw,33 * _loc6_,_loc11_,_loc6_);
            }
            _loc6_++;
         }
      }
      
      protected function createRand() : int
      {
         if(_nowScreen == 10)
         {
            return 10;
         }
         if(_nowScreen <= 2)
         {
            return 1;
         }
         return BattleModelManager.getIns().getRandom() * 4 + 2;
      }
      
      protected function onRand(param1:int) : int
      {
         return param1;
      }
      
      protected function createBG() : void
      {
         var _loc1_:Bitmap = null;
         var _loc5_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc2_:Point = null;
         if(!_bitmap)
         {
            _loc1_ = TMXLayer(_bgContainer.bg1.getChildAt(0)).getChildAt(0) as Bitmap;
            _bitmap = _loc1_;
            _bgContainer.bg1.addChild(_loc1_);
         }
         var _loc3_:Bitmap = new Bitmap(_bitmap.bitmapData);
         _loc3_.y = _hh;
         _bgContainer.bg1.addChild(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < _bgContainer.bg1.numChildren)
         {
            _loc5_ = _bgContainer.bg1.getChildAt(_loc4_);
            _loc2_ = _loc5_.localToGlobal(new Point());
            if(_loc2_.y < -590)
            {
               _bgContainer.bg1.removeChildAt(_loc4_);
               break;
            }
            _loc4_++;
         }
      }
      
      private function delayDraw(param1:ObjectVO, param2:int) : void
      {
         if(isDeleted)
         {
            return;
         }
         _objectC.drawTrigger(param1);
         if(param2 == _totalN - 1)
         {
            _map.createItems();
            _map.getEnemys();
            createJITrigger();
            _totalN = 0;
         }
      }
      
      protected function createUI() : void
      {
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.boss == 1)
         {
            _boss = _loc7_;
         }
         return _loc7_;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(isDeleted)
         {
            return;
         }
         var _loc2_:Number = this._player1.position.y;
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            if(this._player1.isDie)
            {
               _loc2_ = this._player2.position.y;
            }
         }
         var _loc3_:int = Math.ceil(_loc2_ / 590);
         if(_loc3_ + 1 >= _nowScreen)
         {
            drawNext();
         }
         if(_boss)
         {
            if(_boss.deleted)
            {
               showExitGateWay();
            }
         }
         super.onEnter(param1);
      }
      
      private function showExitGateWay() : void
      {
         if(_showGateWay)
         {
            return;
         }
         _showGateWay = true;
         var _loc1_:Point = getExitPos();
         _map.getExitBattleGateway(_loc1_.x,_loc1_.y);
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
         ApplicationFacade.getInstance().sendNotification("cmdSlowPlay");
      }
      
      override public function goInNextScreen() : void
      {
      }
      
      protected function getExitPos() : Point
      {
         return new Point(1000,_endY - 120);
      }
      
      override public function onStopScreen(param1:Number) : void
      {
         var _loc2_:PlatformHurtEntity = null;
         var _loc3_:int = 0;
         super.onStopScreen(param1);
         _endY = param1;
         param1 -= 590;
         _loc3_ = 0;
         while(_loc3_ < _platformArr.length)
         {
            _loc2_ = _platformArr[_loc3_];
            _loc2_.bodyPosition.y = param1;
            _loc2_.position.y = param1;
            _loc2_.position = _loc2_.position;
            _loc2_.stopMove(param1);
            param1 += 1200;
            _loc3_++;
         }
      }
      
      override public function startDown() : void
      {
         super.startDown();
         trace("startDown=" + startDown);
      }
      
      override protected function getScreenX() : Number
      {
         return 0;
      }
   }
}

