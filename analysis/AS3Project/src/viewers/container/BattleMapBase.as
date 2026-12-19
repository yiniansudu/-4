package viewers.container
{
   import com.game.engine.battle.Collide;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.configs.DecorConfigVO;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.vo.BodyUserData;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.component.ViewerBasic;
   import viewers.component.WeatherTrigger;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.others.DropEntity;
   import viewers.entitys.prefabs.Prefab;
   
   public class BattleMapBase extends ViewerBasic
   {
      
      protected var _gameFrame:GameFrame;
      
      protected var _physic:Physics;
      
      protected var _manTopContainer:Sprite = new Sprite();
      
      protected var _manContainer:Sprite = new Sprite();
      
      protected var _man2Container:Sprite = new Sprite();
      
      protected var _camp1:Vector.<ICollide> = new Vector.<ICollide>();
      
      protected var _camp2:Vector.<ICollide> = new Vector.<ICollide>();
      
      protected var _camp1A:Vector.<ICollide> = new Vector.<ICollide>();
      
      protected var _camp2A:Vector.<ICollide> = new Vector.<ICollide>();
      
      protected var _map:Map;
      
      protected var _showGateWay:Boolean;
      
      protected var _tipsprite:Sprite;
      
      protected var _player1:RoleEntity;
      
      protected var _player2:RoleEntity;
      
      protected var _light:DisplayObject;
      
      protected var _night:DisplayObject;
      
      protected var _noUpdateWall:Boolean;
      
      protected var _stopStep:Boolean;
      
      public function BattleMapBase()
      {
         super();
      }
      
      public function get night() : DisplayObject
      {
         return _night;
      }
      
      public function get map() : Map
      {
         return _map;
      }
      
      public function get player2() : RoleEntity
      {
         return _player2;
      }
      
      public function get player1() : RoleEntity
      {
         return _player1;
      }
      
      public function get tipsprite() : Sprite
      {
         return _tipsprite;
      }
      
      public function addChild1(param1:Sprite, param2:Boolean = true) : void
      {
         manContainer.addChild(param1);
         if(param2)
         {
            if(_player2)
            {
               manContainer.addChild(_player2.display);
            }
            if(_player1)
            {
               manContainer.addChild(_player1.display);
            }
         }
         swapManLayerChild();
      }
      
      public function addChild2(param1:DisplayObject) : void
      {
         _man2Container.addChild(param1);
      }
      
      public function addChildManTop(param1:DisplayObject) : void
      {
         _manTopContainer.addChild(param1);
      }
      
      public function addChildFrontLayer(param1:DisplayObject) : void
      {
      }
      
      protected function creteExitGateway() : void
      {
         if(_showGateWay)
         {
            return;
         }
         _showGateWay = true;
         _map.getExitBattleGateway();
      }
      
      protected function checkCollide() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         Collide.check(BattleModelManager.getIns().getCamp1(),BattleModelManager.getIns().getCamp2());
         Collide.check(BattleModelManager.getIns().getCamp1(),BattleModelManager.getIns().getCamp3());
         Collide.check(BattleModelManager.getIns().getCamp1(),BattleModelManager.getIns().getCamp4());
         Collide.check(BattleModelManager.getIns().getCamp1(),BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp2(),BattleModelManager.getIns().getCamp1());
         Collide.check(BattleModelManager.getIns().getCamp2(),BattleModelManager.getIns().getCamp3());
         Collide.check(BattleModelManager.getIns().getCamp2(),BattleModelManager.getIns().getCamp4());
         Collide.check(BattleModelManager.getIns().getCamp2(),BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp3(),BattleModelManager.getIns().getCamp1());
         Collide.check(BattleModelManager.getIns().getCamp3(),BattleModelManager.getIns().getCamp2());
         Collide.check(BattleModelManager.getIns().getCamp3(),BattleModelManager.getIns().getCamp4());
         Collide.check(BattleModelManager.getIns().getCamp3(),BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp4(),BattleModelManager.getIns().getCamp2());
         Collide.check(BattleModelManager.getIns().getCamp4(),BattleModelManager.getIns().getCamp3());
         Collide.check(BattleModelManager.getIns().getCamp4(),BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp5(),BattleModelManager.getIns().getCamp1());
         Collide.check(BattleModelManager.getIns().getCamp5(),BattleModelManager.getIns().getCamp3());
         Collide.check(BattleModelManager.getIns().getCamp5(),BattleModelManager.getIns().getCamp4());
         _camp1A = BattleModelManager.getIns().getCamp1Att();
         _camp2 = BattleModelManager.getIns().getCamp2();
         Collide.check(_camp1A,_camp2);
         Collide.check(_camp1A,BattleModelManager.getIns().getCamp3());
         Collide.check(_camp1A,BattleModelManager.getIns().getCamp4());
         Collide.check(_camp1A,BattleModelManager.getIns().getCamp5());
         _camp2A = BattleModelManager.getIns().getCamp2Att();
         _camp1 = BattleModelManager.getIns().getCamp1();
         Collide.check(_camp2A,_camp1);
         Collide.check(_camp2A,BattleModelManager.getIns().getCamp3());
         Collide.check(_camp2A,BattleModelManager.getIns().getCamp4());
         Collide.check(_camp2A,BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp3Att(),_camp1);
         Collide.check(BattleModelManager.getIns().getCamp3Att(),_camp2);
         Collide.check(BattleModelManager.getIns().getCamp3Att(),BattleModelManager.getIns().getCamp4());
         Collide.check(BattleModelManager.getIns().getCamp3Att(),BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp4Att(),BattleModelManager.getIns().getCamp2());
         Collide.check(BattleModelManager.getIns().getCamp4Att(),BattleModelManager.getIns().getCamp3());
         Collide.check(BattleModelManager.getIns().getCamp4Att(),BattleModelManager.getIns().getCamp5());
         Collide.check(BattleModelManager.getIns().getCamp5Att(),BattleModelManager.getIns().getCamp1());
         Collide.check(BattleModelManager.getIns().getCamp5Att(),BattleModelManager.getIns().getCamp3());
         Collide.check(BattleModelManager.getIns().getCamp5Att(),BattleModelManager.getIns().getCamp4());
      }
      
      protected function onSuperDestroy() : void
      {
         _camp1.length = 0;
         _camp2.length = 0;
         _camp1A.length = 0;
         _camp2A.length = 0;
         Prefab.clear();
         _gameFrame.destroy();
         _physic.destroy();
         removeEventListeners();
         BehaviorManager.getIns().destroy();
         if(_tipsprite && _tipsprite.parent && _tipsprite.parent.contains(_tipsprite))
         {
            _tipsprite.removeChildren();
            _tipsprite.parent.removeChild(_tipsprite);
            _tipsprite = null;
         }
         _map.destroy();
      }
      
      public function addMask(param1:UserVO, param2:Number, param3:Boolean = true) : void
      {
      }
      
      public function removeMask() : void
      {
      }
      
      public function atLastScreen() : Boolean
      {
         return false;
      }
      
      public function clearSlowEff() : void
      {
      }
      
      public function completeCatch(param1:int, param2:int) : void
      {
      }
      
      public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
      }
      
      public function showExitGateway(param1:int) : void
      {
      }
      
      public function removeDrop(param1:DropEntity) : void
      {
      }
      
      public function CloseSmallGame(param1:Object) : void
      {
      }
      
      public function ChangeWeather(param1:Object) : void
      {
      }
      
      public function OnItemDead(param1:Object) : void
      {
      }
      
      public function setCameraToNext(param1:Object) : void
      {
      }
      
      public function onStopScreen(param1:Number) : void
      {
      }
      
      public function startDown() : void
      {
      }
      
      public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
      }
      
      public function pause() : void
      {
      }
      
      public function showSlowEff() : void
      {
      }
      
      public function swapManLayerChild() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Entity = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         _loc1_ = null;
         var _loc2_:* = 0;
         var _loc4_:int = int(BattleModelManager.getIns().entitys.length);
         var _loc8_:Object = {};
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc1_ = BattleModelManager.getIns().entitys[_loc5_];
            if(_loc1_)
            {
               if(_loc1_.display.parent)
               {
                  if(!_loc8_[_loc1_.display.parent.name])
                  {
                     _loc8_[_loc1_.display.parent.name] = [];
                  }
                  _loc8_[_loc1_.display.parent.name].push({
                     "item":_loc1_,
                     "z":_loc1_.layerIndex,
                     "par":_loc1_.display.parent
                  });
               }
            }
            _loc5_++;
         }
         for(var _loc6_:String in _loc8_)
         {
            if(_loc6_ == manContainer.name)
            {
               _loc3_ = _loc8_[_loc6_];
               _loc3_ = _loc3_.sortOn("z",16);
               _loc7_ = 0;
               for(; _loc7_ < _loc3_.length; _loc7_++)
               {
                  _loc1_ = _loc3_[_loc7_].item;
                  if(_loc1_.display.parent && _loc1_.display.parent.name == _loc6_)
                  {
                     if(_loc1_.display.parent.getChildIndex(_loc1_.display) != _loc7_)
                     {
                        try
                        {
                           _loc2_ = _loc7_;
                           if(_loc2_ >= _loc3_[_loc7_].par.numChildren)
                           {
                              _loc2_ = int(_loc3_[_loc7_].par.numChildren - 1);
                           }
                           _loc3_[_loc7_].par.setChildIndex(_loc1_.display,_loc2_);
                        }
                        catch(error:Error)
                        {
                        }
                        continue;
                     }
                  }
               }
            }
         }
      }
      
      public function onPlayerMove(param1:Object) : void
      {
      }
      
      public function onPlayerLeave(param1:Object) : void
      {
      }
      
      public function addPlayer(param1:UserVO) : void
      {
      }
      
      public function addNewPet(param1:UserVO) : void
      {
      }
      
      public function takePetAtSide(param1:UserVO) : void
      {
      }
      
      public function setPetOnOff(param1:UserVO) : void
      {
      }
      
      public function createMagicWeapon(param1:UserVO, param2:Boolean) : void
      {
      }
      
      public function createMagicWeapon2(param1:UserVO, param2:Boolean) : void
      {
      }
      
      public function goInNextScreen() : void
      {
      }
      
      public function shake(param1:Point) : void
      {
      }
      
      public function stop() : void
      {
         removeEventListeners();
      }
      
      protected function removeEventListeners() : void
      {
         stage.removeEventListener("keyDown",onKeyDown);
         stage.removeEventListener("keyUp",onKeyUp);
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
      }
      
      public function addDropEntity(param1:DropEntity) : void
      {
         manContainer.addChildAt(param1.display,0);
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.entity = param1;
         _loc2_.group = GroupType.DROP_ITEM;
         var _loc3_:Body = _physic.createDropItem(new Rectangle(param1.position.x,param1.position.y,50,50));
         _loc3_.userData.data = _loc2_;
         param1.setPhysicsBody(_loc3_);
         GameFrame.juggler.add(param1);
      }
      
      public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         return null;
      }
      
      public function createMonster2(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null, param7:Object = null) : void
      {
      }
      
      public function get isComplete() : Boolean
      {
         return false;
      }
      
      public function get manContainer() : Sprite
      {
         return _manContainer;
      }
      
      public function get man2Container() : Sprite
      {
         return _man2Container;
      }
      
      public function updateWave(param1:int) : void
      {
      }
      
      public function OnNpcDead() : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
      }
      
      public function addDecor(param1:DecorConfigVO) : void
      {
      }
      
      public function removeDecor(param1:DecorConfigVO) : void
      {
      }
      
      public function Rank(param1:Object) : void
      {
      }
      
      public function Start() : void
      {
      }
      
      public function End(param1:Object) : void
      {
      }
      
      public function addPlayerInBattle(param1:Object) : void
      {
      }
      
      public function removePlayerInBattle(param1:Object) : void
      {
      }
      
      public function addWeather(param1:WeatherTrigger) : void
      {
      }
      
      public function ChangeProfession(param1:PlayerEntity) : void
      {
      }
      
      public function HasBoss() : Boolean
      {
         return false;
      }
      
      public function transScreen(param1:ObjectVO) : void
      {
      }
      
      public function toNight(param1:DisplayObject) : void
      {
         if(this._night && param1 == null)
         {
            this._night.visible = false;
            return;
         }
         this._night = param1;
         if(param1)
         {
            this._night.visible = true;
            addChild(this._night);
         }
      }
      
      public function onShowPlayer() : void
      {
      }
      
      public function onHidePlayer() : void
      {
      }
      
      public function OnBossSkill3() : void
      {
      }
      
      public function EnterGateWay() : void
      {
      }
      
      public function onClickNpc() : void
      {
      }
      
      public function resume() : void
      {
      }
      
      public function ResSendRoleInfo() : void
      {
      }
      
      public function checkResetBattleItem() : void
      {
      }
      
      public function reInitSoulStone() : void
      {
      }
      
      public function getImmedSend() : Boolean
      {
         return true;
      }
      
      public function setNoUpdateWall(param1:Boolean) : void
      {
         _noUpdateWall = param1;
      }
      
      public function stopStep() : void
      {
         _stopStep = true;
      }
      
      public function get lwpos() : Vec2
      {
         return null;
      }
      
      public function get rwpos() : Vec2
      {
         return null;
      }
      
      public function resetPlayerPos(param1:UserVO) : void
      {
      }
      
      public function onIKickUnion() : void
      {
      }
   }
}

