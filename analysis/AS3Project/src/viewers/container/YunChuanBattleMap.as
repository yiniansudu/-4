package viewers.container
{
   import com.game.engine.core.GameFrame;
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
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.MonsterBirthVO;
   import modules.ApplicationFacade;
   import viewers.component.Cartoon;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.entitys.man.RoleEntity;
   
   public class YunChuanBattleMap extends BattleMap
   {
      
      private var _objectC:ObjectLayerContainer;
      
      private var _items:Object = {};
      
      protected var _ww:Number = 1200;
      
      private var _totalN:int = 0;
      
      private var _bitmap:Bitmap;
      
      private var _end:Boolean = false;
      
      private var _nowScreenArr:Array;
      
      private const _lastScreen:int = 7;
      
      private var gateWayObj:ObjectVO;
      
      private var _tipMc:MovieClip;
      
      private var bitmap2:Bitmap;
      
      private var _needDraw:Boolean = true;
      
      private var _totalScreen:int = 17;
      
      private var _daojishi:MovieClip;
      
      private var _top:TopLayerMediator;
      
      private var cartoon:Bitmap;
      
      private var bg13Class:Class;
      
      private var _hasdEnd:Boolean;
      
      public function YunChuanBattleMap()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         screenWidth = _totalScreen * 1200;
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:TMXLayer = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Class = null;
         super.onMapComplete(param1);
         _loc9_ = 0;
         while(_loc9_ < _bgContainer.tmxLayers.length)
         {
            if(_bgContainer.tmxLayers[_loc9_] is ObjectLayerContainer)
            {
               _objectC = _bgContainer.tmxLayers[_loc9_] as ObjectLayerContainer;
               break;
            }
            _loc9_++;
         }
         var _loc7_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _levInfo.sceneStart[_loc5_] = _loc7_;
            _loc7_ += 1200 * _totalScreen;
            _loc5_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _map.layers.length)
         {
            _loc3_ = _map.layers[_loc8_];
            if(_loc3_.name == "bg11")
            {
               _loc3_.visible = false;
            }
            _loc8_++;
         }
         BattleModelManager.getIns().screenTotal = 1;
         var _loc4_:String = AssetsURL.getAssetsUrl("ui/ui29_20160905.swf");
         AssetManager.getIns().loadAsset(_loc4_,"swf",onAssok);
         createR();
         _loc6_ = 0;
         while(_loc6_ < _totalScreen - 1)
         {
            drawNext();
            _loc6_++;
         }
         _loc4_ = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         this.showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
         if(showCartoon)
         {
            _loc2_ = _ass.getClass(_loc4_,"bg12");
            bg13Class = _ass.getClass(_loc4_,"bg13");
            new Cartoon(null,[new _loc2_()],true,pausep,resumep);
         }
      }
      
      override protected function createPlayer() : void
      {
         super.createPlayer();
      }
      
      private function pausep() : void
      {
         pause();
         GameFrame.getCurrentFrame().pause();
      }
      
      private function resumep() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         cartoon.bitmapData.dispose();
         cartoon.parent.removeChild(cartoon);
         resume();
         if(GameData.stage)
         {
            GameData.stage.removeEventListener("click",onClick);
         }
      }
      
      private function onAssok(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         createUI();
      }
      
      private function createR() : void
      {
         _nowScreenArr = [];
         var _loc1_:Array = MathUtil.randNum(2,5);
         _nowScreenArr = _nowScreenArr.concat(_loc1_);
         _loc1_ = MathUtil.randNum(2,5);
         _nowScreenArr = _nowScreenArr.concat(_loc1_);
         _loc1_ = MathUtil.randNum(2,5);
         _nowScreenArr = _nowScreenArr.concat(_loc1_);
         _loc1_ = MathUtil.randNum(2,5);
         _nowScreenArr = _nowScreenArr.concat(_loc1_);
         _nowScreenArr.pop();
         _nowScreenArr.push(6);
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
      }
      
      protected function createUI() : void
      {
         var _loc3_:String = AssetsURL.getAssetsUrl("ui/ui29_20160905.swf");
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         var _loc1_:Class = _ass.getClass(_loc3_,"daojishi");
         _daojishi = new _loc1_();
         _daojishi.x = 940 / 2;
         _daojishi.y = 100;
         tipsprite.addChild(_daojishi);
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
         var _loc5_:int = createRand();
         createBG();
         var _loc1_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc2_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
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
                  creteExitGateway();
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
            return 7;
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
            _loc1_ = TMXLayer(_bgContainer.bg1.getChildAt(0)).getChildAt(0) as Bitmap;
            _bitmap = _loc1_;
         }
         if(_nowScreenArr.length == 0)
         {
            _bitmap = TMXLayer(_bgContainer.bg1.getChildAt(1)).getChildAt(0) as Bitmap;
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
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(_daojishi)
         {
            _daojishi.mcmask.scaleX = _camera.viewPort.x / ((_totalScreen - 1) * 1200);
            _daojishi.mcbar.x = -140 + 300 * _daojishi.mcmask.scaleX;
         }
         checkPlayerInGateWay();
      }
      
      private function checkPlayerInGateWay() : void
      {
         if(_player1)
         {
            if(_player1.getInGateWay())
            {
               End(null);
            }
         }
         if(_player2)
         {
            if(_player2.getInGateWay())
            {
               End(null);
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
         _map.getExitBattleGateway((_totalScreen - 1) * 1200 + gateWayObj.x,gateWayObj.y);
      }
      
      private function toDie() : void
      {
         var _loc1_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityChar(3352) as RoleEntity;
         if(_loc1_)
         {
            _loc1_.goToDie();
            _loc1_.isKillBySelf = false;
            ApplicationFacade.getInstance().sendNotification("cmdEntityDead",_loc1_,"_isKillBySelf");
         }
      }
      
      override public function End(param1:Object) : void
      {
         if(_hasdEnd)
         {
            return;
         }
         _hasdEnd = true;
         this.showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
         if(showCartoon && bg13Class)
         {
            new Cartoon(null,[new this.bg13Class()],true,pausep,resumep);
         }
         toDie();
         super.End(param1);
      }
   }
}

