package viewers.container
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import controllers.team2.TeamHorseLoading;
   import controllers.team2.TeamHorseModelManager;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.vo.MonsterBirthVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.teamhorse.LookAtFengYin;
   import viewers.container.teamhorse.StartCountWait;
   import viewers.container.uis.TeamInfoView;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   
   public class ShouhumoshiBattleMap extends BattleMap
   {
      
      private var _started:Boolean;
      
      private var _npc:MonsterEntity;
      
      private var _uBoss:UserVO;
      
      private var _nextTime:int = -100;
      
      private var _toTalTime:int;
      
      private var _totalWave:int = 10;
      
      private var _nowWave:int = 1;
      
      private var _bossId:Array;
      
      private var _teamInfo:TeamInfoView;
      
      private var mans:Array;
      
      private var urls:Array;
      
      private var lookItem:LookAtFengYin;
      
      public function ShouhumoshiBattleMap()
      {
         super();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(_started == false && param1.type == "monster" && param1.campId == 2)
         {
            startCountDown();
            _started = true;
         }
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.charID == 3269 || param1.charID == 3472 || param1.charID == 3601)
         {
            _npc = _loc7_;
         }
         if(this._bossId.indexOf(param1.charID) > -1)
         {
            _uBoss = param1;
         }
         return _loc7_;
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         super.onMonsterDead(param1,param2,param3,param4);
         if(param3 == this._uBoss)
         {
            win();
         }
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         this._totalWave = this._levInfo.paramObjc.totalWave;
         this._bossId = this._levInfo.paramObjc.bossId;
         if(!TeamHorseModelManager.getIns().isPlaying)
         {
            _teamInfo = new TeamInfoView();
            tipsprite.addChild(_teamInfo);
         }
         new StartCountWait(this.tipsprite,this._levInfo.paramObjc.startCountDownUI);
         this.loadRndMonster();
      }
      
      private function loadRndMonster() : void
      {
         var _loc3_:MonsterBirthVO = null;
         var _loc8_:int = 0;
         var _loc2_:CreateMonsterTrigger = null;
         var _loc7_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:Dictionary = BattleModelManager.getIns().screenMonsterTrigger;
         mans = [];
         for each(var _loc6_:Array in _loc1_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc2_ = _loc6_[_loc8_];
               _loc7_ = 0;
               while(_loc7_ < _loc2_.monsterBirths.length)
               {
                  _loc3_ = _loc2_.monsterBirths[_loc7_];
                  if(_loc3_.properties.hasOwnProperty("randomMonsterIds"))
                  {
                     _loc5_ = String(_loc3_.properties.randomMonsterIds).split(",");
                     _loc4_ = BattleModelManager.getIns().getRandom() * _loc5_.length;
                     _loc3_.properties.randomMonsterId_ok = _loc5_[_loc4_];
                     mans.push(_loc5_[_loc4_]);
                     TeamHorseLoading.oldMonsterIds.push(_loc5_[_loc4_]);
                  }
                  _loc7_++;
               }
               _loc8_++;
            }
         }
         urls = getMansURls(mans);
         AssetManager.getIns().loadAsset(urls[0],"swf",onmanc);
      }
      
      private function startCountDown() : void
      {
         _nextTime = BattleModelManager.getIns().getNextWaveTime(_nowWave + 1);
         if(_nextTime == 0 || _nowWave >= _totalWave)
         {
            _nextTime = -100;
            EventManager.emit("hideWaveProgress");
            return;
         }
         _toTalTime = BattleModelManager.getIns().getNextWaveTime(_nowWave + 1);
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(_nextTime != -100)
         {
            _nextTime -= param1;
            if(_nextTime <= 0)
            {
               ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",{"wave":_nowWave + 1},"createWave");
               startCountDown();
            }
         }
         EventManager.emit("updateWaveProgress",{
            "per":_nextTime / _toTalTime,
            "wave":_nowWave
         });
         super.onEnter(param1);
         if(lookItem)
         {
            lookItem.advanceTime(param1);
         }
      }
      
      override public function updateWave(param1:int) : void
      {
         if(param1 > _nowWave)
         {
            _nowWave = param1;
            startCountDown();
         }
      }
      
      private function win() : void
      {
         SimpleTextLog.getIns().log("win=");
         if(!_uBoss)
         {
            return;
         }
         if(!_uBoss.isDie)
         {
            return;
         }
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            lookItem = new LookAtFengYin();
            return;
         }
         super.goInNextScreen();
         ApplicationFacade.getInstance().sendNotification("cmdClearAllMonster");
         if(_npc)
         {
            _npc.toAttack(41);
         }
      }
      
      override public function goInNextScreen() : void
      {
      }
      
      private function onmanc(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().buildResourceByMan(mans[0],_loc2_,true);
         mans.shift();
         urls.shift();
         if(urls.length > 0)
         {
            AssetManager.getIns().loadAsset(urls[0],"swf",onmanc);
         }
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = ManModelManager.getIns().getManById(param1[_loc5_],null).resourcesId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc3_);
            _loc2_ = _loc2_.concat(_loc4_.getManBattleURLS());
            _loc5_++;
         }
         return _loc2_;
      }
   }
}

