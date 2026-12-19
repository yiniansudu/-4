package viewers.container
{
   import com.game.engine.battle.interfaces.ICollide;
   import controllers.CreatePETPKCmd;
   import controllers.CreatePKCmd;
   import controllers.team2.TeamHorseModelManager;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import models.GameData;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.RequestVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class BattleMapMediator extends Mediator
   {
      
      public static const NAME:String = "BattleMapMediator";
      
      private var _view:BattleMapBase;
      
      private var timer:Timer;
      
      public function BattleMapMediator(param1:Object)
      {
         super("BattleMapMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _view = viewComponent as BattleMapBase;
         if(BattleModelManager.getIns().levelInfo.id == 1007)
         {
            facade.sendNotification("CMD_EnterLeagueRoom");
         }
      }
      
      private function loop(param1:TimerEvent) : void
      {
         var _loc2_:Object = {"p1Fight":UserModelManager.getIns().playerUserVo1.getPropertyTotal()};
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc2_.p2Fight = UserModelManager.getIns().playerUserVo2.getPropertyTotal();
         }
         var _loc3_:RequestVO = new RequestVO("scene.copyHandler.checkPlayerFight",_loc2_,backFunction);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function backFunction(param1:Object) : void
      {
         if(param1.isCheat == 1)
         {
            CreateComponent.createAutoWarnBar("警告:系统检查到你修改游戏,如果多次查到将被封号。",-1,-1,true);
         }
      }
      
      private function ttt() : void
      {
         facade.sendNotification("cmdGoToTown");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGoToNextScreen","nfShake","nfMissionComplete","nfPlayerChangeFashion","NF_PLAYER_CHANGE_MAGIC_WEAPON","NF_PLAYER_CHANGE_MAGIC_WEAPON2","NF_ADD_PLAYER","NF_PLAYER_MOVE","NF_REMOVE_PLAYER","nfAddNewPet","nfOnOffPet","nfCloseSmallGame","NF_CHANGE_WEATHER","nfDecor","NF_LEG_BOSS_RANK","NF_LEG_BOSS_OPEN","NF_LEG_BOSS_END","NF_LEG_BOSS_PLAYER_ENTER","NF_LEG_BOSS_PLAYER_LEAVE","NF_LEG_BOSS_PLAYER_HIDE","nfAllLoadComplete","nfShowPlayer","nfHideplayer",Const.NF_LEARN_SKILL,Const.NF_HORSE_SKILL_UPGRADE,"NF_HORSE_CHANGE_FASHION",Const.I_NO_UNION,"NF_PLAYER_CHANGE_SPEED_JUMP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:UserVO = null;
         _loc3_ = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         switch(param1.getName())
         {
            case "nfGoToNextScreen":
               _view.goInNextScreen();
               break;
            case "nfShake":
               _view.shake(param1.getBody() as Point);
               break;
            case "nfMissionComplete":
               _view.stop();
               break;
            case "nfPlayerChangeFashion":
               if(GameData.stage)
               {
                  GameData.stage.mouseChildren = false;
               }
               updateFashion(param1.getBody() as int);
               break;
            case "NF_PLAYER_CHANGE_SPEED_JUMP":
               if(GameData.stage)
               {
                  GameData.stage.mouseChildren = false;
               }
               updateSpeed_Jump(param1.getBody() as int);
               break;
            case "NF_PLAYER_CHANGE_MAGIC_WEAPON":
               updateMagic(param1.getBody() as int);
               break;
            case "NF_PLAYER_CHANGE_MAGIC_WEAPON2":
               updateMagic2(param1.getBody() as int);
               break;
            case "NF_ADD_PLAYER":
               _view.addPlayer(param1.getBody() as UserVO);
               break;
            case "NF_PLAYER_MOVE":
               _loc2_ = param1.getBody();
               _view.onPlayerMove(_loc2_);
               break;
            case "NF_REMOVE_PLAYER":
               _loc2_ = param1.getBody();
               _view.onPlayerLeave(_loc2_);
               break;
            case "nfShowPlayer":
               BattleModelManager.getIns().League_show();
               break;
            case "nfHideplayer":
               BattleModelManager.getIns().League_hide();
               break;
            case "nfAddNewPet":
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().getUserVoBypNum(param1.getBody().pNum);
               _loc3_ = _loc3_.getCurrentUVO();
               _view.addNewPet(_loc3_);
               break;
            case "nfOnOffPet":
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().getUserVoBypNum(param1.getBody().pNum);
               _loc3_ = _loc3_.getCurrentUVO();
               _view.setPetOnOff(_loc3_);
               break;
            case "nfCloseSmallGame":
               _view.CloseSmallGame(param1.getBody());
               break;
            case "NF_CHANGE_WEATHER":
               _view.ChangeWeather(param1.getBody());
               break;
            case "nfDecor":
               _loc4_ = param1.getType();
               _loc5_ = param1.getBody() as int;
               if(_loc4_ == "add")
               {
                  _view.addDecor(ItemVoManager.getIns().getDecorById(_loc5_));
               }
               else if(_loc4_ == "remove")
               {
                  _view.removeDecor(ItemVoManager.getIns().getDecorById(_loc5_));
               }
               break;
            case "NF_LEG_BOSS_RANK":
               _view.Rank(param1.getBody());
               break;
            case "NF_LEG_BOSS_OPEN":
               _view.Start();
               break;
            case "nfAllLoadComplete":
               _view.Start();
               break;
            case "NF_LEG_BOSS_END":
               _view.End(param1.getBody());
               break;
            case "NF_LEG_BOSS_PLAYER_ENTER":
               _view.addPlayerInBattle(param1.getBody());
               break;
            case "NF_LEG_BOSS_PLAYER_LEAVE":
               _view.removePlayerInBattle(param1.getBody());
               break;
            case "NF_LEG_BOSS_PLAYER_HIDE":
               _view.removePlayerInBattle({"removeall":true});
               break;
            case Const.NF_LEARN_SKILL:
               horseLearnSKll(param1.getBody());
               break;
            case Const.NF_HORSE_SKILL_UPGRADE:
               horseUpgradeSKll(param1.getBody());
               break;
            case "NF_HORSE_CHANGE_FASHION":
               horseChangeFashion(param1.getBody());
               break;
            case Const.I_NO_UNION:
               _view.onIKickUnion();
         }
      }
      
      private function horseLearnSKll(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:HorseEntity = null;
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_] as HorseEntity;
            if(_loc4_)
            {
               for each(var _loc2_:SkillConfigVO in _loc4_.userVo.configVo.skills)
               {
                  if(_loc2_.id == param1)
                  {
                     _loc2_.level = 1;
                     _loc2_.level2 = 11;
                     _loc2_.updateBuff();
                     facade.sendNotification(Const.NF_UPDATE_KEY_SET);
                     break;
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function horseUpgradeSKll(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:HorseEntity = null;
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp1();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_] as HorseEntity;
            if(_loc4_)
            {
               for each(var _loc2_:SkillConfigVO in _loc4_.userVo.configVo.skills)
               {
                  if(_loc2_.id == param1.skillId)
                  {
                     _loc2_.level++;
                     _loc2_.level2++;
                     _loc2_.updateBuff();
                     break;
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function horseChangeFashion(param1:Object) : void
      {
         var _loc4_:RoleEntity = null;
         var _loc11_:Array = null;
         var _loc2_:Array = null;
         var _loc12_:int = 0;
         var _loc9_:Number = NaN;
         var _loc6_:BuffVO = null;
         var _loc8_:int = 0;
         _loc9_ = NaN;
         _loc6_ = null;
         var _loc5_:String = param1.entityId;
         var _loc3_:HorseInfoVo = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(1);
         var _loc7_:HorseInfoVo = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(2);
         var _loc10_:int = -1;
         if(_loc3_ && _loc3_.horseItemVo.entityId == _loc5_)
         {
            _loc10_ = _loc3_.horseVo.entitieId;
         }
         else if(_loc7_ && _loc7_.horseItemVo.entityId == _loc5_)
         {
            _loc10_ = _loc3_.horseVo.entitieId;
         }
         if(_loc10_ > -1)
         {
            _loc4_ = BattleModelManager.getIns().getPlayerByEntityId(_loc10_) as RoleEntity;
            if(_loc4_)
            {
               _loc11_ = _loc3_.horseVo.currEquipBuffs;
               _loc2_ = _loc3_.horseEquipVo.getEquipBuff();
               _loc2_ = _loc2_.concat(_loc3_.horseEquipVo.getEquip2BuffId());
               _loc12_ = 0;
               while(_loc12_ < _loc11_.length)
               {
                  _loc9_ = Number(_loc11_[_loc12_]);
                  if(_loc2_.indexOf(_loc9_) < 0)
                  {
                     _loc6_ = BuffModelManager.getIns().getManBuffById(_loc10_,_loc3_.horseVo.currEquipBuffs[_loc12_]);
                     if(_loc6_)
                     {
                        BuffModelManager.getIns().del(_loc6_);
                     }
                  }
                  _loc12_++;
               }
               _loc4_.userVo.currEquipBuffs.length = 0;
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  _loc9_ = Number(_loc2_[_loc8_]);
                  _loc6_ = BuffModelManager.getIns().getManBuffById(_loc10_,_loc9_);
                  if(!_loc6_)
                  {
                     BuffModelManager.getIns().createBuff([_loc9_],[],1,_loc4_.userVo);
                  }
                  _loc4_.userVo.currEquipBuffs.push(_loc9_);
                  _loc8_++;
               }
            }
         }
      }
      
      private function updateFashion(param1:int) : void
      {
         if(GameData.stage)
         {
            GameData.stage.mouseChildren = true;
         }
         CreateComponent.closeAutoWarnBar();
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         if(param1 == 2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2;
         }
         _loc2_ = _loc2_.getCurrentUVO();
         ManResourceManager.getIns().buildResourceByRoleInBattle(_loc2_.userId,_loc2_.charID,_loc2_.equipments,_loc2_,false,false);
         var _loc3_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.entitieId) as RoleEntity;
         if(_loc3_)
         {
            _loc3_.wear();
            _loc3_.updateFashion();
            _loc3_.updateEquipEffect();
            _loc3_.showTitle();
            _loc3_.updateSkillTan();
            _loc3_.updateWing();
            _loc3_.updateWalk_Run_Jump();
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
      }
      
      private function updateSpeed_Jump(param1:int) : void
      {
         if(GameData.stage)
         {
            GameData.stage.mouseChildren = true;
         }
         CreateComponent.closeAutoWarnBar();
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         if(param1 == 2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2;
         }
         _loc2_ = _loc2_.getCurrentUVO();
         var _loc3_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.entitieId) as RoleEntity;
         if(_loc3_)
         {
            _loc3_.updateWalk_Run_Jump();
         }
      }
      
      private function updateMagic(param1:int) : void
      {
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            return;
         }
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1.getCurrentUVO();
         if(param1 == 2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO();
         }
         _view.createMagicWeapon(_loc2_,false);
      }
      
      private function updateMagic2(param1:int) : void
      {
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            return;
         }
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1.getCurrentUVO();
         if(param1 == 2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO();
         }
         _view.createMagicWeapon2(_loc2_,false);
      }
      
      override public function onRemove() : void
      {
         CreatePKCmd.CREATED = false;
         CreatePETPKCmd.CREATED = false;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLeague())
         {
            facade.sendNotification("cmdleaveLeagueRoom");
         }
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",loop);
            timer = null;
         }
         super.onRemove();
         _view.destroy();
      }
   }
}

