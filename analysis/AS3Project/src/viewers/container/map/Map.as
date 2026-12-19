package viewers.container.map
{
   import com.game.engine.nape.WaterBody;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.tile.utils.TMXTileMap;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getQualifiedClassName;
   import models.configs.CommonConfig;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.MonsterBirthVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.space.Space;
   import utils.CBTypes;
   import utils.Physics;
   import utils.Terrain;
   import viewers.component.CreateMonsterTrigger;
   import viewers.component.Roper;
   import viewers.component.WeatherTrigger;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.others.BattleExitGateway;
   
   public class Map extends TMXTileMap
   {
      
      private var _terrain:Terrain;
      
      private var _space:Space;
      
      private var _mapAssetItem:AssetItem;
      
      public function Map(param1:Space)
      {
         super();
         this._space = param1;
      }
      
      override public function setAssetItem(param1:AssetItem) : void
      {
         this._mapAssetItem = param1;
         super.setAssetItem(param1);
      }
      
      override protected function getObjectLayerClass() : Class
      {
         return ObjectLayerContainer;
      }
      
      override public function startDraw(param1:AssetItem) : void
      {
         var _loc2_:int = 0;
         super.startDraw(param1);
         _loc2_ = 0;
         while(_loc2_ < layers.length)
         {
            _loc2_++;
         }
      }
      
      public function createTerrain() : void
      {
         var _loc9_:int = 0;
         var _loc3_:DisplayObject = null;
         var _loc7_:String = null;
         var _loc10_:Rectangle = null;
         var _loc18_:BitmapData = null;
         var _loc1_:Body = null;
         var _loc14_:BodyUserData = null;
         var _loc19_:int = 0;
         var _loc17_:BitmapData = null;
         var _loc12_:Body = null;
         var _loc2_:BodyUserData = null;
         var _loc13_:int = 0;
         var _loc15_:BitmapData = null;
         var _loc6_:Body = null;
         var _loc16_:BodyUserData = null;
         var _loc11_:Material = null;
         var _loc8_:int = 0;
         _terrain = new Terrain(this._space);
         var _loc5_:Class = _mapAssetItem.loaderInfo.applicationDomain.getDefinition("blocks") as Class;
         var _loc4_:MovieClip = new _loc5_();
         _loc9_ = 0;
         while(_loc9_ < _loc4_.numChildren)
         {
            _loc3_ = _loc4_.getChildAt(_loc9_);
            _loc7_ = getQualifiedClassName(_loc3_);
            if(_loc7_ == "ground" || _loc7_ == "floor")
            {
               _loc10_ = _loc3_.getBounds(_loc4_);
               _terrain.createBox(new Rectangle(_loc3_.transform.matrix.tx,_loc3_.transform.matrix.ty,_loc10_.width,_loc10_.height),_loc7_);
            }
            else if(_loc7_.indexOf("ground2") != -1)
            {
               _loc18_ = new BitmapData(_loc3_.width,_loc3_.height,true,0);
               _loc18_.draw(_loc3_);
               _loc1_ = Physics.Ins.createFromBD(_loc18_,_loc3_.x,_loc3_.y);
               _loc1_.cbTypes.add(CBTypes.groundType);
               _loc14_ = new BodyUserData();
               _loc14_.group = "ground";
               _loc1_.userData.data = _loc14_;
               _loc19_ = 0;
               while(_loc19_ < _loc1_.shapes.length)
               {
                  _loc1_.shapes.at(_loc19_).filter.collisionGroup = 2048;
                  _loc19_++;
               }
            }
            else if(_loc7_.indexOf("floor2") != -1)
            {
               _loc17_ = new BitmapData(_loc3_.width,_loc3_.height,true,0);
               _loc17_.draw(_loc3_);
               _loc12_ = Physics.Ins.createFromBD(_loc17_,_loc3_.x,_loc3_.y);
               _loc12_.cbTypes.add(CBTypes.floorCbType);
               _loc2_ = new BodyUserData();
               _loc2_.group = "floor";
               _loc12_.userData.data = _loc2_;
               _loc13_ = 0;
               while(_loc13_ < _loc12_.shapes.length)
               {
                  _loc13_++;
               }
            }
            else if(_loc7_.indexOf("sand") != -1)
            {
               _loc15_ = new BitmapData(_loc3_.width,_loc3_.height,true,0);
               _loc15_.draw(_loc3_);
               _loc6_ = Physics.Ins.createFromBD(_loc15_,_loc3_.x,_loc3_.y);
               _loc6_.cbTypes.add(CBTypes.groundType);
               _loc16_ = new BodyUserData();
               _loc16_.group = GroupType.SAND;
               _loc16_.data = _loc7_;
               _loc6_.userData.data = _loc16_;
               _loc11_ = Material.ice();
               _loc11_.dynamicFriction = 0;
               _loc11_.staticFriction = 0;
               _loc8_ = 0;
               while(_loc8_ < _loc6_.shapes.length)
               {
                  _loc6_.shapes.at(_loc8_).material = _loc11_;
                  _loc8_++;
               }
            }
            _loc9_++;
         }
         _loc4_ = null;
      }
      
      public function createScreenWall(param1:Number, param2:Number, param3:Number) : Body
      {
         param3 += 600;
         var _loc5_:int = param1;
         var _loc4_:Rectangle = new Rectangle(_loc5_,param3 / 2 - 300,param2,param3);
         return _terrain.createBox(_loc4_,"wall");
      }
      
      public function getCreateMonsterTriggers() : Vector.<CreateMonsterTrigger>
      {
         var _loc11_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:CreateMonsterTrigger = null;
         var _loc9_:int = 0;
         var _loc12_:String = null;
         var _loc5_:Array = null;
         var _loc2_:Array = null;
         _loc7_ = 0;
         var _loc15_:Number = NaN;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:MonsterBirthVO = null;
         var _loc13_:Vector.<CreateMonsterTrigger> = new Vector.<CreateMonsterTrigger>();
         var _loc1_:Vector.<MonsterBirthVO> = new Vector.<MonsterBirthVO>();
         _loc11_ = 0;
         while(_loc11_ < objectLayers.length)
         {
            _loc7_ = 0;
            for(; _loc7_ < ObjectLayerContainer(objectLayers[_loc11_]).triggers.length; _loc7_++)
            {
               _loc3_ = ObjectLayerContainer(objectLayers[_loc11_]).triggers[_loc7_] as CreateMonsterTrigger;
               if(_loc3_ && _loc3_.properties)
               {
                  if(_loc3_.properties.properties.hasOwnProperty("needRoleLevel"))
                  {
                     if(UserModelManager.getIns().playerUserVo1.level < int(_loc3_.properties.properties.needRoleLevel))
                     {
                        continue;
                     }
                  }
                  if(_loc3_.properties.properties.hasOwnProperty("point"))
                  {
                     _loc3_.monsterBirths = getMonsterBirths(_loc3_.properties.properties.point);
                     if(_loc3_.monsterBirths)
                     {
                        _loc9_ = 0;
                        while(_loc9_ < _loc3_.monsterBirths.length)
                        {
                           _loc1_.push(_loc3_.monsterBirths[_loc9_]);
                           _loc9_++;
                        }
                     }
                  }
                  else if(_loc3_.properties.properties.hasOwnProperty("randomPoint"))
                  {
                     _loc12_ = _loc3_.properties.properties.randomPoint;
                     _loc5_ = _loc12_.split(",");
                     _loc12_ = _loc5_[int(_loc5_.length * BattleModelManager.getIns().getRandom())];
                     _loc3_.monsterBirths = getMonsterBirths(_loc12_);
                  }
                  _loc13_.push(_loc3_);
               }
            }
            _loc11_++;
         }
         var _loc4_:Array = [];
         if(CommonConfig.dungeonActivityMonsterIDs && CommonConfig.getdungeonActivityMonsterOpen())
         {
            _loc4_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
            _loc2_ = [];
            if(_loc4_.length > 0)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc15_ = Number(_loc4_[_loc7_]);
                  _loc8_ = BattleModelManager.getIns().HasManByDrop(_loc15_);
                  SimpleTextLog.getIns().log("掉落中随机怪数量=" + _loc8_,"要随机的怪=" + _loc15_);
                  if(_loc8_ > 0)
                  {
                     _loc10_ = 0;
                     while(_loc10_ < _loc8_)
                     {
                        _loc2_.push(_loc15_);
                        _loc10_++;
                     }
                  }
                  _loc7_++;
               }
            }
            if(_loc2_.length > 0)
            {
               trace("_monsterBirths : " + _loc1_.length);
               _loc4_.length = 0;
               _loc6_ = 0;
               for each(var _loc14_:MonsterBirthVO in _loc1_)
               {
                  if(_loc14_.x > 0 && _loc14_.y > 0)
                  {
                     _loc4_.push(_loc14_);
                  }
               }
               if(_loc4_.length > 0)
               {
                  _loc4_ = _loc4_.sortOn("x",16);
                  if(_loc4_.length >= 3)
                  {
                     _loc4_ = _loc4_.slice(int(_loc4_.length / 3),_loc4_.length - int(_loc4_.length / 3));
                  }
                  MathUtil.randArr(_loc4_);
                  _loc16_ = 0;
                  while(_loc16_ < _loc2_.length)
                  {
                     try
                     {
                        _loc17_ = _loc4_[_loc16_];
                        _loc17_.mId2 = _loc2_[_loc16_];
                     }
                     catch(error:Error)
                     {
                     }
                     _loc16_++;
                  }
                  _loc2_.length = 0;
                  _loc4_.length = 0;
               }
            }
         }
         return _loc13_;
      }
      
      public function createExitBattleGateway(param1:Rectangle, param2:BodyType = null) : Body
      {
         return _terrain.createBox(param1,"battleGateWay",param2);
      }
      
      public function createItem(param1:Rectangle, param2:String = "groupItem", param3:BodyType = null, param4:String = "re", param5:Array = null) : Body
      {
         if(!param3)
         {
            param3 = BodyType.DYNAMIC;
         }
         var _loc6_:Body = _terrain.createBox(param1,param2,param3,param4,param5);
         if(param4 == "cr")
         {
            _loc6_.allowRotation = true;
         }
         else
         {
            _loc6_.allowRotation = false;
         }
         return _loc6_;
      }
      
      private function getMonsterBirths(param1:String) : Vector.<MonsterBirthVO>
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:MonsterBirthVO = null;
         var _loc3_:Array = param1.split(",");
         var _loc2_:Vector.<MonsterBirthVO> = new Vector.<MonsterBirthVO>();
         _loc6_ = 0;
         while(_loc6_ < objectLayers.length)
         {
            _loc5_ = 0;
            while(_loc5_ < ObjectLayerContainer(objectLayers[_loc6_]).monsterBirths.length)
            {
               _loc4_ = ObjectLayerContainer(objectLayers[_loc6_]).monsterBirths[_loc5_];
               if(_loc4_ && _loc3_.indexOf(_loc4_.properties.id) > -1)
               {
                  _loc2_.push(_loc4_);
               }
               _loc5_++;
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function createMonsterTrigger(param1:Rectangle) : Body
      {
         return _terrain.createBox(param1,"createMonsterTrigger");
      }
      
      public function createJITrigger(param1:Rectangle) : Body
      {
         return _terrain.createBox(param1,"createJITrigger");
      }
      
      public function removeWall() : void
      {
         _terrain.removeWall();
      }
      
      public function removeRightWall() : void
      {
         _terrain.removeRightWall();
      }
      
      public function getBodys() : Vector.<Body>
      {
         return _terrain.getBodys();
      }
      
      public function update(param1:Number, param2:Number) : void
      {
      }
      
      public function getExitBattleGateway(param1:int = -1, param2:int = -1, param3:int = -1, param4:int = -1) : void
      {
         var _loc15_:int = 0;
         var _loc18_:ObjectLayerContainer = null;
         var _loc10_:int = 0;
         var _loc19_:ObjectVO = null;
         var _loc16_:Rectangle = null;
         var _loc20_:Boolean = false;
         var _loc12_:int = 0;
         var _loc9_:Array = null;
         var _loc8_:Array = null;
         var _loc7_:Array = null;
         var _loc6_:* = undefined;
         var _loc11_:int = 0;
         var _loc5_:Entity = null;
         var _loc22_:int = param3;
         var _loc13_:int = param4;
         var _loc14_:Boolean = false;
         var _loc21_:Vector.<TMXLayer> = objectLayers;
         var _loc17_:Point = new Point();
         _loc15_ = 0;
         while(_loc15_ < _loc21_.length)
         {
            _loc18_ = _loc21_[_loc15_] as ObjectLayerContainer;
            _loc10_ = 0;
            while(_loc10_ < _loc18_.gateways.length)
            {
               _loc19_ = _loc18_.gateways[_loc10_].properties;
               param3 = _loc22_;
               param4 = _loc13_;
               if(param1 == -1)
               {
                  _loc17_.x = _loc19_.x;
               }
               else
               {
                  _loc17_.x = param1;
               }
               if(param2 == -1)
               {
                  _loc17_.y = _loc19_.y;
               }
               else
               {
                  _loc17_.y = param2;
               }
               if(param3 == -1)
               {
                  param3 = _loc19_.width;
               }
               if(param4 == -1)
               {
                  param4 = _loc19_.height;
               }
               _loc16_ = new Rectangle(_loc17_.x + param3 / 2,_loc17_.y + param4 / 2,param3,param4);
               _loc20_ = true;
               if(_loc19_.properties.hasOwnProperty("Combine") && _loc19_.properties.hasOwnProperty("reset") == false)
               {
                  _loc12_ = BattleModelManager.getIns().getCombine().ID;
                  _loc9_ = _loc19_.properties.Combine.split(",");
                  if(_loc19_.properties.hasOwnProperty("bId"))
                  {
                     _loc8_ = _loc19_.properties.bId.split(",");
                  }
                  if(_loc9_.indexOf(String(_loc12_)) < 0)
                  {
                     _loc20_ = false;
                  }
                  else
                  {
                     _loc19_.properties.bId = _loc8_[_loc9_.indexOf(String(_loc12_))];
                     _loc19_.properties.reset = true;
                  }
               }
               if(_loc19_.properties.hasOwnProperty("openMode"))
               {
                  _loc7_ = _loc19_.properties.openMode.split(",");
                  if(_loc7_.indexOf("win") < 0)
                  {
                     _loc20_ = false;
                  }
               }
               if(_loc20_)
               {
                  _loc6_ = null;
                  if(_loc19_.properties.bodyType == "kc")
                  {
                     _loc6_ = BodyType.KINEMATIC;
                  }
                  Entity(_loc18_.gateways[_loc10_]).setPhysicsBody(createExitBattleGateway(_loc16_,_loc6_));
                  Entity(_loc18_.gateways[_loc10_]).updateDisplay();
                  if(Entity(_loc18_.gateways[_loc10_]).display.parent)
                  {
                     Entity(_loc18_.gateways[_loc10_]).display.parent.addChild(Entity(_loc18_.gateways[_loc10_]).display);
                  }
               }
               _loc14_ = true;
               _loc10_++;
            }
            _loc15_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _loc18_.items.length)
         {
            _loc5_ = _loc18_.items[_loc11_];
            if(_loc5_.properties.properties.hasOwnProperty("destroyAfterClear") && _loc5_.properties.properties.destroyAfterClear == "1")
            {
               _loc5_.destory();
            }
            _loc11_++;
         }
         if(!_loc14_)
         {
            throw new Error("本关没发现传送门，请添加！");
         }
      }
      
      public function getExitBattleGateway1() : BattleExitGateway
      {
         var _loc6_:int = 0;
         var _loc1_:ObjectLayerContainer = null;
         var _loc3_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:Vector.<TMXLayer> = objectLayers;
         var _loc2_:Point = new Point();
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc6_] as ObjectLayerContainer;
            _loc3_ = 0;
            if(_loc3_ < _loc1_.gateways.length)
            {
               return _loc1_.gateways[_loc3_] as BattleExitGateway;
            }
            _loc6_++;
         }
         return null;
      }
      
      public function createItems() : void
      {
         var _loc12_:int = 0;
         var _loc4_:ObjectLayerContainer = null;
         var _loc14_:ObjectVO = null;
         var _loc6_:int = 0;
         var _loc13_:Rectangle = null;
         var _loc7_:String = null;
         var _loc10_:BodyType = null;
         var _loc8_:String = null;
         var _loc18_:Boolean = false;
         var _loc11_:int = 0;
         var _loc5_:Array = null;
         var _loc16_:Array = null;
         var _loc2_:Body = null;
         var _loc9_:int = 0;
         var _loc20_:int = 0;
         var _loc17_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc15_:Array = null;
         var _loc19_:Vector.<TMXLayer> = objectLayers;
         _loc12_ = 0;
         while(_loc12_ < _loc19_.length)
         {
            _loc4_ = _loc19_[_loc12_] as ObjectLayerContainer;
            _loc6_ = 0;
            for(; _loc6_ < _loc4_.items.length; _loc6_++)
            {
               _loc14_ = _loc4_.items[_loc6_].properties;
               if(!(Entity(_loc4_.items[_loc6_]).getNeedBody() == false || Entity(_loc4_.items[_loc6_]).createBodyAtInit() == false))
               {
                  if(_loc14_.properties.hasOwnProperty("body"))
                  {
                     if(_loc14_.properties.body == false)
                     {
                        continue;
                     }
                  }
                  _loc13_ = new Rectangle(_loc14_.x + _loc14_.width / 2,_loc14_.y + _loc14_.height / 2,_loc14_.width,_loc14_.height);
                  if(_loc4_.items[_loc6_] is HorseEntity)
                  {
                     _loc7_ = "horse";
                  }
                  if(_loc14_.properties.hasOwnProperty("groupType"))
                  {
                     _loc7_ = _loc14_.properties.groupType;
                  }
                  _loc10_ = null;
                  if(_loc14_.properties.hasOwnProperty("bodyType"))
                  {
                     if(_loc14_.properties.bodyType == "static")
                     {
                        _loc10_ = BodyType.STATIC;
                     }
                     else if(_loc14_.properties.bodyType == "dynamic")
                     {
                        _loc10_ = BodyType.DYNAMIC;
                     }
                     else if(_loc14_.properties.bodyType == "kc")
                     {
                        _loc10_ = BodyType.KINEMATIC;
                     }
                  }
                  _loc8_ = "re";
                  if(_loc14_.properties.hasOwnProperty("shape"))
                  {
                     _loc8_ = _loc14_.properties.shape;
                  }
                  if(_loc8_ == "pl")
                  {
                     _loc13_.x = _loc14_.getCenter().x;
                     _loc13_.y = _loc14_.getCenter().y;
                  }
                  _loc18_ = true;
                  if(_loc14_.properties.hasOwnProperty("Combine"))
                  {
                     _loc11_ = BattleModelManager.getIns().getCombine().ID;
                     _loc5_ = _loc14_.properties.Combine.split(",");
                     if(_loc5_.indexOf(String(_loc11_)) < 0)
                     {
                        _loc18_ = false;
                     }
                  }
                  if(_loc18_)
                  {
                     _loc16_ = null;
                     if(_loc14_.polygon_points && _loc14_.polygon_points.length > 0)
                     {
                        _loc16_ = _loc14_.polygon_points;
                     }
                     _loc2_ = createItem(_loc13_,_loc7_,_loc10_,_loc8_,_loc16_);
                     if(_loc14_.properties.hasOwnProperty("density"))
                     {
                        _loc2_.shapes.at(0).material.density = _loc14_.properties.density;
                     }
                     if(_loc14_.properties.hasOwnProperty("mass"))
                     {
                        _loc2_.mass = _loc14_.properties.mass;
                     }
                     if(_loc14_.properties.hasOwnProperty("dynamicFriction"))
                     {
                        _loc2_.shapes.at(0).material.dynamicFriction = _loc14_.properties.dynamicFriction;
                     }
                     if(_loc14_.properties.hasOwnProperty("staticFriction"))
                     {
                        _loc2_.shapes.at(0).material.staticFriction = _loc14_.properties.staticFriction;
                     }
                     Entity(_loc4_.items[_loc6_]).setPhysicsBody(_loc2_);
                  }
                  else
                  {
                     Entity(_loc4_.items[_loc6_]).destory();
                  }
               }
            }
            _loc9_ = 0;
            while(_loc9_ < _loc4_.ropeItems.length)
            {
               _loc14_ = _loc4_.ropeItems[_loc9_].properties;
               _loc20_ = _loc14_.x;
               _loc17_ = _loc14_.y;
               _loc1_ = _loc14_.x + _loc14_.width;
               _loc3_ = _loc14_.y;
               _loc15_ = String(_loc14_.properties.endCirclePos).split(",");
               _loc1_ += int(_loc15_[0]);
               _loc3_ += int(_loc15_[1]);
               Roper(_loc4_.ropeItems[_loc9_]).setFixedBodys(_terrain.createRopeEnd(10,_loc20_,_loc17_,_loc1_,_loc3_));
               _loc9_++;
            }
            _loc12_++;
         }
         createAutoGateWay();
      }
      
      private function createAutoGateWay() : void
      {
         var _loc5_:int = 0;
         var _loc1_:ObjectLayerContainer = null;
         var _loc3_:int = 0;
         var _loc2_:ObjectVO = null;
         var _loc4_:Vector.<TMXLayer> = objectLayers;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_] as ObjectLayerContainer;
            _loc3_ = 0;
            while(_loc3_ < _loc1_.gateways.length)
            {
               _loc2_ = _loc1_.gateways[_loc3_].properties;
               if(_loc2_.properties.hasOwnProperty("triggerAtInit") && _loc2_.properties.triggerAtInit == "1")
               {
                  findEntityByTriggerID(_loc2_.properties.triggerID);
               }
               _loc3_++;
            }
            _loc5_++;
         }
      }
      
      public function getEnemys() : Array
      {
         var _loc8_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         var _loc6_:Vector.<TMXLayer> = objectLayers;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc8_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.camps[1].length)
            {
               BattleModelManager.getIns().addEntity(_loc2_.camps[1][_loc5_],1);
               _loc5_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc2_.camps[2].length)
            {
               BattleModelManager.getIns().addEntity(_loc2_.camps[2][_loc7_],2);
               _loc7_++;
            }
            _loc1_ = 0;
            while(_loc1_ < _loc2_.camps[3].length)
            {
               BattleModelManager.getIns().addEntity(_loc2_.camps[3][_loc1_],3);
               _loc1_++;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_.camps[0].length)
            {
               BattleModelManager.getIns().addEntity(_loc2_.camps[0][_loc4_],0);
               _loc4_++;
            }
            _loc8_++;
         }
         return _loc3_;
      }
      
      public function findEntityByTriggerID(param1:int) : Entity
      {
         var _loc10_:int = 0;
         var _loc12_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc14_:ObjectVO = null;
         var _loc4_:Boolean = false;
         var _loc8_:int = 0;
         var _loc11_:Rectangle = null;
         var _loc6_:String = null;
         var _loc9_:BodyType = null;
         var _loc7_:String = null;
         var _loc15_:Entity = null;
         var _loc2_:Body = null;
         var _loc13_:Array = null;
         var _loc3_:Entity = null;
         var _loc16_:Vector.<TMXLayer> = objectLayers;
         _loc10_ = 0;
         while(_loc10_ < _loc16_.length)
         {
            _loc12_ = _loc16_[_loc10_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc12_.allItems.length)
            {
               _loc14_ = _loc12_.allItems[_loc5_].properties;
               if(_loc14_.properties.hasOwnProperty("triggerID"))
               {
                  if(_loc14_.properties.hasOwnProperty("triggerIDArr") == false)
                  {
                     _loc14_.properties.triggerIDArr = String(_loc14_.properties.triggerID).split(",");
                  }
                  if(_loc14_.properties.triggerIDArr && _loc14_.properties.triggerIDArr.length == 0)
                  {
                     _loc14_.properties.triggerIDArr = String(_loc14_.properties.triggerID).split(",");
                  }
                  _loc4_ = false;
                  _loc8_ = 0;
                  while(_loc8_ < _loc14_.properties.triggerIDArr.length)
                  {
                     if(_loc14_.properties.triggerIDArr[_loc8_] == param1)
                     {
                        _loc14_.properties.triggerIDArr.splice(_loc8_,1);
                        _loc4_ = true;
                        break;
                     }
                     _loc8_++;
                  }
                  if(_loc4_ != false)
                  {
                     if(_loc14_.properties.triggerIDArr.length == 0)
                     {
                        _loc11_ = new Rectangle(_loc14_.x + _loc14_.width / 2,_loc14_.y + _loc14_.height / 2,_loc14_.width,_loc14_.height);
                        _loc6_ = "groupItem";
                        if(_loc12_.allItems[_loc5_] is HorseEntity)
                        {
                           _loc6_ = "horse";
                        }
                        if(_loc14_.properties.hasOwnProperty("groupType"))
                        {
                           _loc6_ = _loc14_.properties.groupType;
                        }
                        if(_loc14_.properties.hasOwnProperty("bodyType"))
                        {
                           if(_loc14_.properties.bodyType == "static")
                           {
                              _loc9_ = BodyType.STATIC;
                           }
                           else if(_loc14_.properties.bodyType == "dynamic")
                           {
                              _loc9_ = BodyType.DYNAMIC;
                           }
                           else if(_loc14_.properties.bodyType == "kc")
                           {
                              _loc9_ = BodyType.KINEMATIC;
                           }
                        }
                        _loc7_ = "re";
                        if(_loc14_.properties.hasOwnProperty("shape"))
                        {
                           _loc7_ = _loc14_.properties.shape;
                        }
                        _loc15_ = Entity(_loc12_.allItems[_loc5_]);
                        if(_loc15_.getNeedBody() && _loc6_ != "edge")
                        {
                           _loc2_ = createItem(_loc11_,_loc6_,_loc9_,_loc7_);
                           if(_loc14_.properties.hasOwnProperty("collisionMask"))
                           {
                              if(_loc2_)
                              {
                                 _loc2_.shapes.at(0).filter.collisionMask = int(_loc14_.properties.collisionMask);
                              }
                           }
                           _loc15_.setPhysicsBody(_loc2_);
                           if(_loc14_.properties.hasOwnProperty("velocity"))
                           {
                              _loc13_ = String(_loc14_.properties.velocity).split(",");
                              _loc2_.velocity = new Vec2(_loc13_[0],_loc13_[1]);
                           }
                        }
                        _loc15_.setVisible(true);
                        if(!(_loc14_.properties.hasOwnProperty("deletedAtTriggerAfter") && _loc14_.properties.deletedAtTriggerAfter == "0"))
                        {
                           _loc12_.allItems.splice(_loc5_,1);
                        }
                        return _loc15_;
                     }
                  }
               }
               _loc5_++;
            }
            _loc3_ = findExitGateWay(param1);
            if(_loc3_)
            {
               return _loc3_;
            }
            _loc10_++;
         }
         return null;
      }
      
      public function getEntityByTriggerID(param1:int) : Entity
      {
         var _loc7_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:ObjectVO = null;
         var _loc6_:Vector.<TMXLayer> = objectLayers;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc7_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.allItems.length)
            {
               _loc4_ = Entity(_loc2_.allItems[_loc5_]);
               _loc3_ = _loc4_.properties;
               if(_loc3_.properties.hasOwnProperty("triggerID") && _loc3_.properties.triggerID == param1)
               {
                  return _loc4_;
               }
               _loc5_++;
            }
            _loc7_++;
         }
         return null;
      }
      
      public function getWaterByName(param1:String) : WaterBody
      {
         var _loc7_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc4_:WaterBody = null;
         var _loc3_:ObjectVO = null;
         var _loc6_:Vector.<TMXLayer> = objectLayers;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc7_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.waters.length)
            {
               _loc4_ = _loc2_.waters[_loc5_];
               _loc3_ = _loc4_.objectVo;
               if(_loc3_ && _loc3_.name == param1)
               {
                  return _loc4_;
               }
               _loc5_++;
            }
            _loc7_++;
         }
         return null;
      }
      
      public function getEntityByName(param1:String) : Entity
      {
         var _loc7_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:ObjectVO = null;
         var _loc6_:Vector.<TMXLayer> = objectLayers;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc7_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.allItems.length)
            {
               _loc4_ = Entity(_loc2_.allItems[_loc5_]);
               _loc3_ = _loc4_.properties;
               if(_loc3_.name == param1)
               {
                  return _loc4_;
               }
               _loc5_++;
            }
            _loc7_++;
         }
         return null;
      }
      
      public function getJIEntityByName(param1:String) : Entity
      {
         var _loc7_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc5_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:ObjectVO = null;
         var _loc6_:Vector.<TMXLayer> = objectLayers;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc7_] as ObjectLayerContainer;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.jiTriggers.length)
            {
               _loc4_ = Entity(_loc2_.jiTriggers[_loc5_]);
               _loc3_ = _loc4_.properties;
               if(_loc3_.name == param1)
               {
                  return _loc4_;
               }
               _loc5_++;
            }
            _loc7_++;
         }
         return null;
      }
      
      public function createEntityByObjeVO(param1:ObjectVO) : void
      {
         var _loc6_:String = null;
         var _loc7_:BodyType = null;
         param1 = param1.clone();
         delete param1.properties.createByMap;
         var _loc4_:Entity = ObjectLayerContainer(objectLayers[0]).drawTrigger(param1);
         var _loc2_:Rectangle = new Rectangle(param1.x + param1.width / 2,param1.y + param1.height / 2,param1.width,param1.height);
         if(param1.properties.hasOwnProperty("groupType"))
         {
            _loc6_ = param1.properties.groupType;
         }
         if(param1.properties.hasOwnProperty("bodyType"))
         {
            if(param1.properties.bodyType == "static")
            {
               _loc7_ = BodyType.STATIC;
            }
            else if(param1.properties.bodyType == "dynamic")
            {
               _loc7_ = BodyType.DYNAMIC;
            }
            else if(param1.properties.bodyType == "kc")
            {
               _loc7_ = BodyType.KINEMATIC;
            }
         }
         var _loc5_:String = "re";
         if(param1.properties.hasOwnProperty("shape"))
         {
            _loc5_ = param1.properties.shape;
         }
         var _loc3_:Body = createItem(_loc2_,_loc6_,_loc7_,_loc5_);
         _loc4_.setPhysicsBody(_loc3_);
         BattleModelManager.getIns().addEntity(_loc4_,param1.properties.campId);
      }
      
      private function findExitGateWay(param1:int) : Entity
      {
         var _loc12_:int = 0;
         var _loc3_:ObjectLayerContainer = null;
         var _loc8_:int = 0;
         var _loc5_:ObjectVO = null;
         var _loc4_:Boolean = false;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:Array = null;
         var _loc6_:Array = null;
         var _loc2_:Rectangle = null;
         var _loc11_:Vector.<TMXLayer> = objectLayers;
         _loc12_ = 0;
         while(_loc12_ < _loc11_.length)
         {
            _loc3_ = _loc11_[_loc12_] as ObjectLayerContainer;
            _loc8_ = 0;
            while(_loc8_ < _loc3_.gateways.length)
            {
               _loc5_ = _loc3_.gateways[_loc8_].properties;
               if(_loc5_.properties.hasOwnProperty("triggerID"))
               {
                  if(_loc5_.properties.hasOwnProperty("triggerIDArr") == false)
                  {
                     _loc5_.properties.triggerIDArr = String(_loc5_.properties.triggerID).split(",");
                  }
                  _loc4_ = false;
                  _loc10_ = 0;
                  while(_loc10_ < _loc5_.properties.triggerIDArr.length)
                  {
                     if(_loc5_.properties.triggerIDArr[_loc10_] == param1)
                     {
                        _loc4_ = true;
                        _loc5_.properties.triggerIDArr.splice(_loc10_,1);
                        break;
                     }
                     _loc10_++;
                  }
                  if(_loc5_.properties.triggerIDArr.length == 0 && _loc4_)
                  {
                     if(_loc5_.properties.hasOwnProperty("Combine") && _loc5_.properties.hasOwnProperty("reset") == false)
                     {
                        _loc9_ = BattleModelManager.getIns().getCombine().ID;
                        _loc7_ = _loc5_.properties.Combine.split(",");
                        if(_loc5_.properties.hasOwnProperty("bId"))
                        {
                           _loc6_ = _loc5_.properties.bId.split(",");
                        }
                        if(_loc7_.indexOf(String(_loc9_)) >= 0)
                        {
                           _loc5_.properties.bId = _loc6_[_loc7_.indexOf(String(_loc9_))];
                           _loc5_.properties.reset = true;
                        }
                     }
                     _loc2_ = new Rectangle(_loc5_.x + _loc5_.width / 2,_loc5_.y + _loc5_.height / 2,_loc5_.width,_loc5_.height);
                     Entity(_loc3_.gateways[_loc8_]).setPhysicsBody(createExitBattleGateway(_loc2_));
                     return Entity(_loc3_.gateways[_loc8_]);
                  }
               }
               _loc8_++;
            }
            _loc12_++;
         }
         return null;
      }
      
      public function getVOBy(param1:int) : ObjectVO
      {
         var _loc6_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc4_:int = 0;
         var _loc3_:ObjectVO = null;
         var _loc5_:Vector.<TMXLayer> = objectLayers;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc6_] as ObjectLayerContainer;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.createByMap0.length)
            {
               _loc3_ = _loc2_.createByMap0[_loc4_];
               if(_loc3_.properties.triggerID == param1)
               {
                  return _loc3_;
               }
               _loc4_++;
            }
            _loc6_++;
         }
         return null;
      }
      
      public function getWeather() : WeatherTrigger
      {
         var _loc3_:int = 0;
         var _loc1_:ObjectLayerContainer = null;
         var _loc2_:Vector.<TMXLayer> = objectLayers;
         _loc3_ = 0;
         if(_loc3_ >= _loc2_.length)
         {
            return null;
         }
         _loc1_ = _loc2_[_loc3_] as ObjectLayerContainer;
         return _loc1_.weather;
      }
      
      override protected function getDataLayerClass(param1:XML) : Class
      {
         return DataLayerContainer;
      }
      
      public function setNightItems(param1:Boolean) : void
      {
         var _loc6_:int = 0;
         var _loc2_:ObjectLayerContainer = null;
         var _loc3_:ObjectVO = null;
         var _loc4_:int = 0;
         var _loc5_:Vector.<TMXLayer> = objectLayers;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc6_] as ObjectLayerContainer;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.items.length)
            {
               _loc3_ = _loc2_.items[_loc4_].properties;
               if(_loc3_.properties.hasOwnProperty("night"))
               {
                  if(_loc3_.properties.night == 1)
                  {
                     Entity(_loc2_.items[_loc4_]).changNight(param1);
                  }
               }
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      public function checkResetBattleItem() : void
      {
         var _loc6_:int = 0;
         var _loc1_:ObjectLayerContainer = null;
         var _loc4_:int = 0;
         var _loc3_:Entity = null;
         var _loc2_:ObjectVO = null;
         var _loc5_:Vector.<TMXLayer> = objectLayers;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc6_] as ObjectLayerContainer;
            _loc4_ = 0;
            while(_loc4_ < _loc1_.allItems.length)
            {
               _loc3_ = Entity(_loc1_.allItems[_loc4_]);
               _loc2_ = _loc3_.properties;
               if(_loc2_.properties && _loc2_.properties.resetByPlayerDead)
               {
                  _loc3_.playAni(1,true);
               }
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      public function createPrefabs() : void
      {
      }
      
      override public function destroy() : void
      {
         _space = null;
         super.destroy();
      }
   }
}

