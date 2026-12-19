package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import models.managers.UserModelManager;
   import models.managers.WantedWeatherManamger;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.WeatherTrigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.NpcEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class TownBattleMap extends BattleMap
   {
      
      private var _isNight:Boolean;
      
      private var weatherInt:int;
      
      private var _weatherDay:Object;
      
      private var _weatherIntByItem:int = -1;
      
      private var _checktopbarInter:int;
      
      private var _shipManOffset:Vector2D;
      
      private var _shipMan:NpcEntity;
      
      private var _ship:Entity;
      
      private var _birthPoint:Point;
      
      public function TownBattleMap()
      {
         super();
      }
      
      public function get weatherDay() : Object
      {
         return _weatherDay;
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 65 || param1.keyCode == 68 || param1.keyCode == 87 || param1.keyCode == 83 || param1.keyCode == 37 || param1.keyCode == 39 || param1.keyCode == 38 || param1.keyCode == 40 || param1.keyCode == 75 || param1.keyCode == 98)
         {
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         super.onKeyUp(param1);
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         _isNight = _levInfo.night;
         _map.setNightItems(_isNight);
         var _loc4_:Timer = new Timer(checkDayNight,30000,0);
         GameFrame.juggler.add(_loc4_);
         checkDayNight();
         _checktopbarInter = setInterval(checktopBar,100);
         ApplicationFacade.getInstance().sendNotification("cmdMutilplayerOperation",{
            "mapId":_levInfo.id,
            "pos":{
               "x":_player1.position.x + 900 * Math.random(),
               "y":_player1.position.y
            },
            "op":0
         });
         var _loc2_:NpcEntity = BattleModelManager.getIns().getNpcEntityChars(2085)[0];
         var _loc3_:Entity = _map.getEntityByName("ship");
         if(_loc2_ && _loc3_)
         {
            this._shipManOffset = new Vector2D(-25,-170);
            this._shipMan = _loc2_;
            this._ship = _loc3_;
         }
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         if(param3 == false && UserModelManager.getIns().isMe(param1) == false)
         {
            param1.x = 100 + 900 * Math.random();
         }
         super.createPlayer1(param1,param2,param3);
      }
      
      override protected function createPlayerByUerVO(param1:UserVO, param2:Boolean) : RoleEntity
      {
         var _loc3_:Vector2D = BattleModelManager.getIns().getCurrPlayerPos();
         trace("0000000000000000000",_loc3_);
         if(_loc3_)
         {
            param1.x = _loc3_.x;
            param1.y = _loc3_.y;
            this._birthPoint = new Point(_loc3_.x,_loc3_.y);
         }
         var _loc4_:RoleEntity = super.createPlayerByUerVO(param1,param2);
         onAddedPlayerAfter(_loc4_);
         return _loc4_;
      }
      
      override protected function createPlayer() : void
      {
         super.createPlayer();
         BattleModelManager.getIns().setCurrPlayerPos(null);
      }
      
      override protected function getBirthPoint() : Point
      {
         if(this._birthPoint)
         {
            return this._birthPoint;
         }
         return super.getBirthPoint();
      }
      
      override protected function onAddedPlayerAfter(param1:RoleEntity) : void
      {
         super.onAddedPlayerAfter(param1);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            param1.enableClick(true);
         }
         if(param1.userVo.isTown)
         {
            param1.enableClick(true);
         }
      }
      
      override public function onHidePlayer() : void
      {
         super.onHidePlayer();
      }
      
      override public function onShowPlayer() : void
      {
         super.onShowPlayer();
      }
      
      private function checktopBar() : void
      {
         if(ApplicationFacade.getInstance().hasMediator("TopBarMediator"))
         {
            if(BattleModelManager.getIns().InMapNextFunctionString != "")
            {
               switch(BattleModelManager.getIns().InMapNextFunctionString)
               {
                  case "CMD_CREATE_ARENA":
                     ApplicationFacade.getInstance().sendNotification("CMD_CREATE_ARENA",1);
                     break;
                  case "CMD_CREATE_UNION_BOSS":
                     ApplicationFacade.getInstance().sendNotification("CMD_CREATE_UNION_BOSS",1);
                     break;
                  case "CMD_CREATE_PET_PK":
                     ApplicationFacade.getInstance().sendNotification("CMD_CREATE_PET_PK");
                     break;
                  case "soulMap":
                     ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"soulMap");
                     break;
                  case "tiShenTuJian":
                     ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"tiShenTuJian");
               }
            }
            BattleModelManager.getIns().InMapNextFunctionString = "";
            clearInterval(_checktopbarInter);
         }
      }
      
      private function createWeather() : void
      {
         var _loc1_:Date = new Date();
         _loc1_.time = UserModelManager.getIns().serverTime;
         weatherInt = WantedWeatherManamger.getIns().getWeatherInt(_loc1_);
         if(_weatherIntByItem != -1)
         {
            weatherInt = _weatherIntByItem;
         }
         if(_weather && _weather.properties.properties.type == weatherInt)
         {
            if(_weather.deleted == false)
            {
               return;
            }
         }
         if(_weather && _weather.properties.properties.type != weatherInt)
         {
            _weather.destory();
            _weather = null;
         }
         if(weatherInt != 3)
         {
            return;
         }
         _weather = new WeatherTrigger();
         var _loc2_:ObjectVO = new ObjectVO();
         _loc2_.name = "yu";
         _loc2_.properties = new Dictionary();
         if(weatherInt == 3)
         {
            _loc2_.properties.name = "rain";
         }
         _loc2_.properties.speedX = 30;
         _loc2_.properties.time = 3600000;
         _loc2_.properties.total = 100;
         _weather.properties = _loc2_;
         _weather.start();
         tipsprite.addChild(_weather.display);
      }
      
      private function checkDayNight() : void
      {
         var _loc3_:String = null;
         var _loc2_:Boolean = false;
         if(isDeleted)
         {
            return;
         }
         _isNight = _levInfo.night;
         var _loc4_:Date = new Date();
         _loc4_.time = UserModelManager.getIns().serverTime;
         var _loc1_:int = _loc4_.hours % 2;
         if(_loc1_ == 1)
         {
            _loc2_ = true;
         }
         else
         {
            _loc2_ = false;
         }
         if(_isNight != _loc2_)
         {
            _isNight = _loc2_;
            if(_isNight)
            {
               _loc3_ = AssetsURL.getMapURL(_levInfo.mapURL + "_night.swf");
            }
            else
            {
               _loc3_ = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
            }
            AssetManager.getIns().loadAsset(_loc3_,"swf",onAssetLoadC);
            _levInfo.night = _isNight;
            _map.setNightItems(_isNight);
         }
         createWeather();
         _weatherDay = {
            "weather":weatherInt,
            "day":_loc2_
         };
         ApplicationFacade.getInstance().sendNotification("nfWeatherDay",_weatherDay);
      }
      
      private function onAssetLoadC(... rest) : void
      {
         if(isDeleted)
         {
            return;
         }
         var _loc2_:AssetItem = rest[0];
         createMap2(_loc2_);
      }
      
      private function createMap2(param1:AssetItem) : void
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_.type == "image")
            {
               _loc2_.change(param1);
            }
            _loc3_++;
         }
      }
      
      override public function ChangeWeather(param1:Object) : void
      {
         _weatherIntByItem = param1.weather;
         createWeather();
      }
      
      override public function destroy() : void
      {
         var _loc1_:Vector2D = null;
         if(this.player1)
         {
            _loc1_ = this.player1.position.clone();
            _loc1_.y -= 60;
            BattleModelManager.getIns().setCurrPlayerPos(_loc1_);
         }
         ManResourceManager.getIns().destroy2();
         ApplicationFacade.getInstance().sendNotification("cmdMutilplayerOperation",{
            "mapId":_levInfo.id,
            "op":3
         });
         super.destroy();
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         super.onEnter(param1);
         if(isDeleted)
         {
            return;
         }
         if(this._shipMan && this._ship)
         {
            _loc2_ = this._shipMan.position;
            if(!_loc2_)
            {
               _loc2_ = new Vector2D();
            }
            _loc2_.setXY(this._ship.position.x + this._shipManOffset.x,this._ship.position.y + this._shipManOffset.y);
            this._shipMan.position = _loc2_;
         }
      }
      
      override public function onClickNpc() : void
      {
         GameFrame._ins.isPause;
      }
      
      override public function resume() : void
      {
         super.resume();
         if(_player1)
         {
            _player1.keyboard.reset();
            _player1.keyControl.reset();
         }
         if(_player2)
         {
            _player2.keyboard.reset();
            _player2.keyControl.reset();
         }
      }
   }
}

