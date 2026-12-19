package viewers.container
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.others.BattleItemEntity;
   
   public class TuotaABattleMap extends BattleMap
   {
      
      private var _birthPoints:Dictionary;
      
      private var _currentMonsterTotal:Dictionary;
      
      private var _total:Dictionary;
      
      private var _gates:Dictionary;
      
      private var _floorNum:int = 1;
      
      protected var TypeID:Dictionary;
      
      private var _bossDead:Boolean;
      
      private var _readyRun:Boolean;
      
      private var checkPauseInter:uint;
      
      public function TuotaABattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         var _loc6_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc6_);
         var _loc3_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("tip") as Class;
         var _loc5_:AnimationMovieclip = new AnimationMovieclip(_loc3_,false);
         _loc5_.x = 940 / 2;
         _loc5_.y = 200;
         _tipsprite.addChild(_loc5_);
         _loc5_.addEventListener("removedFromStage",onR);
         GameFrame.getCurrentFrame().pause();
         var _loc4_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc4_.viewer.createMask();
         _readyRun = false;
         checkPauseInter = setInterval(this.checkpause,33);
      }
      
      private function checkpause() : void
      {
         if(GameFrame.getCurrentFrame() && !GameFrame.getCurrentFrame().isPause && !_readyRun)
         {
            SimpleTextLog.getIns().log2("GameFrame.getCurrentFrame().isPause=" + GameFrame.getCurrentFrame().isPause);
            GameFrame.getCurrentFrame().pause();
         }
      }
      
      protected function onR(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         clearInterval(checkPauseInter);
         if(isDeleted)
         {
            return;
         }
         var _loc3_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc3_.viewer.removeMask();
         param1.target.removeEventListener("removedFromStage",onR);
         GameFrame.getCurrentFrame().resume();
         initTypeId();
         _birthPoints = new Dictionary();
         _currentMonsterTotal = new Dictionary();
         _total = new Dictionary();
         _loc4_ = 1;
         while(_loc4_ <= 7)
         {
            _currentMonsterTotal[_loc4_] = 0;
            _total[_loc4_] = 2;
            _loc4_++;
         }
         _total[7] = 1;
         _loc6_ = 0;
         while(_loc6_ < _createMonsterTriggers[0].monsterBirths.length)
         {
            _birthPoints[_createMonsterTriggers[0].monsterBirths[_loc6_].id] = new Point(_createMonsterTriggers[0].monsterBirths[_loc6_].x,_createMonsterTriggers[0].monsterBirths[_loc6_].y);
            _loc6_++;
         }
         var _loc5_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         _gates = new Dictionary();
         _loc5_ = _loc5_.concat();
         for each(var _loc2_:Entity in _loc5_)
         {
            if(_loc2_ is BattleItemEntity)
            {
               _gates[_loc2_.properties.properties.id] = _loc2_;
               BattleModelManager.getIns().removeEntityByUid(_loc2_.Id,false);
            }
         }
         BattleModelManager.getIns().addEntity(_gates[_floorNum],2);
      }
      
      protected function initTypeId() : void
      {
         TypeID = new Dictionary();
         TypeID[1] = 3393;
         TypeID[2] = 3394;
         TypeID[3] = 3393;
         TypeID[4] = 3394;
         TypeID[5] = 3393;
         TypeID[6] = 3394;
         TypeID[7] = 3395;
      }
      
      override public function OnItemDead(param1:Object) : void
      {
         super.OnItemDead(param1);
         GameFrame.juggler.delayCall(cmonster1,1000,param1.properties.id);
         if(int(param1.properties.id) < 7)
         {
            _floorNum = int(param1.properties.id) + 1;
            BattleModelManager.getIns().addEntity(_gates[_floorNum],2);
         }
      }
      
      private function cmonster1(param1:int) : void
      {
         if(_bossDead)
         {
            return;
         }
         GameFrame.juggler.delayCall(cmonster1,18000,param1);
         if(_currentMonsterTotal[param1] >= _total[param1])
         {
            return;
         }
         send(TypeID[param1],_birthPoints[param1],param1);
         _currentMonsterTotal[param1] += 1;
      }
      
      private function send(param1:int, param2:Point, param3:int) : void
      {
         var _loc5_:MonsterConfigVO = ManModelManager.getIns().getManById(param1,"monster") as MonsterConfigVO;
         if(_levInfo.level > 1)
         {
            _loc5_ = ManModelManager.getIns().getManByTypeId(param1,"monster",_levInfo.level) as MonsterConfigVO;
         }
         var _loc6_:Vector2D = new Vector2D(param2.x,param2.y);
         var _loc4_:UserVO = UserVO.buildFrom(_loc5_);
         _loc4_.type = "monster";
         _loc4_.charID = _loc5_.id;
         _loc4_.campId = 2;
         _loc4_.configVo = _loc5_.clone();
         _loc4_.awakenPoint1 = param3;
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc4_,
            "pos":_loc6_,
            "birthId":(param3 == 7 ? 1 : -1)
         });
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         var _loc5_:int = param3.awakenPoint1;
         if(_loc5_ != 7)
         {
            _currentMonsterTotal[_loc5_] -= 1;
         }
         else
         {
            _bossDead = true;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         clearInterval(this.checkPauseInter);
      }
   }
}

