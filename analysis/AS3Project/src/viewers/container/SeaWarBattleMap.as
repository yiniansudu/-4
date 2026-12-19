package viewers.container
{
   import com.bit101.components.CheckBox;
   import com.bit101.components.HBox;
   import com.bit101.components.PushButton;
   import com.bit101.components.VBox;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.camera.Camera2;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.Stats;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import com.wdcgame.astart.world.Unit;
   import com.wdcgame.astart.world.aStar.AStar;
   import com.wdcgame.astart.world.aStar.Node;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import models.GameData;
   import models.ai.AITree;
   import models.configs.CombineConfigVO;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.ManResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.KeySetVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.PreloadMediator;
   import viewers.component.CreateMonsterTrigger;
   import viewers.component.WeatherTrigger;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   import viewers.container.map.BackGroundContainer;
   import viewers.container.map.FrontGroundContainer;
   import viewers.container.map.Map;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.container.uis.DebugWindow;
   import viewers.container.uis.DebugWindowMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.boats.BoatEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.enemys.E10100004;
   import viewers.entitys.man.enemys.E3392;
   
   public class SeaWarBattleMap extends BattleMapBase
   {
      
      public static const BIRTHS:Array = [new Point(100,315),new Point(495,114),new Point(865,315),new Point(495,521)];
      
      private var _levInfo:LevelConfigVO;
      
      private var screenWidth:int;
      
      private var screenHeight:Number;
      
      private var _mapAssetItem:AssetItem;
      
      private var _camera:Camera2;
      
      private var _bgContainer:BackGroundContainer;
      
      protected var _debugWin:DebugWindow;
      
      private var _frontContainer:FrontGroundContainer;
      
      private var _weather:WeatherTrigger;
      
      private var _isComplete:Boolean;
      
      private var _birthPoint:Point;
      
      public function SeaWarBattleMap()
      {
         super();
         BattleMap.Ins = this;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         _levInfo = BattleModelManager.getIns().levelInfo;
         if(!_levInfo)
         {
            _levInfo = new LevelConfigVO();
            _levInfo.width = 940;
            _levInfo.height = 590;
            _levInfo.mapURL = "xuanwumen";
            BattleModelManager.getIns().levelInfo = _levInfo;
         }
         screenWidth = _levInfo.screenWidth;
         screenHeight = _levInfo.height;
         BattleModelManager.getIns().nowScreen = 1;
      }
      
      override protected function init() : void
      {
         _physic = new Physics(this,0,0);
         _gameFrame = new GameFrame(stage,onEnter);
         super.init();
         loadMap();
      }
      
      private function loadMap() : void
      {
         var _loc1_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         _mapAssetItem = AssetManager.getIns().getAsset(_loc1_);
         if(!_mapAssetItem)
         {
            AssetManager.getIns().loadAsset(_loc1_,"swf",onm1);
         }
         else
         {
            createMap();
         }
      }
      
      private function onm1(... rest) : void
      {
         _mapAssetItem = rest[0];
         createMap();
      }
      
      private function createMap() : void
      {
         _map = new Map(_physic.space);
         _map.addEventListener("complete",onMapComplete);
         _map.setAssetItem(_mapAssetItem);
         var _loc1_:String = ".tmx";
         _loc1_ = ".dat";
         var _loc2_:String = AssetsURL.getMapURL(_levInfo.mapURL + _loc1_);
         _map.load(_loc2_);
      }
      
      protected function onMapComplete(param1:Event) : void
      {
         var _loc5_:UILayer = null;
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc12_:Point = null;
         var _loc11_:CombineConfigVO = null;
         var _loc8_:int = 0;
         var _loc10_:Array = null;
         var _loc16_:int = 0;
         var _loc7_:int = 0;
         var _loc15_:Array = null;
         var _loc14_:int = 0;
         var _loc13_:Point = null;
         var _loc2_:UILayerMediator = ApplicationFacade.getInstance().retrieveMediator("UILayerMediator") as UILayerMediator;
         if(_loc2_)
         {
            _loc5_ = _loc2_.getViewComponent() as UILayer;
            _tipsprite = new Sprite();
            _loc5_.addChild(_tipsprite);
         }
         _bgContainer = new BackGroundContainer();
         _frontContainer = new FrontGroundContainer();
         addChild(_bgContainer);
         addChild(_man2Container);
         addChild(_manContainer);
         addChild(_frontContainer);
         if(_map.getWeather())
         {
            _weather = _map.getWeather();
            _tipsprite.addChild(_map.getWeather().display);
         }
         _loc9_ = 0;
         while(_loc9_ < _map.layers.length)
         {
            _bgContainer.add(_map.layers[_loc9_]);
            _frontContainer.add(_map.layers[_loc9_]);
            if(_map.layers[_loc9_].name == "block")
            {
               _loc3_ = _map.layers[_loc9_].grid;
               buildNodes(_loc3_);
            }
            _loc9_++;
         }
         _camera = new Camera2(this,new Rectangle(0,0,940,590),new Rectangle(0,0,screenWidth,screenHeight));
         BattleModelManager.getIns().stagePort = _camera.stagePort;
         BattleModelManager.getIns().viewPort = _camera.viewPort;
         _map.createTerrain();
         createMonsterTrigger();
         createJITrigger();
         var _loc4_:Vector.<CreateMonsterTrigger> = _map.getCreateMonsterTriggers();
         _map.createItems();
         _map.getEnemys();
         _physic.addManFloorCollide();
         BattleModelManager.getIns().calMonsterTotal();
         _gameFrame.start();
         addEventListeners();
         BattleModelManager.getIns().start();
         stage.focus = null;
         GameData.playerIsInTown = false;
         BuffSceneManager.getIns().Start(0);
         if(_weather)
         {
            _weather.start();
         }
         try
         {
            PreloadMediator(ApplicationFacade.getInstance().retrieveMediator("PreloadMediator")).hide();
         }
         catch(error:Error)
         {
         }
         _birthPoint = _levInfo.birthPoint;
         if(BattleModelManager.getIns().lastSearWaMap != -1)
         {
            _loc11_ = BattleModelManager.getIns().getCombine();
            _loc8_ = 0;
            _loc10_ = [];
            _loc16_ = 0;
            while(_loc16_ < _loc11_.GridRow)
            {
               _loc10_[_loc16_] = [];
               _loc7_ = 0;
               while(_loc7_ < _loc11_.GridCol)
               {
                  _loc10_[_loc16_].push(_loc11_.CombineDungeon[_loc8_]);
                  if(_loc11_.CombineDungeon[_loc8_] == _levInfo.id)
                  {
                     _loc12_ = new Point();
                     _loc12_.x = _loc7_;
                     _loc12_.y = _loc16_;
                  }
                  _loc8_++;
                  _loc7_++;
               }
               _loc16_++;
            }
            if(!_loc12_)
            {
               throw new Error("aaaaaaaaaaaa");
            }
            _loc15_ = [new Point(-1,0),new Point(0,-1),new Point(1,0),new Point(0,1)];
            _loc14_ = 0;
            while(_loc14_ < _loc15_.length)
            {
               _loc13_ = _loc12_.clone();
               _loc13_ = _loc13_.add(_loc15_[_loc14_]);
               if(checkTemp(_loc10_,_loc13_))
               {
                  _birthPoint = BIRTHS[_loc14_];
                  break;
               }
               _loc14_++;
            }
         }
         createPlayer();
         BattleModelManager.getIns().lastSearWaMap = _levInfo.id;
         if(BattleModelManager.getIns().searWarClearMaps.indexOf(_levInfo.id) != -1)
         {
            for each(var _loc6_:CreateMonsterTrigger in _loc4_)
            {
               _loc6_.destory();
            }
            creteExitGateway();
            _isComplete = true;
         }
         createDebugWindow();
      }
      
      private function checkTemp(param1:Array, param2:Point) : Boolean
      {
         if(param2.x > -1 && param2.y > -1 && param1.length > param2.y && param1[param2.y].length > param2.x)
         {
            if(param1[param2.y][param2.x] == BattleModelManager.getIns().lastSearWaMap)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         creteExitGateway();
         _isComplete = true;
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
         BattleModelManager.getIns().addSearWarClearMap(_levInfo.id);
      }
      
      protected function createJITrigger() : void
      {
         var _loc6_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc4_:int = 0;
         var _loc3_:ObjectVO = null;
         var _loc1_:Rectangle = null;
         var _loc5_:Vector.<TMXLayer> = _map.objectLayers;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc6_] as ObjectLayerContainer;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.jiTriggers.length)
            {
               _loc3_ = _loc2_.jiTriggers[_loc4_].properties;
               _loc1_ = new Rectangle(_loc3_.x + _loc3_.width / 2,_loc3_.y + _loc3_.height / 2,_loc3_.width,_loc3_.height);
               Entity(_loc2_.jiTriggers[_loc4_]).setPhysicsBody(_map.createJITrigger(_loc1_));
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      protected function createMonsterTrigger() : void
      {
         var _loc8_:int = 0;
         var _loc3_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc4_:ObjectVO = null;
         var _loc2_:Rectangle = null;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Vector.<TMXLayer> = _map.objectLayers;
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc8_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.triggers.length)
            {
               _loc4_ = _loc3_.triggers[_loc5_].properties;
               _loc2_ = new Rectangle(_loc4_.x + _loc4_.width / 2,_loc4_.y + _loc4_.height / 2,_loc4_.width,_loc4_.height);
               Entity(_loc3_.triggers[_loc5_]).setPhysicsBody(_map.createMonsterTrigger(_loc2_));
               _loc6_ = 0;
               while(_loc6_ < _levInfo.sceneStart.length)
               {
                  if(_loc4_.x < _levInfo.sceneStart[_loc6_] + screenWidth)
                  {
                     _loc1_ = _loc6_ + 1;
                     break;
                  }
                  _loc6_++;
               }
               if(!(_loc4_.properties.hasOwnProperty("npc") && _loc4_.properties.npc == "1"))
               {
                  BattleModelManager.getIns().setMonsterTrigger(_loc1_,Entity(_loc3_.triggers[_loc5_]) as CreateMonsterTrigger);
               }
               _loc5_++;
            }
            _loc8_++;
         }
      }
      
      private function buildNodes(param1:Array) : void
      {
         var _loc3_:Node = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Unit = null;
         var _loc4_:Array = [];
         BattleModelManager.getIns().mapGrid = _loc4_;
         BattleModelManager.getIns().astar = new AStar(param1[0].length,param1.length);
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_[_loc6_] = [];
            _loc5_ = 0;
            while(_loc5_ < param1[_loc6_].length)
            {
               _loc2_ = new Unit();
               if(param1[_loc6_][_loc5_] == 1)
               {
                  _loc2_.isPassable = false;
               }
               else
               {
                  _loc2_.isPassable = true;
                  _loc2_.passCost = 1;
               }
               _loc4_[_loc6_].push(_loc2_);
               _loc3_ = BattleModelManager.getIns().astar.getNode(_loc5_,_loc6_);
               _loc3_.addUnit(_loc2_);
               _loc5_++;
            }
            _loc6_++;
         }
      }
      
      protected function onEnter(param1:Number) : void
      {
         if(isDeleted)
         {
            return;
         }
         _physic.step();
         checkCollide();
         BattleModelManager.getIns().advanceTime(param1);
         BuffModelManager.getIns().advanceTime(param1);
         BehaviorManager.getIns().advanceTime(param1);
      }
      
      protected function createPlayer() : void
      {
         var _loc2_:UserVO = UserModelManager.getIns().getShip(1);
         _loc2_.x = _birthPoint.x;
         _loc2_.y = _birthPoint.y;
         _loc2_.type = "role";
         _loc2_.entitieId = UserVO.EID;
         _loc2_.ps = 1;
         var _loc1_:BoatEntity = createPlayerByUerVO(_loc2_,"role");
         this._player1 = _loc1_;
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         param1.campId = 2;
         param1.x = param2.x;
         param1.y = param2.y;
         var _loc7_:BoatEntity = createPlayerByUerVO(param1,"monster");
         _loc7_.setScreen(new Rectangle(0,0,940,590));
         _loc7_.birthId = param3;
         var _loc8_:AITree = BehaviorManager.getIns().createAIByAIid(param1.configVo.aiId,_loc7_);
         return null;
      }
      
      override public function addChild1(param1:Sprite, param2:Boolean = true) : void
      {
         manContainer.addChild(param1);
      }
      
      protected function createPlayerByUerVO(param1:UserVO, param2:String) : BoatEntity
      {
         var _loc3_:BoatEntity = null;
         var _loc4_:Class = null;
         var _loc5_:Body = null;
         param1.buff_gaiLiArr = new Vector.<BuffVO>();
         param1.buff_gaiLiHurtArr = new Vector.<BuffVO>();
         if(param1.configVo.classType > 0)
         {
            E10100004;
            _loc4_ = getDefinitionByName("viewers.entitys.man.enemys.E" + param1.configVo.classType) as Class;
            _loc3_ = new _loc4_();
         }
         else
         {
            _loc3_ = new BoatEntity();
         }
         _loc3_.setUserVo(param1,param1.configVo);
         _loc3_.setAssets(ManResourceManager.getIns().getResourceByManId(param1.charID));
         _manContainer.addChild(_loc3_.display);
         _loc3_.position = new Vector2D(param1.x,param1.y);
         if(param2 == "role")
         {
            _loc5_ = _physic.createMan(new Rectangle(_loc3_.position.x,_loc3_.position.y,30,30),2,param1.ps,true);
            _loc3_.setLayerIndex(100);
         }
         else
         {
            _loc5_ = _physic.createEnemy(new Rectangle(param1.x,param1.y,30,30),2,param1.type,true);
            _loc3_.setLayerIndex(10);
         }
         var _loc6_:BodyUserData = new BodyUserData();
         _loc6_.entity = _loc3_;
         _loc6_.group = param2;
         _loc5_.userData.data = _loc6_;
         _loc3_.setPhysicsBody(_loc5_);
         GameFrame.juggler.add(_loc3_);
         BattleModelManager.getIns().addEntity(_loc3_,param1.campId);
         _loc3_.onCreateAfter();
         return _loc3_;
      }
      
      protected function addEventListeners() : void
      {
         stage.addEventListener("keyDown",onKeyDown);
         stage.addEventListener("keyUp",onKeyUp);
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc2_:* = null;
         var _loc3_:KeySetVO = null;
         if(_gameFrame)
         {
            _loc4_ = _gameFrame.isPause;
         }
         if(stage && stage.focus != null || _loc4_)
         {
            return;
         }
         if(_player1)
         {
            _loc3_ = _player1.userVo.keyBoard;
            if(_loc3_.indexOf(param1.keyCode))
            {
            }
            _player1.handKey(param1.keyCode,1);
         }
         if(_player2)
         {
            _loc3_ = _player2.userVo.keyBoard;
            if(_loc3_.indexOf(param1.keyCode))
            {
               _player2.handKey(param1.keyCode,1);
            }
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = false;
         if(_gameFrame)
         {
            _loc2_ = _gameFrame.isPause;
         }
         if(_loc2_ == true)
         {
            return;
         }
         _player1.handKey(param1.keyCode,0);
         if(_player2)
         {
            _player2.handKey(param1.keyCode,0);
         }
      }
      
      private function createDebugWindow() : void
      {
         var pwidth:int;
         var v:VBox;
         var h:HBox;
         var c:CheckBox;
         var dp21:CheckBox;
         var dp22:CheckBox;
         var killMy:PushButton;
         var kill:PushButton;
         var pauseBtn:PushButton;
         var backBtn:PushButton;
         if(GameData.uid == 682337385 || GameData.uid == 1110671826 || GameData.uid == 99181269 || GameData.uid == 2277315620 || GameData.uid == 3930679497)
         {
            pwidth = 440;
            _debugWin = new DebugWindow(GameFrame.stage,940 - pwidth,0,"" + _levInfo.name + ",id=" + _levInfo.id);
            _debugWin.hasMinimizeButton = true;
            _debugWin.width = pwidth;
            _debugWin.height = 220;
            _debugWin.minimized = true;
            if(this._levInfo.id == 2088 || this._levInfo.id == 2111 || this._levInfo.id == 2110)
            {
               ApplicationFacade.getInstance().registerMediator(new DebugWindowMediator(_debugWin));
            }
            v = new VBox(_debugWin);
            h = new HBox(v);
            c = new CheckBox(h,0,4,"线条",function():void
            {
               if(c.selected)
               {
                  _physic.createDebug();
               }
               else
               {
                  _physic.removeDebug();
               }
               stage.focus = null;
            });
            if(GameData.uid == 100 && false)
            {
               c.selected = true;
               _physic.createDebug();
            }
            dp21 = new CheckBox(h,0,4,"log2",function():void
            {
               SimpleTextLog.Close = !dp21.selected;
               stage.focus = null;
            });
            dp21.selected = !SimpleTextLog.Close;
            dp22 = new CheckBox(h,0,4,"内存",function():void
            {
               var _loc1_:Stats = stage.getChildByName("stats") as Stats;
               if(_loc1_)
               {
                  if(dp22.selected)
                  {
                     stage.removeChild(_loc1_);
                  }
               }
               else
               {
                  _loc1_ = new Stats();
                  _loc1_.name = "stats";
                  _loc1_.x = stage.stageWidth - 100;
                  _loc1_.y = stage.stageHeight - 100;
                  stage.addChild(_loc1_);
               }
               stage.focus = null;
            });
            h = new HBox(v);
            killMy = new PushButton(h,0,0,"自杀",onTestkillMySelft);
            kill = new PushButton(h,0,0,"击败",onTestkill);
            killMy.width /= 2;
            kill.width /= 2;
            pauseBtn = new PushButton(h,0,0,"暂停",onPauseClick);
            pauseBtn.width /= 2;
            backBtn = new PushButton(h,0,0,"退出",onBackClick);
            backBtn.width /= 2;
            backBtn = new PushButton(h,0,0,"去boss关",onGobossClick);
         }
      }
      
      private function onTestkill(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BoatEntity = null;
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2().concat();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = BoatEntity(_loc3_[_loc4_]);
            if(_loc2_ && _loc2_ is E3392 == false && _loc2_.userVo)
            {
               _loc2_.goToDieNoKillBySelf();
            }
            _loc4_++;
         }
         if(this.stage)
         {
            this.stage.focus = null;
         }
      }
      
      private function onTestkillMySelft(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BoatEntity = null;
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1().concat();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = BoatEntity(_loc3_[_loc4_]);
            if(_loc2_ && _loc2_ is E3392 == false && _loc2_.userVo)
            {
               _loc2_.goToDieNoKillBySelf();
            }
            _loc4_++;
         }
         this.stage.focus = null;
      }
      
      private function onPauseClick(param1:MouseEvent) : void
      {
         if(!GameFrame.getCurrentFrame().isPause)
         {
            ApplicationFacade.getInstance().sendNotification("cmdPauseResumeGame",1);
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("cmdPauseResumeGame",0);
         }
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",1004,null);
         var _loc2_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         ApplicationFacade.getInstance().sendNotification("UPDATE_LIGHT_FIGHT");
      }
      
      private function onGobossClick(param1:MouseEvent) : void
      {
         var _loc2_:CombineConfigVO = BattleModelManager.getIns().getCombine();
         ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",_loc2_.BossDungeonID,null);
      }
      
      override public function destroy() : void
      {
         onSuperDestroy();
         _camera.destroy();
         _physic = null;
         _camera = null;
         if(_player1)
         {
            _player1 = null;
         }
         if(this._debugWin)
         {
            this._debugWin.destroy();
         }
         this._debugWin = null;
         ApplicationFacade.getInstance().removeMediator("DebugWindowMediator");
         if(_weather)
         {
            _weather.destory();
            _weather = null;
         }
         super.destroy();
      }
   }
}

