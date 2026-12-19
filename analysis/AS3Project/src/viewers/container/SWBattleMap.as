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
   import edit.SkillEdit;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import models.GameData;
   import models.ai.AITree;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.LevelModelManager;
   import models.managers.ManResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.KeySetVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.skywars.BLM3Entity;
   import modules.skywars.NeZha3Entity;
   import modules.skywars.RigidBody;
   import modules.skywars.SWManEntity;
   import modules.skywars.TS3Entity;
   import modules.skywars.WJ3Entity;
   import modules.skywars.WK3Entity;
   import modules.skywars.Ytu3Entity;
   import modules.skywars.ZWJ3Entity;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.PreloadMediator;
   import viewers.component.Cartoon;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   import viewers.container.map.BackGroundContainer;
   import viewers.container.map.FrontGroundContainer;
   import viewers.container.map.Map;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.container.uis.DebugWindow;
   import viewers.container.uis.DebugWindowMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.enemys.*;
   import viewers.entitys.man.sw.E3533;
   import viewers.entitys.man.sw.E3535;
   import viewers.entitys.man.sw.E3536;
   import viewers.entitys.man.sw.E3537;
   import viewers.entitys.man.sw.E3538;
   
   public class SWBattleMap extends BattleMapBase
   {
      
      private var _levInfo:LevelConfigVO;
      
      private var screenWidth:int;
      
      private var screenHeight:Number;
      
      private var _mapAssetItem:AssetItem;
      
      private var _bgContainer:BackGroundContainer;
      
      private var _frontContainer:FrontGroundContainer;
      
      private var _camera:Camera2;
      
      private var _isComplete:Boolean;
      
      private var _cameraData:Object;
      
      private var _currentSpeed:Vector2D = Vector2D.zero;
      
      private var _walkPathAss:AssetItem;
      
      private var _pathData:Object = {};
      
      private var _bodys:Vector.<Body> = new Vector.<Body>();
      
      private var ca2:Class;
      
      private var _top:TopLayerMediator;
      
      private var cartoon:Bitmap;
      
      private var _monsterIndex:int = 10;
      
      private var showCartoon:Boolean;
      
      private var _debugWin:DebugWindow;
      
      public function SWBattleMap()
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
            _levInfo.mapURL = "swtest";
            BattleModelManager.getIns().levelInfo = _levInfo;
         }
         screenWidth = _levInfo.screenWidth;
         _levInfo.height += 100;
         screenHeight = _levInfo.height;
         BattleModelManager.getIns().nowScreen = 1;
      }
      
      override protected function init() : void
      {
         _physic = new Physics(this,0,0);
         _gameFrame = new GameFrame(stage,onEnter);
         stage.scaleMode = "noScale";
         super.init();
         loadPath();
      }
      
      private function loadPath() : void
      {
         var _loc1_:String = AssetsURL.getAssetsUrl("path.swf");
         AssetManager.getIns().loadAsset(_loc1_,"swf",onpath1);
      }
      
      private function onpath1(... rest) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Class = null;
         var _loc6_:MovieClip = null;
         var _loc5_:* = undefined;
         var _loc3_:Number = NaN;
         var _loc8_:int = 0;
         var _loc2_:AssetItem = rest[0];
         _walkPathAss = _loc2_;
         _loc7_ = 1;
         while(_loc7_ <= 3)
         {
            _loc4_ = _walkPathAss.loaderInfo.applicationDomain.getDefinition("p" + _loc7_) as Class;
            _loc6_ = new _loc4_();
            _loc6_.gotoAndStop(1);
            _loc5_ = new Vector.<Vector2D>();
            _loc3_ = getTimer();
            _loc8_ = 0;
            while(_loc8_ < _loc6_.totalFrames)
            {
               _loc6_.gotoAndStop(_loc8_ + 1);
               _loc5_.push(new Vector2D(_loc6_.mc.x,_loc6_.mc.y));
               _loc8_++;
            }
            _pathData["p" + _loc7_] = _loc5_;
            _loc7_++;
         }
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
         var _loc2_:UILayerMediator;
         var _loc4_:*;
         var _loc6_:Vector.<CreateMonsterTrigger>;
         var _loc9_:*;
         var _loc7_:UILayer = null;
         var _loc10_:int = 0;
         var _loc3_:Object = null;
         var _loc8_:String = null;
         var _loc5_:Class = null;
         preCreateBody();
         _loc2_ = ApplicationFacade.getInstance().retrieveMediator("UILayerMediator") as UILayerMediator;
         if(_loc2_)
         {
            _loc7_ = _loc2_.getViewComponent() as UILayer;
            _tipsprite = new Sprite();
            _loc7_.addChild(_tipsprite);
         }
         _bgContainer = new BackGroundContainer();
         _frontContainer = new FrontGroundContainer();
         addChild(_bgContainer);
         addChild(_man2Container);
         addChild(_manContainer);
         addChild(_frontContainer);
         _loc10_ = 0;
         while(_loc10_ < _map.layers.length)
         {
            _bgContainer.add(_map.layers[_loc10_]);
            _frontContainer.add(_map.layers[_loc10_]);
            if(_map.layers[_loc10_].type == "objectgroup" && _map.layers[_loc10_].name == "camera")
            {
               _cameraData = _map.layers[_loc10_].properties;
            }
            _loc10_++;
         }
         for(_loc4_ in _cameraData)
         {
            _loc3_ = JSON.parse(_cameraData[_loc4_]);
            _cameraData[_loc4_] = _loc3_;
         }
         _camera = new Camera2(this,new Rectangle(0,0,940,590),new Rectangle(0,0,screenWidth,screenHeight));
         BattleModelManager.getIns().stagePort = _camera.stagePort;
         BattleModelManager.getIns().viewPort = _camera.viewPort;
         _map.createTerrain();
         createMonsterTrigger();
         createJITrigger();
         _loc6_ = _map.getCreateMonsterTriggers();
         _map.createItems();
         _map.getEnemys();
         createWall();
         _physic.addManFloorCollide();
         BattleModelManager.getIns().calMonsterTotal();
         _gameFrame.start();
         addEventListeners();
         BattleModelManager.getIns().start();
         stage.focus = null;
         GameData.playerIsInTown = false;
         try
         {
            PreloadMediator(ApplicationFacade.getInstance().retrieveMediator("PreloadMediator")).hide();
         }
         catch(error:Error)
         {
         }
         createPlayer();
         ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET);
         BattleModelManager.getIns().lastSearWaMap = _levInfo.id;
         BuffSceneManager.getIns().Start(0);
         if(BattleModelManager.getIns().searWarClearMaps.indexOf(_levInfo.id) != -1)
         {
            for each(_loc9_ in _loc6_)
            {
               _loc9_.destory();
            }
            creteExitGateway();
            _isComplete = true;
         }
         GameFrame.juggler.delayCall(checkmap,3000);
         if(_levInfo.id == 39)
         {
            showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
            if(showCartoon)
            {
               _loc8_ = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
               _loc5_ = _ass.getClass(_loc8_,"c1");
               ca2 = _ass.getClass(_loc8_,"c2");
               new Cartoon(null,[new _loc5_()],true,pausep,resumep);
            }
         }
         createDebugWindow();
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
      
      private function resumep2() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
         ApplicationFacade.getInstance().sendNotification("enterGateway",{
            "battleId":0,
            "down":0,
            "objvo":null
         });
      }
      
      override public function goInNextScreen() : void
      {
         if(_levInfo.id == 39)
         {
         }
         creteExitGateway();
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
         showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
         if(showCartoon && ca2)
         {
            new Cartoon(null,[new ca2()],true,pausep,resumep2);
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("enterGateway",{
               "battleId":0,
               "down":0,
               "objvo":null
            });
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
      
      protected function onClick2(param1:MouseEvent) : void
      {
         cartoon.bitmapData.dispose();
         cartoon.parent.removeChild(cartoon);
         resume();
         if(GameData.stage)
         {
            GameData.stage.removeEventListener("click",onClick2);
         }
         ApplicationFacade.getInstance().sendNotification("enterGateway",{
            "battleId":0,
            "down":0,
            "objvo":null
         });
      }
      
      private function checkmap() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Sprite = null;
         var _loc3_:int = 0;
         var _loc2_:DisplayObject = null;
         if(isComplete || isDeleted)
         {
            return;
         }
         if(_bgContainer)
         {
            _loc4_ = 0;
            while(_loc4_ < _bgContainer.bg1.numChildren)
            {
               _loc1_ = _bgContainer.bg1.getChildAt(_loc4_) as Sprite;
               if(_loc1_)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc1_.numChildren)
                  {
                     _loc2_ = _loc1_.getChildAt(_loc3_);
                     if(_loc2_.localToGlobal(new Point()).x + _loc2_.width < -940)
                     {
                        _loc1_.removeChild(_loc2_);
                        break;
                     }
                     _loc3_++;
                  }
               }
               _loc4_++;
            }
         }
         GameFrame.juggler.delayCall(checkmap,3000);
      }
      
      private function createWall() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Vector2D = Vector2D.zero;
         _loc2_.x = 940 / 2;
         _loc1_ = 940;
         _loc3_ = 10;
         _loc2_.y -= _loc3_ / 2;
         addWall(_loc1_,_loc3_,_loc2_);
         _loc2_.y = 590 + _loc3_ / 2;
         addWall(_loc1_,_loc3_,_loc2_);
         _loc1_ = 10;
         _loc3_ = 590;
         _loc2_.x = -_loc1_ / 2;
         _loc2_.y = _loc3_ / 2;
         addWall(_loc1_,_loc3_,_loc2_);
         _loc2_.x = 940 + _loc1_ / 2;
         addWall(_loc1_,_loc3_,_loc2_);
      }
      
      private function addWall(param1:int, param2:int, param3:Vector2D) : void
      {
         var _loc4_:RigidBody = null;
         _loc4_ = new RigidBody("st",param3);
         _loc4_.addBoxCollider(0,0,param1,param2,new Material(0,0,0,1,0));
         _loc4_.collisionGroup = 2048;
         _loc4_.Awake();
      }
      
      private function createMonsterTrigger() : void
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
            while(_loc4_ < _loc2_.triggers.length)
            {
               _loc3_ = _loc2_.triggers[_loc4_].properties;
               _loc1_ = new Rectangle(_loc3_.x + _loc3_.width / 2,_loc3_.y + _loc3_.height / 2,_loc3_.width,_loc3_.height);
               Entity(_loc2_.triggers[_loc4_]).setPhysicsBody(_map.createMonsterTrigger(_loc1_));
               BattleModelManager.getIns().setMonsterTrigger(1,Entity(_loc2_.triggers[_loc4_]) as CreateMonsterTrigger);
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      private function createJITrigger() : void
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
      
      private function createPlayer() : void
      {
         var _loc1_:UserVO = null;
         UserModelManager.getIns().playerUserVo1.entitieId = UserVO.EID;
         UserModelManager.getIns().playerUserVo1.isUseChildren3 = true;
         UserModelManager.getIns().playerUserVo1.isLastChildren2 = UserModelManager.getIns().playerUserVo1.currentChildern != null;
         UserModelManager.getIns().playerUserVo1.currentChildern = UserModelManager.getIns().playerUserVo1.children2;
         _loc1_ = UserModelManager.getIns().playerUserVo1.currentChildern;
         _loc1_.entitieId = UserModelManager.getIns().playerUserVo1.entitieId;
         _loc1_.x = _levInfo.birthPoint.x;
         _loc1_.y = _levInfo.birthPoint.y;
         _loc1_.experience = UserModelManager.getIns().playerUserVo1.experience;
         if(UserModelManager.getIns().playerUserVo1.equipments && _loc1_.equipments && UserModelManager.getIns().playerUserVo1.equipments.wing)
         {
            _loc1_.equipments.wing = UserModelManager.getIns().playerUserVo1.equipments.wing.clone;
         }
         _loc1_.level = UserModelManager.getIns().playerUserVo1.level;
         createPlayer1(_loc1_,1,false);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            UserModelManager.getIns().playerUserVo2.entitieId = UserVO.EID;
            UserModelManager.getIns().playerUserVo2.isUseChildren3 = true;
            UserModelManager.getIns().playerUserVo2.isLastChildren2 = UserModelManager.getIns().playerUserVo2.currentChildern != null;
            UserModelManager.getIns().playerUserVo2.currentChildern = UserModelManager.getIns().playerUserVo2.children2;
            _loc1_.entitieId = UserModelManager.getIns().playerUserVo2.entitieId;
            _loc1_ = UserModelManager.getIns().playerUserVo2.currentChildern;
            _loc1_.x = _levInfo.birthPoint.x;
            _loc1_.y = _levInfo.birthPoint.y;
            _loc1_.experience = UserModelManager.getIns().playerUserVo2.experience;
            if(UserModelManager.getIns().playerUserVo2.equipments && _loc1_.equipments && UserModelManager.getIns().playerUserVo2.equipments.wing)
            {
               _loc1_.equipments.wing = UserModelManager.getIns().playerUserVo2.equipments.wing.clone;
            }
            _loc1_.level = UserModelManager.getIns().playerUserVo2.level;
            createPlayer1(_loc1_,2,false);
         }
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         super.createPlayer1(param1,param2,param3);
         if(param2 == 1)
         {
            _player1 = createPlayerByUerVO(param1);
         }
         else if(param2 == 2)
         {
            _player2 = createPlayerByUerVO(param1);
         }
      }
      
      private function onEnter(param1:Number) : void
      {
         var _loc4_:Object = null;
         _physic.step();
         checkCollide();
         var _loc2_:Number = 0;
         if(_bgContainer)
         {
            _bgContainer.doAdvanceTime(_currentSpeed);
         }
         for(var _loc3_ in _cameraData)
         {
            _loc4_ = _cameraData[_loc3_];
            if(-_bgContainer.x >= _loc4_.posx - 940 && _loc2_ <= _loc4_.posx)
            {
               _loc2_ = Number(_loc4_.posx);
               _currentSpeed.setXY(_loc4_.spx,_loc4_.spy);
               delete _cameraData[_loc3_];
            }
         }
         if(_frontContainer)
         {
            _frontContainer.advanceTime(param1);
         }
         BattleModelManager.getIns().advanceTime(param1);
         BuffModelManager.getIns().advanceTime(param1);
         BehaviorManager.getIns().advanceTime(param1);
         updateUservo(param1);
      }
      
      protected function updateUservo(param1:Number) : void
      {
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.advanceTime(param1);
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.advanceTime(param1);
         }
      }
      
      protected function createPlayerByUerVO(param1:UserVO) : SWManEntity
      {
         var _loc2_:SWManEntity = null;
         param1.type = "role";
         if(isNaN(param1.entitieId))
         {
            param1.entitieId = UserVO.EID;
         }
         param1.buff_gaiLiArr = new Vector.<BuffVO>();
         param1.buff_gaiLiHurtArr = new Vector.<BuffVO>();
         var _loc3_:Class = SWManEntity;
         if(param1.charID == 2011)
         {
            _loc3_ = WK3Entity;
         }
         else if(param1.charID == 2012)
         {
            _loc3_ = TS3Entity;
         }
         else if(param1.charID == 2013)
         {
            _loc3_ = ZWJ3Entity;
         }
         else if(param1.charID == 2014)
         {
            _loc3_ = WJ3Entity;
         }
         else if(param1.charID == 2015)
         {
            _loc3_ = BLM3Entity;
         }
         else if(param1.charID == 20011)
         {
            _loc3_ = Ytu3Entity;
         }
         else if(param1.charID == 20012)
         {
            _loc3_ = NeZha3Entity;
         }
         _loc2_ = new _loc3_();
         _loc2_.setUserVo(param1,param1.configVo);
         _loc2_.setDirection(param1.scaleX);
         ManResourceManager.getIns().buildResourceByRoleInBattle(param1.userId,param1.charID,param1.equipments,param1,false,false);
         if(_levInfo && _levInfo.isSLC())
         {
            ManResourceManager.getIns().buildResourceByRoleInBattle(-1,param1.charID,null,param1,false,false);
         }
         _loc2_.setAssets(ManResourceManager.getIns().getResourceByRoleId(param1.userId,param1.charID));
         _manContainer.addChild(_loc2_.display);
         _loc2_.position = new Vector2D(param1.x,param1.y);
         var _loc4_:Body = _physic.createManSw(new Rectangle(_loc2_.position.x,_loc2_.position.y,30,60),1,param1.ps,new Vec2(0,-40));
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.entity = _loc2_;
         _loc5_.group = "role";
         _loc5_.gameObject = _loc2_;
         _loc4_.userData.data = _loc5_;
         _loc2_.setPhysicsBody(_loc4_);
         _loc2_.setLayerIndex(100);
         GameFrame.juggler.add(_loc2_);
         BattleModelManager.getIns().addEntity(_loc2_,param1.campId);
         _loc2_.onCreateAfter();
         _loc2_.toIdle();
         return _loc2_;
      }
      
      private function preCreateBody() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Body = null;
         var _loc2_:BodyUserData = null;
         _loc3_ = 0;
         while(_loc3_ < 1)
         {
            _loc1_ = _physic.createCircle2(new Rectangle(999,999,60,60),new Vec2());
            _loc2_ = new BodyUserData();
            _loc1_.userData.data = _loc2_;
            _bodys.push(_loc1_);
            _loc3_++;
         }
      }
      
      protected function createEnemyByUerVO(param1:UserVO) : RoleEntity
      {
         var _loc5_:Class;
         var _loc4_:Rectangle;
         var _loc6_:Body;
         var _loc8_:BodyUserData;
         var _loc7_:int;
         var _loc3_:AITree;
         var _loc2_:RoleEntity = null;
         param1.type = "monster";
         param1.buff_gaiLiArr = new Vector.<BuffVO>();
         param1.buff_gaiLiHurtArr = new Vector.<BuffVO>();
         _loc5_ = SWManEntity;
         _loc4_ = new Rectangle(0,-30,60);
         if(param1.charID == 3535)
         {
            _loc5_ = E3535;
            _loc4_.x = 0;
            _loc4_.y = 0;
         }
         else if(param1.charID == 3533)
         {
            _loc5_ = E3533;
         }
         else if(param1.charID == 3536)
         {
            _loc5_ = E3536;
            _loc4_.x = 0;
            _loc4_.y = 0;
            _loc4_.width = 100;
         }
         else if(param1.charID == 3537)
         {
            _loc5_ = E3537;
            _loc4_.x = 0;
            _loc4_.y = 0;
            _loc4_.width = 100;
         }
         else if(param1.charID == 3538)
         {
            _loc5_ = E3538;
            _loc4_.x = 0;
            _loc4_.y = -50;
            _loc4_.width = 100;
         }
         else if(param1.charID == 3539)
         {
            _loc4_.x = 20;
            _loc4_.y = -100;
            _loc4_.width = 200;
            _loc5_ = E3539;
         }
         else if(param1.configVo.classType > 0)
         {
            try
            {
               _loc5_ = getDefinitionByName("viewers.entitys.man.enemys.E" + param1.configVo.classType) as Class;
            }
            catch(error:Error)
            {
               _loc5_ = SWManEntity;
            }
         }
         _loc2_ = new _loc5_();
         _loc2_.setUserVo(param1,param1.configVo);
         _loc2_.setDirection(param1.scaleX);
         _loc2_.setAssets(ManResourceManager.getIns().getResourceByManId(param1.charID));
         _manContainer.addChild(_loc2_.display);
         _loc2_.setScreen(new Rectangle(0,0,screenWidth,screenHeight));
         _loc2_.position = new Vector2D(param1.x,param1.y);
         _loc6_ = _physic.createCircle2(new Rectangle(_loc2_.position.x,_loc2_.position.y,_loc4_.width,_loc4_.width),new Vec2(_loc4_.x,_loc4_.y));
         _loc8_ = new BodyUserData();
         _loc6_.position = new Vec2(_loc2_.position.x,_loc2_.position.y);
         _loc8_.entity = _loc2_;
         _loc8_.group = "monster";
         _loc8_.gameObject = _loc2_;
         _loc6_.userData.data = _loc8_;
         _loc6_.shapes.at(0).filter.sensorGroup = 128;
         _loc6_.shapes.at(0).filter.collisionGroup = 128;
         _loc6_.shapes.at(0).filter.collisionMask = 0;
         _loc6_.type = BodyType.KINEMATIC;
         _loc2_.setPhysicsBody(_loc6_);
         _loc2_.setLayerIndex(_monsterIndex);
         _loc2_.addHatred(UserModelManager.getIns().playerUserVo1.entitieId,0);
         _loc7_ = param1.configVo.aiId;
         if(param1.configVo.friendlyAiId > 0 && param1.iszhaohuan)
         {
            _loc7_ = param1.configVo.friendlyAiId;
         }
         _loc3_ = BehaviorManager.getIns().createAIByAIid(_loc7_,_loc2_);
         GameFrame.juggler.add(_loc2_);
         BattleModelManager.getIns().addEntity(_loc2_,param1.campId);
         param1.path = 1;
         if(_loc2_ is SWManEntity)
         {
            SWManEntity(_loc2_).setPath(_pathData["p" + param1.path]);
         }
         _loc2_.onCreateAfter();
         _loc2_.toIdle();
         var devNextMonsterIndex:int = int(_monsterIndex + 1);
         _monsterIndex = devNextMonsterIndex;
         if(_monsterIndex > 80)
         {
            _monsterIndex = 10;
         }
         return _loc2_;
      }
      
      protected function addEventListeners() : void
      {
         stage.addEventListener("keyDown",onKeyDown);
         stage.addEventListener("keyUp",onKeyUp);
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:KeySetVO = null;
         if(_player1)
         {
            _loc2_ = _player1.userVo.keyBoard;
            if(_loc2_.indexOf(param1.keyCode))
            {
               _player1.handKey(param1.keyCode,1);
            }
         }
         if(_player2)
         {
            _loc2_ = _player2.userVo.keyBoard;
            if(_loc2_.indexOf(param1.keyCode))
            {
               _player2.handKey(param1.keyCode,1);
            }
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(_player1)
         {
            _player1.handKey(param1.keyCode,0);
         }
         if(_player2)
         {
            _player2.handKey(param1.keyCode,0);
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         param1.x = param2.x;
         param1.y = param2.y;
         param1.scaleX = -1;
         var _loc17_:RoleEntity = createEnemyByUerVO(param1);
         _loc17_.birthId = param3;
         swapManLayerChild();
         return null;
      }
      
      override public function destroy() : void
      {
         var _loc1_:RequestVO = null;
         if(_player1)
         {
            _player1.destory();
            _player1.userVo.parent.currentChildern = null;
            if(_player1.userVo.parent.isLastChildren2)
            {
               _player1.userVo.parent.currentChildern = _player1.userVo.parent.children;
            }
            _player1.userVo.parent.isUseChildren3 = false;
            _player1.userVo.parent.isLastChildren2 = false;
            _player1 = null;
            _loc1_ = new RequestVO("scene.playerThirdHandler.changeProfession",{
               "pNum":1,
               "type":1
            });
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
         }
         if(_player2)
         {
            _player2.destory();
            _player2.userVo.parent.currentChildern = null;
            if(_player2.userVo.parent.isLastChildren2)
            {
               _player2.userVo.parent.currentChildern = _player2.userVo.parent.children;
            }
            _player2.userVo.parent.isUseChildren3 = false;
            _player2.userVo.parent.isLastChildren2 = false;
            _player2 = null;
            _loc1_ = new RequestVO("scene.playerThirdHandler.changeProfession",{
               "pNum":2,
               "type":1
            });
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
         }
         if(this._debugWin)
         {
            this._debugWin.destroy();
         }
         this._debugWin = null;
         ApplicationFacade.getInstance().removeMediator("DebugWindowMediator");
         onSuperDestroy();
         _camera.destroy();
         _physic = null;
         _camera = null;
         ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns().playerUserVo1});
         ApplicationFacade.getInstance().sendNotification("nfSkillMode",{"user":UserModelManager.getIns().playerUserVo2});
         super.destroy();
      }
      
      override public function ChangeProfession(param1:PlayerEntity) : void
      {
         var _loc2_:UserVO = param1.userVo.getRootUservo();
         if(_loc2_.isUseChildren3)
         {
            _loc2_.isLastChildren2 = !_loc2_.isLastChildren2;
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
         var replayBtn:PushButton;
         var pauseBtn:PushButton;
         var backBtn:PushButton;
         var xpBnt:PushButton;
         var skillBtn:PushButton;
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
            replayBtn = new PushButton(h,0,0,"重来",onReplayClick);
            replayBtn.width /= 2;
            pauseBtn = new PushButton(h,0,0,"暂停",onPauseClick);
            pauseBtn.width /= 2;
            backBtn = new PushButton(h,0,0,"退出",onBackClick);
            backBtn.width /= 2;
            h = new HBox(v);
            xpBnt = new PushButton(h,0,0,"无双",onXpClick);
            xpBnt.width /= 2;
            skillBtn = new PushButton(h,0,0,"技能",onSkillClick);
            skillBtn.width /= 2;
            h = new HBox(v);
            h = new HBox(v);
            xpBnt = new PushButton(h,0,0,"攻击",onAttClick);
            xpBnt.width /= 2;
            xpBnt = new PushButton(h,0,0,"防御",onPhydefClick);
            xpBnt.width /= 2;
            xpBnt = new PushButton(h,0,0,"回血",onReHpClick);
            xpBnt.width /= 2;
         }
      }
      
      private function onPhydefClick(param1:MouseEvent) : void
      {
         if(this._player1)
         {
            this._player1.userVo.phyDef += 99999;
            this._player1.userVo.magRes = 1;
            this._player1.userVo.protectedData.setValue("phyDef",this._player1.userVo.phyDef);
            this._player1.userVo.protectedData.setValue("magRes",this._player1.userVo.magRes);
         }
         if(this._player2)
         {
            this._player2.userVo.phyDef += 99999;
            this._player2.userVo.magRes = 1;
            this._player2.userVo.protectedData.setValue("phyDef",this._player2.userVo.phyDef);
            this._player2.userVo.protectedData.setValue("magRes",this._player2.userVo.magRes);
         }
      }
      
      private function onReHpClick(param1:MouseEvent) : void
      {
         if(this._player1)
         {
            this._player1.userVo.reHP += 9999;
            this._player1.userVo.protectedData.setValue("reHP",this._player1.userVo.reHP);
            BuffModelManager.getIns().createBuff([39000501],[],1,player1.userVo);
         }
         if(this._player2)
         {
            this._player2.userVo.reHP += 9999;
            this._player2.userVo.protectedData.setValue("reHP",this._player2.userVo.reHP);
         }
      }
      
      private function onXpClick(param1:MouseEvent) : void
      {
         if(_player1)
         {
            _player1.userVo.xp = CommonConfig.xpMax;
         }
         if(_player2)
         {
            _player2.userVo.xp = CommonConfig.xpMax;
         }
      }
      
      private function onAttClick(param1:MouseEvent) : void
      {
         if(_player1)
         {
            _player1.userVo.atk += 10000;
         }
         if(_player2)
         {
            _player2.userVo.atk += 10000;
         }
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
      
      private function onReplayClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         if(_loc3_.isHide == 1)
         {
            _loc2_ = _loc3_.fromId;
            _loc3_ = LevelModelManager.getIns().getLevelByID(_loc2_);
            if(!_loc3_)
            {
               throw new Error("找不到副本=" + _loc2_);
            }
         }
         if(_loc3_.isPK())
         {
            ApplicationFacade.getInstance().sendNotification("cmdCreatePKBattle",_loc3_.id);
         }
         else if(_loc3_.isPetPk() == false)
         {
            ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",_loc3_.id);
         }
      }
      
      private function onTestkill(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ManEntity = null;
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = ManEntity(_loc3_[_loc4_]);
            if(_loc2_ && _loc2_ is E3392 == false && _loc2_.userVo)
            {
               _loc2_.userVo.setHP(0);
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
         var _loc2_:ManEntity = null;
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = ManEntity(_loc3_[_loc4_]);
            if(_loc2_ && _loc2_ is E3392 == false && _loc2_.userVo)
            {
               _loc2_.userVo.setHP(0);
            }
            _loc4_++;
         }
         this.stage.focus = null;
      }
      
      private function onSkillClick(param1:MouseEvent) : void
      {
         stage.scaleMode = "noScale";
         var _loc2_:SkillEdit = new SkillEdit();
         _loc2_.x = 600;
         _loc2_.setMan(this._player1);
         this._debugWin.skillEdit = _loc2_;
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdGoToTown");
      }
   }
}

