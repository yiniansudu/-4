package viewers.container.map
{
   import com.game.engine.nape.WaterBody;
   import com.game.engine.tile.model.ObjectLayerVO;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.tile.utils.Tile;
   import com.game.engine.tile.utils.Tileset;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.GameData;
   import models.vo.BodyUserData;
   import models.vo.MonsterBirthTileVO;
   import models.vo.MonsterBirthVO;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.component.Bridge;
   import viewers.component.CreateMonsterTrigger;
   import viewers.component.Roper;
   import viewers.component.Trigger;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.others.AreaTrigger100004;
   import viewers.entitys.others.BattleExitGateway;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.others.CheckBirthDead;
   import viewers.entitys.others.CheckMonsterDead;
   import viewers.entitys.others.DYLuoPanItemEntity;
   import viewers.entitys.others.DayNightEntity;
   import viewers.entitys.others.DeadEntity;
   import viewers.entitys.others.DeleteBgItemTrigger;
   import viewers.entitys.others.DeleteTrigger;
   import viewers.entitys.others.DestroyItemEntity;
   import viewers.entitys.others.DialogTrigger;
   import viewers.entitys.others.DragonItemEntity;
   import viewers.entitys.others.EdgeEntity;
   import viewers.entitys.others.EnterAddBuffEntity;
   import viewers.entitys.others.FactoryEntity;
   import viewers.entitys.others.Ghost;
   import viewers.entitys.others.HuiShouSwitch1;
   import viewers.entitys.others.HuoDui1;
   import viewers.entitys.others.Hurt1022Entity;
   import viewers.entitys.others.Hurt2Entity;
   import viewers.entitys.others.HurtEntity;
   import viewers.entitys.others.HurtIce2Entity;
   import viewers.entitys.others.HurtIceEntity;
   import viewers.entitys.others.IceEntity;
   import viewers.entitys.others.ImageEntity;
   import viewers.entitys.others.InDeletedItemEntity;
   import viewers.entitys.others.JITrigger;
   import viewers.entitys.others.JiuZhi1;
   import viewers.entitys.others.LianHua;
   import viewers.entitys.others.LightEntity;
   import viewers.entitys.others.LoopFloorItemEntity;
   import viewers.entitys.others.MoveEntity;
   import viewers.entitys.others.PlatformEntity;
   import viewers.entitys.others.PlatformHurtEntity;
   import viewers.entitys.others.QixingJZItemEntity;
   import viewers.entitys.others.QixingZhongItemEntity;
   import viewers.entitys.others.ShiTouShe;
   import viewers.entitys.others.ShipEntity;
   import viewers.entitys.others.StagePortTrigger;
   import viewers.entitys.others.TransferEntity;
   import viewers.entitys.others.VelocityTrigger;
   import viewers.entitys.others.VisibleBgItemTrigger;
   import viewers.entitys.others.WaterIceEntity;
   import viewers.entitys.others.WaterZhuZiEntity;
   import viewers.entitys.others.WindEntity;
   import viewers.entitys.prefabs.Busiquan;
   import viewers.entitys.prefabs.LookAt;
   import viewers.entitys.prefabs.PivotRotation;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.TriggerMapBarrierAlpha;
   import viewers.entitys.prefabs.WActive;
   import viewers.entitys.prefabs.WBattleItem;
   import viewers.entitys.prefabs.WCheckMonsterBirth;
   import viewers.entitys.prefabs.WCheckRoleDead;
   import viewers.entitys.prefabs.WEmitEvent;
   import viewers.entitys.prefabs.WEnterAddBuffEntity;
   import viewers.entitys.prefabs.WFixedSceenItem;
   import viewers.entitys.prefabs.WFloor;
   import viewers.entitys.prefabs.WGround;
   import viewers.entitys.prefabs.WHurtEntity;
   import viewers.entitys.prefabs.WMoveEntity;
   import viewers.entitys.prefabs.WMoveItem;
   import viewers.entitys.prefabs.WStagePortTrigger;
   import viewers.entitys.prefabs.WTransfer;
   import viewers.entitys.prefabs.WTrigger;
   import viewers.entitys.prefabs.WWindEntity;
   import viewers.entitys.prefabs.others.CatchSpriteOutTrigger;
   import viewers.entitys.prefabs.others.CatchSpriteTrigger;
   import viewers.entitys.prefabs.others.LuofengguTriggerSkill;
   import viewers.entitys.prefabs.others.LuofengguWall;
   import viewers.entitys.prefabs.others.SummerGameTrigger;
   import viewers.entitys.prefabs.others.SummerItemEntity;
   import viewers.entitys.prefabs.others.TongmingFuban;
   import viewers.entitys.prefabs.others.WanshengluTransfer;
   import viewers.entitys.prefabs.others.WanshengluTrigger;
   import viewers.entitys.triggers.CheckBattleItemDead;
   
   public class ObjectLayerContainer extends TMXLayer
   {
      
      private var _layerVO:ObjectLayerVO;
      
      private var _monsterBirths:Vector.<MonsterBirthVO> = new Vector.<MonsterBirthVO>();
      
      private var _triggers:Vector.<Trigger> = new Vector.<Trigger>();
      
      private var _otherTriggers:Array = [];
      
      private var _jiTriggers:Vector.<Trigger> = new Vector.<Trigger>();
      
      private var _gateways:Vector.<Trigger> = new Vector.<Trigger>();
      
      private var _items:Vector.<Entity> = new Vector.<Entity>();
      
      private var _allItems:Vector.<Entity> = new Vector.<Entity>();
      
      private var _camps:Dictionary = new Dictionary();
      
      private var _ropeItems:Vector.<Entity> = new Vector.<Entity>();
      
      public var createByMap0:Array = [];
      
      private var _weather:WeatherTrigger;
      
      private var _waters:Vector.<WaterBody> = new Vector.<WaterBody>();
      
      public function ObjectLayerContainer()
      {
         _camps[0] = [];
         _camps[1] = [];
         _camps[2] = [];
         _camps[3] = [];
         super();
      }
      
      public function get waters() : Vector.<WaterBody>
      {
         return _waters;
      }
      
      public function get weather() : WeatherTrigger
      {
         return _weather;
      }
      
      public function get jiTriggers() : Vector.<Trigger>
      {
         return _jiTriggers;
      }
      
      public function get ropeItems() : Vector.<Entity>
      {
         return _ropeItems;
      }
      
      public function get camps() : Dictionary
      {
         return _camps;
      }
      
      public function get items() : Vector.<Entity>
      {
         return _items;
      }
      
      public function get allItems() : Vector.<Entity>
      {
         return _allItems;
      }
      
      public function get gateways() : Vector.<Trigger>
      {
         return _gateways;
      }
      
      public function get monsterBirths() : Vector.<MonsterBirthVO>
      {
         return _monsterBirths;
      }
      
      public function get layerVO() : ObjectLayerVO
      {
         return _layerVO;
      }
      
      public function get triggers() : Vector.<Trigger>
      {
         return _triggers;
      }
      
      override public function initXML(param1:XML, param2:String, param3:String = "", param4:* = null) : void
      {
         super.initXML(param1,param2,param3,param4);
         _layerVO = param4;
      }
      
      override public function drawTileset(param1:Vector.<Tileset>) : void
      {
         var _loc13_:ObjectVO = null;
         var _loc8_:int = 0;
         var _loc14_:* = undefined;
         var _loc4_:Class = null;
         var _loc7_:MonsterBirthVO = null;
         var _loc11_:Roper = null;
         var _loc10_:Bridge = null;
         var _loc15_:WaterBody = null;
         var _loc3_:Body = null;
         var _loc16_:BodyUserData = null;
         var _loc5_:Dictionary = null;
         var _loc12_:Material = null;
         var _loc9_:Rectangle = null;
         var _loc2_:Body = null;
         _loc16_ = null;
         var _loc6_:WTrigger = null;
         _loc4_ = null;
         CreateMonsterTrigger;
         BattleExitGateway;
         HorseEntity;
         BattleItemEntity;
         ShipEntity;
         WaterIceEntity;
         WaterZhuZiEntity;
         MoveEntity;
         EdgeEntity;
         JITrigger;
         VelocityTrigger;
         DeleteTrigger;
         MonsterBirthVO;
         DeadEntity;
         HurtEntity;
         HurtIceEntity;
         HurtIce2Entity;
         Hurt2Entity;
         FactoryEntity;
         Hurt1022Entity;
         DestroyItemEntity;
         DialogTrigger;
         PlatformEntity;
         PlatformHurtEntity;
         DYLuoPanItemEntity;
         QixingJZItemEntity;
         QixingZhongItemEntity;
         IceEntity;
         WindEntity;
         StagePortTrigger;
         DayNightEntity;
         LightEntity;
         DragonItemEntity;
         InDeletedItemEntity;
         EnterAddBuffEntity;
         ImageEntity;
         CheckBattleItemDead;
         DeleteBgItemTrigger;
         TransferEntity;
         VisibleBgItemTrigger;
         AreaTrigger100004;
         JiuZhi1;
         HuiShouSwitch1;
         LianHua;
         Busiquan;
         ShiTouShe;
         Ghost;
         PivotRotation;
         LoopFloorItemEntity;
         HuoDui1;
         _loc8_ = 0;
         while(_loc8_ < _layerVO.objects.length)
         {
            _loc13_ = _layerVO.objects[_loc8_];
            if(!_loc13_.properties.hasOwnProperty("screen"))
            {
               if(_loc13_.properties.hasOwnProperty("width"))
               {
                  _loc13_.width = _loc13_.properties.width;
               }
               if(_loc13_.properties.hasOwnProperty("height"))
               {
                  _loc13_.height = _loc13_.properties.height;
               }
               if(_loc13_.type == "viewers.component.CreateMonsterTrigger")
               {
                  if(_loc13_.properties.hasOwnProperty("ctype"))
                  {
                     _loc4_ = getDefinitionByName(_loc13_.properties.ctype) as Class;
                  }
                  else
                  {
                     _loc4_ = getDefinitionByName(_loc13_.type) as Class;
                  }
                  _loc14_ = new _loc4_();
                  _loc14_.position = new Vector2D(_loc13_.x,_loc13_.y);
                  _loc14_.name = _loc13_.name;
                  addChild(_loc14_.display);
                  _loc14_.properties = _loc13_;
                  _loc14_.draw();
                  _triggers.push(_loc14_);
               }
               else if(_loc13_.type == "viewers.entitys.others.JITrigger")
               {
                  if(_loc13_.properties.hasOwnProperty("ctype"))
                  {
                     _loc4_ = getDefinitionByName(_loc13_.properties.ctype) as Class;
                  }
                  else
                  {
                     _loc4_ = getDefinitionByName(_loc13_.type) as Class;
                  }
                  _loc14_ = new _loc4_();
                  _loc14_.position = new Vector2D(_loc13_.x,_loc13_.y);
                  _loc14_.name = _loc13_.name;
                  addChild(_loc14_.display);
                  _loc14_.properties = _loc13_;
                  _loc14_.draw();
                  _jiTriggers.push(_loc14_);
               }
               else if(_loc13_.type == "viewers.entitys.others.BattleExitGateway")
               {
                  _loc4_ = getDefinitionByName(_loc13_.type) as Class;
                  _loc14_ = new _loc4_();
                  _loc14_.position = new Vector2D(_loc13_.x + _loc13_.width / 2,_loc13_.y + _loc13_.height);
                  _loc14_.name = _loc13_.name;
                  addChild(_loc14_.display);
                  _loc14_.properties = _loc13_;
                  _gateways.push(_loc14_);
                  _loc14_.draw();
                  if(_loc13_.properties.addChildManTop)
                  {
                     try
                     {
                        BattleMap.Ins.addChildManTop(_loc14_.display);
                     }
                     catch(error:Error)
                     {
                     }
                  }
               }
               else if(_loc13_.type == "viewers.entitys.horses.HorseEntity")
               {
                  _loc4_ = getDefinitionByName(_loc13_.type) as Class;
                  _loc14_ = new _loc4_();
                  _loc14_.position = new Vector2D(_loc13_.x + _loc13_.width / 2,_loc13_.y + _loc13_.height);
                  _loc14_.name = _loc13_.name;
                  addChild(_loc14_.display);
                  _loc14_.properties = _loc13_;
                  _loc14_.draw();
                  _items.push(_loc14_);
                  _allItems.push(_loc14_);
               }
               else if(_loc13_.type == "viewers.component.Trigger")
               {
                  if(_loc13_.properties.hasOwnProperty("type"))
                  {
                     _loc13_.type = _loc13_.properties.type;
                     drawTrigger(_loc13_);
                  }
               }
               else if(_loc13_.type == "models.vo.MonsterBirthVO")
               {
                  _loc7_ = new MonsterBirthVO();
                  _loc7_.buildFromObject(_loc13_.cloneToObject());
                  _loc7_.x1 = _loc7_.x;
                  _loc7_.properties = _loc13_.properties;
                  _loc7_.total = _loc7_.properties.total;
                  _loc7_.lifeTotal = _loc7_.total;
                  _loc7_.total1 = _loc7_.total;
                  _loc7_.tile = gettile(param1,_loc7_.gid - 1);
                  _loc7_.id = _loc13_.properties.id;
                  _loc7_.createAfterPoint = _loc13_.properties.createAfterPoint;
                  _loc7_.createAfterPoint1 = _loc13_.properties.createAfterPoint;
                  _loc7_.createAfterPointDealAll = _loc13_.properties.createAfterPointDealAll;
                  _loc7_.createAfterPointDealAll1 = _loc13_.properties.createAfterPointDealAll;
                  _loc7_.createAfterAllPointDead1 = _loc13_.properties.createAfterAllPointDead;
                  _loc7_.createAfterTime = _loc13_.properties.createAfterTime;
                  _loc7_.path = _loc13_.properties.path;
                  if(_loc13_.properties.hasOwnProperty("wave"))
                  {
                     _loc7_.wave = _loc13_.properties.wave;
                  }
                  else
                  {
                     _loc7_.wave = -1;
                  }
                  _loc7_.scaleX = 1;
                  if(_loc13_.properties.hasOwnProperty("scaleX"))
                  {
                     _loc7_.scaleX = _loc13_.properties.scaleX;
                  }
                  if(_loc13_.properties.hasOwnProperty("isIncludeSummon"))
                  {
                     _loc7_.lifeTotal *= 2;
                  }
                  _monsterBirths.push(_loc7_);
               }
               else if(_loc13_.type == "viewers.component.Roper")
               {
                  _loc11_ = new Roper();
                  _loc11_.properties = _loc13_;
                  _loc11_.draw();
                  _ropeItems.push(_loc11_);
                  addChild(_loc11_.display);
               }
               else if(_loc13_.type == "viewers.component.Bridge")
               {
                  _loc10_ = new Bridge();
                  _loc10_.properties = _loc13_;
                  _loc10_.draw();
                  addChild(_loc10_.display);
                  allItems.push(_loc10_);
               }
               else if(_loc13_.type == "com.game.engine.nape.WaterBody")
               {
                  _loc15_ = Physics.Ins.createWater(_loc13_.x + _loc13_.width / 2,_loc13_.y + _loc13_.height / 2,_loc13_.width,_loc13_.height,_loc13_.properties.density,_loc13_.properties.viscosity,_loc13_.properties.gravity || 100);
                  _loc15_.objectVo = _loc13_;
                  _loc3_ = _loc15_.getBody();
                  if(_loc13_.properties.hasOwnProperty("collideMan") && _loc13_.properties.collideMan == "0")
                  {
                     _loc3_.shapes.at(0).filter.fluidMask = -4;
                  }
                  else if(_loc13_.properties.hasOwnProperty("collideMan") && _loc13_.properties.collideMan == "2")
                  {
                     _loc3_.shapes.at(0).filter.fluidMask = ~0x80;
                  }
                  _loc16_ = new BodyUserData();
                  _loc16_.data = _loc13_;
                  _loc3_.userData.data = _loc16_;
                  this._waters.push(_loc15_);
               }
               else if(_loc13_.type == "viewers.component.WeatherTrigger")
               {
                  _weather = new WeatherTrigger();
                  _weather.properties = _loc13_;
               }
               else if(_loc13_.type == "Gound" || _loc13_.type == "Ground")
               {
                  _loc5_ = _loc13_.properties;
                  if(_loc5_.hasOwnProperty("material"))
                  {
                     _loc12_ = new Material();
                     _loc12_.elasticity = _loc5_.material.elasticity;
                     _loc12_.density = _loc5_.material.density;
                     _loc12_.dynamicFriction = _loc5_.material.dynamicFriction;
                     _loc12_.rollingFriction = _loc5_.material.rollingFriction;
                     _loc12_.staticFriction = _loc5_.material.staticFriction;
                  }
                  if(_loc5_.shapeType != "Circle")
                  {
                     _loc9_ = new Rectangle(_loc13_.x + _loc13_.width / 2,_loc13_.y + _loc13_.height / 2,_loc13_.width,_loc13_.height);
                     _loc2_ = Physics.Ins.createBox(_loc9_);
                     _loc2_.type = BodyType.STATIC;
                     _loc2_.userData;
                     _loc16_ = new BodyUserData();
                     _loc2_.userData.data = _loc16_;
                  }
               }
               else if(_loc13_.type == "viewers.entitys.others.ImageEntity")
               {
                  _loc4_ = getDefinitionByName(_loc13_.type) as Class;
                  _loc14_ = new _loc4_();
                  _loc14_.position = new Vector2D(_loc13_.x + _loc13_.width / 2,_loc13_.y + _loc13_.height);
                  _loc14_.name = _loc13_.name;
                  addChild(_loc14_.display);
                  if(_loc13_.properties.hasOwnProperty("addChildFrontLayer"))
                  {
                     BattleMap.Ins.addChildFrontLayer(_loc14_.display);
                  }
                  if(_loc13_.properties.hasOwnProperty("addChildManLayer"))
                  {
                     BattleMap.Ins.manContainer.addChild(_loc14_.display);
                  }
                  _loc14_.properties = _loc13_;
                  _loc14_.draw();
                  _items.push(_loc14_);
                  _allItems.push(_loc14_);
               }
               else if(_loc13_.type == "Prefab")
               {
                  _loc14_ = Prefab.Build(this,_loc13_);
                  _allItems.push(_loc14_);
               }
               else if(_loc13_.type == "Trigger")
               {
                  TriggerMapBarrierAlpha;
                  WMoveItem;
                  WEmitEvent;
                  LookAt;
                  WTransfer;
                  WActive;
                  WFloor;
                  WGround;
                  PivotRotation;
                  WMoveEntity;
                  TongmingFuban;
                  WanshengluTrigger;
                  WanshengluTransfer;
                  WBattleItem;
                  WHurtEntity;
                  LuofengguWall;
                  LuofengguTriggerSkill;
                  WStagePortTrigger;
                  WEnterAddBuffEntity;
                  WWindEntity;
                  WFixedSceenItem;
                  WCheckRoleDead;
                  CatchSpriteTrigger;
                  CatchSpriteOutTrigger;
                  SummerItemEntity;
                  SummerGameTrigger;
                  WCheckMonsterBirth;
                  if(_loc13_.properties.script)
                  {
                     _loc4_ = getDefinitionByName(_loc13_.properties.script) as Class;
                     _loc6_ = new _loc4_(_loc13_);
                  }
                  else
                  {
                     _loc6_ = new WTrigger(_loc13_);
                  }
                  if(_loc6_.display)
                  {
                     _loc6_.display.x = _loc13_.x + _loc13_.width / 2;
                     _loc6_.display.y = _loc13_.y + _loc13_.height;
                     this.addChild(_loc6_.display);
                     if(_loc13_.properties.addChildManTop)
                     {
                        try
                        {
                           BattleMap.Ins.addChildManTop(_loc6_.display);
                        }
                        catch(error:Error)
                        {
                        }
                     }
                  }
                  _loc6_.onCreateAfter();
                  Prefab.add(_loc6_);
               }
               if(_loc14_ is CreateMonsterTrigger)
               {
               }
            }
            _loc8_++;
         }
      }
      
      public function drawTrigger(param1:ObjectVO) : *
      {
         var _loc3_:* = undefined;
         var _loc2_:Class = null;
         if(param1.properties.hasOwnProperty("createByMap"))
         {
            if(param1.properties.createByMap == 0)
            {
               createByMap0.push(param1);
               return;
            }
         }
         if(param1.type == "viewers.entitys.others.JITrigger")
         {
            if(param1.properties.hasOwnProperty("ctype"))
            {
               _loc2_ = getDefinitionByName(param1.properties.ctype) as Class;
            }
            else
            {
               _loc2_ = getDefinitionByName(param1.type) as Class;
            }
            _loc3_ = new _loc2_();
            _loc3_.position = new Vector2D(param1.x,param1.y);
            _loc3_.name = param1.name;
            addChild(_loc3_.display);
            _loc3_.properties = param1;
            _loc3_.draw();
            _jiTriggers.push(_loc3_);
            return;
         }
         if(param1.type == "viewers.component.CreateMonsterTrigger")
         {
            if(param1.properties.hasOwnProperty("ctype"))
            {
               _loc2_ = getDefinitionByName(param1.properties.ctype) as Class;
            }
            else
            {
               _loc2_ = getDefinitionByName(param1.type) as Class;
            }
            _loc3_ = new _loc2_();
            _loc3_.position = new Vector2D(param1.x,param1.y);
            _loc3_.name = param1.name;
            addChild(_loc3_.display);
            _loc3_.properties = param1;
            _loc3_.draw();
            _triggers.push(_loc3_);
            return;
         }
         CheckMonsterDead;
         if(param1.type == "viewers.entitys.others.CheckMonsterDead")
         {
            if(param1.properties.hasOwnProperty("ctype"))
            {
               _loc2_ = getDefinitionByName(param1.properties.ctype) as Class;
            }
            else
            {
               _loc2_ = getDefinitionByName(param1.type) as Class;
            }
            _loc3_ = new _loc2_(param1);
            this._otherTriggers.push(_loc3_);
            return;
         }
         if(param1.type == "viewers.entitys.others.CheckBirthDead")
         {
            CheckBirthDead;
            if(param1.properties.hasOwnProperty("ctype"))
            {
               _loc2_ = getDefinitionByName(param1.properties.ctype) as Class;
            }
            else
            {
               _loc2_ = getDefinitionByName(param1.type) as Class;
            }
            _loc3_ = new _loc2_(param1);
            this._otherTriggers.push(_loc3_);
            return;
         }
         if(param1.type == "viewers.entitys.triggers.CheckBattleItemDead")
         {
            CheckBirthDead;
            if(param1.properties.hasOwnProperty("ctype"))
            {
               _loc2_ = getDefinitionByName(param1.properties.ctype) as Class;
            }
            else
            {
               _loc2_ = getDefinitionByName(param1.type) as Class;
            }
            _loc3_ = new _loc2_(param1);
            this._otherTriggers.push(_loc3_);
            return;
         }
         if(param1.properties.hasOwnProperty("type"))
         {
            param1.type = param1.properties.type;
         }
         _loc2_ = getDefinitionByName(param1.type) as Class;
         _loc3_ = new _loc2_();
         if(param1.properties.hasOwnProperty("px") && param1.properties.hasOwnProperty("py"))
         {
            _loc3_.position = new Vector2D(param1.properties.px,param1.properties.py);
         }
         else
         {
            _loc3_.position = new Vector2D(param1.x + param1.width / 2,param1.y + param1.height);
         }
         _loc3_.name = param1.name;
         addChild(_loc3_.display);
         if(param1.properties.addChildManTop)
         {
            try
            {
               BattleMap.Ins.addChildManTop(_loc3_.display);
            }
            catch(error:Error)
            {
            }
         }
         _loc3_.properties = param1;
         _loc3_.draw();
         _items.push(_loc3_);
         _allItems.push(_loc3_);
         if(Trigger(_loc3_).getCampId() == 1)
         {
            _camps[1].push(_loc3_);
         }
         else if(Trigger(_loc3_).getCampId() == 2)
         {
            _camps[2].push(_loc3_);
         }
         else if(Trigger(_loc3_).getCampId() == 3)
         {
            _camps[3].push(_loc3_);
         }
         else
         {
            _camps[0].push(_loc3_);
         }
         return _loc3_;
      }
      
      private function gettile(param1:Vector.<Tileset>, param2:int) : MonsterBirthTileVO
      {
         var _loc8_:int = 0;
         var _loc5_:Tileset = null;
         var _loc4_:Vector.<Tile> = undefined;
         var _loc7_:int = 0;
         var _loc3_:Tile = null;
         var _loc6_:MonsterBirthTileVO = null;
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc5_ = param1[_loc8_];
            _loc4_ = _loc5_.tiles;
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc7_];
               if(_loc3_.id == param2)
               {
                  _loc6_ = new MonsterBirthTileVO();
                  _loc6_.buildFromObject(_loc3_.properties);
                  return _loc6_;
               }
               _loc7_++;
            }
            _loc8_++;
         }
         return null;
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_monsterBirths)
         {
            _monsterBirths.length = 0;
         }
         try
         {
            _loc1_ = 0;
            while(_loc1_ < _triggers.length)
            {
               _triggers[_loc1_].destory();
               _loc1_++;
            }
            _loc2_ = 0;
            while(_loc2_ < _gateways.length)
            {
               _gateways[_loc2_].destory();
               _loc2_++;
            }
         }
         catch(error:Error)
         {
            if(false && GameData.uid == 100)
            {
               throw new Error("v==null");
            }
         }
         _triggers.length = 0;
         _gateways.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _otherTriggers.length)
         {
            _otherTriggers[_loc3_].destroy();
            _loc3_++;
         }
         _otherTriggers.length = 0;
         super.destroy();
      }
   }
}

