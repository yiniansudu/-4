package viewers.container
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.MonsterBirthVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.map.ObjectLayerContainer;
   
   public class BianFuKuBattleMap extends BattleMap
   {
      
      private var _objectC:ObjectLayerContainer;
      
      private var _items:Object = {};
      
      protected var _ww:Number = 1200;
      
      private var _totalN:int = 0;
      
      private var _bitmap:Bitmap;
      
      private var _end:Boolean = false;
      
      private var _randomScreenArr:Array = [[2,5,4,3,6],[6,4,3,2,5],[4,2,3,6,5]];
      
      private var _nowScreenArr:Array;
      
      private const _lastScreen:int = 2;
      
      private const RightSeq:Array = [1063,1064,1065,1066,1067];
      
      private var _nowRightSeq:Array = [];
      
      private var gateWayObj:ObjectVO;
      
      private var _tipMc:MovieClip;
      
      private var bitmap2:Bitmap;
      
      private var _needDraw:Boolean = true;
      
      public function BianFuKuBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         var _loc6_:int = 0;
         super.onMapComplete(param1);
         _loc7_ = 0;
         while(_loc7_ < _bgContainer.tmxLayers.length)
         {
            if(_bgContainer.tmxLayers[_loc7_] is ObjectLayerContainer)
            {
               _objectC = _bgContainer.tmxLayers[_loc7_] as ObjectLayerContainer;
               break;
            }
            _loc7_++;
         }
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 200)
         {
            _levInfo.sceneStart[_loc3_] = _loc4_;
            _loc4_ += 1200;
            _loc3_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc6_];
            if(_loc2_.name == "bg12")
            {
               _loc2_.visible = false;
            }
            _loc6_++;
         }
         BattleModelManager.getIns().screenTotal = 999999;
         createUI();
         createR();
         _nowRightSeq = RightSeq.concat();
         var _loc5_:String = AssetsURL.getAssetsUrl("ui/ui23_20160905 - 副本.swf");
         AssetManager.getIns().loadAsset(_loc5_,"swf",onAssok);
      }
      
      private function onAssok(... rest) : void
      {
         var _loc4_:int = 0;
         var _loc2_:AssetItem = rest[0];
         var _loc3_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("ass_tip") as Class;
         _tipMc = new _loc3_();
         _tipMc.y = 10;
         tipsprite.addChild(_tipMc);
         _tipMc.x = 940 / 2;
         _tipMc.y = 0;
         _loc4_ = 0;
         while(_loc4_ < _tipMc.numChildren)
         {
            MovieClip(_tipMc.getChildAt(_loc4_)).gotoAndStop(1);
            _loc4_++;
         }
      }
      
      private function createR() : void
      {
         var _loc2_:int = 0;
         _nowScreenArr = [];
         var _loc1_:Array = MathUtil.randNum(0,2);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _nowScreenArr = _nowScreenArr.concat(_randomScreenArr[_loc1_[_loc2_]]);
            _loc2_++;
         }
      }
      
      override public function goInNextScreen() : void
      {
         if(_end)
         {
            return;
         }
         drawNext();
         super.goInNextScreen();
      }
      
      protected function createUI() : void
      {
      }
      
      private function drawNext() : void
      {
         var _loc3_:ObjectVO = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:ObjectVO = null;
         _objectC.items.length = 0;
         _objectC.triggers.length = 0;
         _objectC.jiTriggers.length = 0;
         _objectC.camps[0].length = 0;
         _objectC.camps[1].length = 0;
         _objectC.camps[2].length = 0;
         createBG();
         var _loc1_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc2_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc5_:int = createRand();
         trace("drawNext=" + _loc5_);
         _loc5_ = onRand(_loc5_);
         if(!_items[_loc5_])
         {
            _loc7_ = 0;
            while(_loc7_ < _objectC.layerVO.objects.length)
            {
               _loc3_ = _objectC.layerVO.objects[_loc7_];
               if(_loc3_.properties.hasOwnProperty("screen"))
               {
                  if(_loc3_.properties.screen == _loc5_)
                  {
                     _loc2_.push(_loc3_);
                  }
               }
               else if(_loc3_.type == "viewers.entitys.others.BattleExitGateway")
               {
                  gateWayObj = _loc3_;
               }
               _loc7_++;
            }
            _items[_loc5_] = _loc2_;
         }
         _loc1_.length = 0;
         _loc6_ = 0;
         while(_loc6_ < _items[_loc5_].length)
         {
            _loc3_ = _items[_loc5_][_loc6_];
            _loc3_ = _loc3_.clone();
            _loc3_.x += _ww;
            _loc1_.push(_loc3_);
            _loc6_++;
         }
         _ww += 1200;
         _totalN = _loc1_.length;
         _loc8_ = 0;
         while(_loc8_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc8_];
            if(_loc4_.properties.hasOwnProperty("triggerIDArr"))
            {
               delete _loc4_.properties["triggerIDArr"];
            }
            if(_loc4_.type != "viewers.entitys.others.BattleExitGateway")
            {
            }
            delayDraw(_loc4_,_loc8_);
            _loc8_++;
         }
      }
      
      protected function createRand() : int
      {
         if(_end)
         {
            return 2;
         }
         if(_nowScreenArr.length == 0)
         {
            createR();
         }
         return _nowScreenArr.shift();
      }
      
      protected function onRand(param1:int) : int
      {
         return param1;
      }
      
      protected function createBG() : void
      {
         var _loc1_:Bitmap = null;
         var _loc3_:Bitmap = null;
         var _loc5_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc2_:Point = null;
         if(!_bitmap)
         {
            _loc1_ = TMXLayer(_bgContainer.bg1.getChildAt(1)).getChildAt(0) as Bitmap;
            _bitmap = _loc1_;
         }
         if(_end)
         {
         }
         _loc3_ = new Bitmap(_bitmap.bitmapData);
         _loc3_.x = _ww;
         _bgContainer.bg1.addChild(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < _bgContainer.bg1.numChildren)
         {
            _loc5_ = _bgContainer.bg1.getChildAt(_loc4_);
            _loc2_ = _loc5_.localToGlobal(new Point());
            if(_loc2_.x < -1200)
            {
               _bgContainer.bg1.removeChildAt(_loc4_);
               break;
            }
            _loc4_++;
         }
      }
      
      private function delayDraw(param1:ObjectVO, param2:int) : void
      {
         var _loc3_:CreateMonsterTrigger = null;
         var _loc7_:Vector.<CreateMonsterTrigger> = undefined;
         var _loc6_:int = 0;
         var _loc4_:MonsterBirthVO = null;
         var _loc5_:int = 0;
         if(_map.deleted || isDeleted)
         {
            return;
         }
         _objectC.drawTrigger(param1);
         if(param1.type == "viewers.component.CreateMonsterTrigger")
         {
            createMonsterTrigger();
            _createMonsterTriggers = _map.getCreateMonsterTriggers();
            _loc7_ = _createMonsterTriggers;
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc3_ = _loc7_[_loc6_];
               if(_loc3_.properties.properties.point == param1.properties.point)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.monsterBirths.length)
                  {
                     _loc4_ = _loc3_.monsterBirths[_loc5_];
                     _loc4_.x = _loc4_.x1 + _ww - 1200;
                     _loc4_.lifeTotal = _loc4_.total = _loc4_.total1;
                     _loc4_.createAfterPoint = _loc4_.createAfterPoint1;
                     _loc4_.createAfterPointDealAll1 = _loc4_.createAfterPointDealAll1;
                     _loc5_++;
                  }
               }
               _loc6_++;
            }
         }
         if(param2 == _totalN - 1)
         {
            _map.createItems();
            _map.getEnemys();
            createJITrigger();
            _totalN = 0;
            trace("drawNext1111111=");
         }
      }
      
      override public function OnItemDead(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(_end)
         {
            return;
         }
         super.OnItemDead(param1);
         if(RightSeq.indexOf(int(param1.properties.itemId)) > -1)
         {
            _loc2_ = _nowRightSeq.shift();
            if(int(param1.properties.itemId) != _loc2_)
            {
               _nowRightSeq = RightSeq.concat();
               _loc4_ = 0;
               while(_loc4_ < _tipMc.numChildren)
               {
                  MovieClip(_tipMc.getChildAt(_loc4_)).gotoAndStop(1);
                  _loc4_++;
               }
            }
            else
            {
               _loc3_ = 0;
               while(_loc3_ < _tipMc.numChildren)
               {
                  if(MovieClip(_tipMc.getChildAt(_loc3_)).name.indexOf(_loc2_.toString()) > -1)
                  {
                     MovieClip(_tipMc.getChildAt(_loc3_)).gotoAndStop(2);
                     break;
                  }
                  _loc3_++;
               }
            }
            if(_nowRightSeq.length == 0)
            {
               _end = true;
               creteExitGateway();
               ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
               ApplicationFacade.getInstance().sendNotification("cmdSlowPlay");
            }
         }
      }
      
      override protected function creteExitGateway() : void
      {
         if(_showGateWay)
         {
            return;
         }
         _showGateWay = true;
         _map.getExitBattleGateway(_ww - 1200 + gateWayObj.x,gateWayObj.y);
      }
   }
}

