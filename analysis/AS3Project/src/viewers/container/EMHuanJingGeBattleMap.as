package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Shader;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.filters.GlowFilter;
   import flash.filters.ShaderFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.MonsterBirthVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.component.CreateMonsterTrigger;
   import viewers.component.Trigger;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.entitys.Entity;
   import viewers.entitys.man.NpcEntity;
   
   public class EMHuanJingGeBattleMap extends BattleMap
   {
      
      private var twilclass:Class = twirl_pbj$e2df7964081da8ae7ef23498d555e2a6224200514;
      
      private var _objectC:ObjectLayerContainer;
      
      private var _items:Object = {};
      
      protected var _ww:Number = 0;
      
      private var _totalN:int = 0;
      
      private var _bitmap:Bitmap;
      
      private var _end:Boolean = false;
      
      private var _randomScreenArr:Array = [[[2,3],[3,2]],[[1,3],[3,1]],[[2,4],[4,2]],[[3,5],[5,3]],[[4,6],[6,4]],[[7,8],[7,8]],[[-1,-1],[-1,-1]],[[-1,-1],[-1,-1]]];
      
      private var _nowScreenArr:Array;
      
      private var _gateWayint:Array;
      
      private var gateWayObj:ObjectVO;
      
      private var _baguaMc:MovieClip;
      
      private var _needDraw:Boolean = true;
      
      private var _transWay:Vector.<ObjectVO> = new Vector.<ObjectVO>();
      
      private var _tr1:Entity;
      
      private var _tr2:Entity;
      
      private var assitem:AssetItem;
      
      private var shader:Shader;
      
      private var shaderFilter:ShaderFilter;
      
      private var _filterNum:Number = 10;
      
      private var img:Bitmap;
      
      private var _inter:uint;
      
      private var _bg10:TMXLayer;
      
      private var _bg11:TMXLayer;
      
      private var _npc:NpcEntity;
      
      public function EMHuanJingGeBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc6_:int = 0;
         var _loc2_:TMXLayer = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         super.onMapComplete(param1);
         shader = new Shader(new twilclass());
         shaderFilter = new ShaderFilter(shader);
         _loc6_ = 0;
         while(_loc6_ < _bgContainer.tmxLayers.length)
         {
            if(_bgContainer.tmxLayers[_loc6_] is ObjectLayerContainer)
            {
               _objectC = _bgContainer.tmxLayers[_loc6_] as ObjectLayerContainer;
               break;
            }
            _loc6_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc5_];
            if(_loc2_.name == "bg11")
            {
               _loc2_.visible = false;
               _bg11 = _loc2_;
            }
            else if(_loc2_.name == "bg10")
            {
               _bg10 = _loc2_;
            }
            _loc5_++;
         }
         _gateWayint = [];
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _gateWayint.push(int(BattleModelManager.getIns().getRandom() * 2));
            _loc3_++;
         }
         BattleModelManager.getIns().screenTotal = 999999;
         createUI();
         _npc = BattleModelManager.getIns().getNpcEntityChars(2052)[0];
         var _loc4_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         AssetManager.getIns().loadAsset(_loc4_,"swf",onAssok);
      }
      
      private function onAssok(... rest) : void
      {
         if(isDeleted)
         {
            return;
         }
         assitem = rest[0];
         var _loc2_:Class = assitem.loaderInfo.applicationDomain.getDefinition("asset_bagua") as Class;
         _baguaMc = new _loc2_();
         _baguaMc.y = 100;
         _bgContainer.addChild(_baguaMc);
         _baguaMc.x = 619;
         _baguaMc.gotoAndStop(1);
         gotoScreeen(6);
         _nowScreen = 6;
         goInNextScreen();
      }
      
      private function gotoScreeen(param1:int) : void
      {
         var _loc3_:int = 0;
         _nowScreen = param1;
         BattleModelManager.getIns().nowScreen = param1;
         drawNext(param1);
         var _loc2_:int = int(_gateWayint[_nowScreen - 1]);
         _loc3_ = 0;
         while(_loc3_ < _transWay.length)
         {
            _transWay[_loc3_].properties.transScreen = _randomScreenArr[param1 - 1][_loc2_][_loc3_];
            SimpleTextLog.getIns().log("第" + (_loc3_ + 1) + "个门->" + _transWay[_loc3_].properties.transScreen);
            _loc3_++;
         }
         if(param1 > 1)
         {
            if(_npc)
            {
               _npc.destory();
               _npc = null;
            }
         }
      }
      
      protected function createUI() : void
      {
      }
      
      private function drawNext(param1:int) : void
      {
         var _loc4_:ObjectVO = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:ObjectVO = null;
         _objectC.items.length = 0;
         _objectC.triggers.length = 0;
         _objectC.jiTriggers.length = 0;
         _objectC.camps[0].length = 0;
         _objectC.camps[1].length = 0;
         _objectC.camps[2].length = 0;
         for(var _loc8_:String in BattleModelManager.getIns().screenMonsterTrigger)
         {
            delete BattleModelManager.getIns().screenMonsterTrigger[_loc8_];
         }
         createBG();
         var _loc2_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc3_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc6_:int = param1;
         _loc6_ = onRand(_loc6_);
         _loc9_ = 0;
         while(_loc9_ < _objectC.layerVO.objects.length)
         {
            _loc4_ = _objectC.layerVO.objects[_loc9_];
            if(_loc4_.properties.hasOwnProperty("screen"))
            {
               if(_loc4_.properties.screen == _loc6_)
               {
                  _loc3_.push(_loc4_);
               }
            }
            else if(_loc4_.type == "viewers.entitys.others.BattleExitGateway")
            {
               if(_loc4_.properties.hasOwnProperty("transScreen"))
               {
                  if(_transWay.length < 2)
                  {
                     _transWay.push(_loc4_);
                  }
               }
               else
               {
                  gateWayObj = _loc4_;
               }
            }
            _loc9_++;
         }
         _items[_loc6_] = _loc3_;
         _loc2_.length = 0;
         _loc7_ = 0;
         while(_loc7_ < _items[_loc6_].length)
         {
            _loc4_ = _items[_loc6_][_loc7_];
            _loc4_ = _loc4_.clone();
            _loc4_.x = _loc4_.x + 0;
            _loc2_.push(_loc4_);
            _loc7_++;
         }
         _totalN = _loc2_.length;
         _loc10_ = 0;
         while(_loc10_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc10_];
            if(_loc5_.properties.hasOwnProperty("triggerIDArr"))
            {
               delete _loc5_.properties["triggerIDArr"];
            }
            delayDraw(_loc5_,_loc10_);
            _loc10_++;
         }
      }
      
      protected function onRand(param1:int) : int
      {
         return param1;
      }
      
      protected function createBG() : void
      {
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
         if(param1.type != "viewers.entitys.others.BattleExitGateway")
         {
            _objectC.drawTrigger(param1);
         }
         if(param1.type == "viewers.component.CreateMonsterTrigger")
         {
         }
         if(param2 == _totalN - 1)
         {
            createMonsterTrigger();
            _createMonsterTriggers = _map.getCreateMonsterTriggers();
            _loc7_ = _createMonsterTriggers;
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc3_ = _loc7_[_loc6_];
               _loc5_ = 0;
               while(_loc5_ < _loc3_.monsterBirths.length)
               {
                  _loc4_ = _loc3_.monsterBirths[_loc5_];
                  _loc4_.x = _loc4_.x1;
                  _loc4_.lifeTotal = _loc4_.total = _loc4_.total1;
                  _loc4_.createAfterPoint = _loc4_.createAfterPoint1;
                  _loc4_.createAfterPointDealAll1 = _loc4_.createAfterPointDealAll1;
                  _loc5_++;
               }
               _loc6_++;
            }
            _map.createItems();
            _map.getEnemys();
            createJITrigger();
            _totalN = 0;
         }
      }
      
      override protected function createMonsterTrigger() : void
      {
         var _loc7_:int = 0;
         var _loc3_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc4_:ObjectVO = null;
         var _loc2_:Rectangle = null;
         var _loc1_:int = 0;
         var _loc6_:Vector.<TMXLayer> = _map.objectLayers;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc7_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.triggers.length)
            {
               _loc4_ = _loc3_.triggers[_loc5_].properties;
               _loc2_ = new Rectangle(_loc4_.x + _loc4_.width / 2,_loc4_.y + _loc4_.height / 2,_loc4_.width,_loc4_.height);
               Entity(_loc3_.triggers[_loc5_]).setPhysicsBody(_map.createMonsterTrigger(_loc2_));
               _loc1_ = _nowScreen;
               if(!(_loc4_.properties.hasOwnProperty("npc") && _loc4_.properties.npc == "1"))
               {
                  BattleModelManager.getIns().setMonsterTrigger(_loc1_,Entity(_loc3_.triggers[_loc5_]) as CreateMonsterTrigger);
               }
               _loc5_++;
            }
            _loc7_++;
         }
      }
      
      override public function goInNextScreen() : void
      {
         if(_nowScreen > 6)
         {
            creteExitGateway();
            _isComplete = true;
            ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
            ApplicationFacade.getInstance().sendNotification("cmdSlowPlay");
            return;
         }
         if(_tr1)
         {
            if(_tr1.properties.properties.transScreen > -1)
            {
               _tr1.setVisible(true);
            }
         }
         else
         {
            _tr1 = _map.findEntityByTriggerID(110);
         }
         if(_tr2)
         {
            if(_tr2.properties.properties.transScreen > -1)
            {
               _tr2.setVisible(true);
            }
         }
         else
         {
            _tr2 = _map.findEntityByTriggerID(111);
         }
         _tr1.display.filters = null;
         _tr2.display.filters = null;
         if(_player1 && _player1.hasBuffType(33) || (_player2 && _player2.hasBuffType(33) || GameData.uid == 100 && false || 1))
         {
            if(_tr1.properties.properties.transScreen == _nowScreen + 1)
            {
               _tr1.display.filters = [new GlowFilter(16776960)];
               _tr1.properties.properties.itemId = 1152;
               _tr2.properties.properties.itemId = 1151;
               Trigger(_tr1).reDraw();
               Trigger(_tr2).reDraw();
            }
            else if(_tr2.properties.properties.transScreen == _nowScreen + 1)
            {
               _tr2.display.filters = [new GlowFilter(16776960)];
               _tr2.properties.properties.itemId = 1152;
               _tr1.properties.properties.itemId = 1151;
               Trigger(_tr1).reDraw();
               Trigger(_tr2).reDraw();
            }
         }
         var _loc2_:Class = assitem.loaderInfo.applicationDomain.getDefinition("asset_exitwayapper") as Class;
         var _loc1_:AnimationMovieclip = new AnimationMovieclip(_loc2_,false);
         _bgContainer.addChild(_loc1_);
      }
      
      override public function transScreen(param1:ObjectVO) : void
      {
         super.transScreen(param1);
         if(_tr1)
         {
            _tr1.setVisible(false);
         }
         if(_tr2)
         {
            _tr2.setVisible(false);
         }
         if(param1.properties.transScreen == 8 && param1.properties.hasOwnProperty("battleId"))
         {
            ApplicationFacade.getInstance().sendNotification("enterGateway",{
               "battleId":param1.properties.battleId,
               "down":0
            });
            return;
         }
         gotoScreeen(param1.properties.transScreen);
         BattleModelManager.getIns().calMonsterTotal();
         var _loc3_:BitmapData = new BitmapData(940,590);
         var _loc2_:Matrix = new Matrix();
         _loc2_.tx = this.x;
         _loc3_.draw(this,_loc2_);
         img = new Bitmap(_loc3_);
         img.x = -this.x;
         this.addChild(img);
         _inter = setInterval(showfilter,33);
         if(_player1 && _player1.isDie == false)
         {
            _player1.keyboard.reset();
            _player1.keyControl.reset();
         }
         if(_player2 && _player2.isDie == false)
         {
            _player2.keyboard.reset();
            _player2.keyControl.reset();
         }
      }
      
      private function showfilter() : void
      {
         if(isDeleted)
         {
            return;
         }
         if(shader)
         {
            if(_filterNum > shader.data.radius.maxValue[0])
            {
               clearInterval(_inter);
               showfBg();
               return;
            }
            shader.data.radius.value = [_filterNum,shader.data.radius.maxValue[0]];
            _filterNum += 20;
            this.img.filters = [shaderFilter];
            this._bgContainer.alpha -= 0.05;
            this._manContainer.alpha -= 0.05;
         }
      }
      
      private function showfBg() : void
      {
         if(_nowScreen > 6)
         {
            _bg10.visible = false;
            _bg11.visible = true;
         }
         this._bgContainer.alpha = 0;
         this._manContainer.alpha = 0;
         _inter = setInterval(showfBg2,33);
         _filterNum = 0;
         if(_player1)
         {
            _player1.bodyPosition.setxy(600,275);
         }
         if(_player2)
         {
            _player2.bodyPosition.setxy(600,275);
         }
      }
      
      private function showfBg2() : void
      {
         if(isDeleted)
         {
            return;
         }
         this._bgContainer.alpha += 0.1;
         this._manContainer.alpha += 0.1;
         img.alpha -= 0.1;
         _baguaMc.gotoAndStop(_nowScreen);
         var _loc2_:Class = assitem.loaderInfo.applicationDomain.getDefinition("asset_showNew") as Class;
         var _loc1_:AnimationMovieclip = new AnimationMovieclip(_loc2_,false);
         _loc1_.x = 600;
         _loc1_.y = 300;
         _bgContainer.addChild(_loc1_);
         if(img.alpha <= 0)
         {
            img.filters = null;
            removeChild(img);
            img.bitmapData.dispose();
            clearInterval(_inter);
            img = null;
            GameFrame.getCurrentFrame().resume();
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(_tr1 && _tr2)
         {
            _tr1.display.filters = null;
            _tr2.display.filters = null;
            if(_player1 && _player1.hasBuffType(33) || _player2 && _player2.hasBuffType(33))
            {
               if(_tr1.properties.properties.transScreen == _nowScreen + 1)
               {
                  _tr1.display.filters = [new GlowFilter(16776960)];
               }
               else if(_tr2.properties.properties.transScreen == _nowScreen + 1)
               {
                  _tr2.display.filters = [new GlowFilter(16776960)];
               }
            }
         }
         super.onEnter(param1);
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(img)
         {
            return;
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(img)
         {
            return;
         }
         super.onKeyUp(param1);
      }
      
      override protected function creteExitGateway() : void
      {
         if(_showGateWay)
         {
            return;
         }
         _showGateWay = true;
         _map.findEntityByTriggerID(100);
      }
      
      override public function atLastScreen() : Boolean
      {
         return _nowScreen > 6;
      }
      
      override protected function getScreenX() : Number
      {
         return 0;
      }
   }
}

