package viewers.container
{
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import controllers.team2.TeamHorseModelManager;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManResourceManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class TeambossBattleMap extends BattleMap
   {
      
      private var _boss:MonsterEntity;
      
      private var hpTime:Number = 1000;
      
      private var testTime:int;
      
      private var _bossTrigger:CreateMonsterTrigger;
      
      private var _startBoss:Boolean;
      
      private var delayAddBuff:int = 3000;
      
      public function TeambossBattleMap()
      {
         super();
         EventManager.on("onTeamHorseBossHP",this.onHp);
         this.testTime = 10000;
      }
      
      private function onHp(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         if(_boss && _boss.userVo)
         {
            _loc2_ = Number(param1.hp);
            _boss.userVo.setHP(_loc2_);
         }
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc5_:* = null;
         var _loc8_:int = 0;
         var _loc3_:CreateMonsterTrigger = null;
         super.onMapComplete(param1);
         EventManager.on("showMan",this.onShowMan);
         EventManager.on("onPlayerLeaveAwaitRoom",this.onPlayerLeaveAwaitRoom);
         EventManager.on("onPlayerDead",this.onPlayerLeaveAwaitRoom);
         var _loc2_:Dictionary = BattleModelManager.getIns().screenMonsterTrigger;
         var _loc4_:Array = [];
         var _loc7_:Object = {};
         for each(var _loc6_:Array in _loc2_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc3_ = _loc6_[_loc8_];
               if(_loc3_.properties && _loc3_.properties.properties.hasOwnProperty("boss"))
               {
                  _bossTrigger = _loc3_;
                  break;
               }
               _loc8_++;
            }
         }
         this.onShowMan(true);
      }
      
      private function onPlayerLeaveAwaitRoom(param1:Object) : void
      {
         this.removePlayerInBattle(param1);
      }
      
      override public function destroy() : void
      {
         EventManager.off("onPlayerLeaveAwaitRoom",this.onPlayerLeaveAwaitRoom);
         EventManager.off("exitPlayerId",this.onPlayerLeaveAwaitRoom);
         EventManager.off("showMan",this.onShowMan);
         ManResourceManager.getIns().destroy();
         super.destroy();
      }
      
      private function onShowMan(param1:Boolean) : void
      {
         if(isDeleted)
         {
            return;
         }
         if(param1)
         {
            this.addPlayerInBattle(null);
         }
         else
         {
            this.removePlayerInBattle(null);
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(param1.charID == TeamHorseModelManager.getIns().bossData.bossId)
         {
            param1.hpMax = TeamHorseModelManager.getIns().bossData.hp;
            param1.hp = param1.hpMax;
            param1.protectedData.setValue("hp",param1.hp);
            param1.protectedData.setValue("hpMax",param1.hpMax);
            param1.isTeamBoss = true;
         }
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(param1.charID == TeamHorseModelManager.getIns().bossData.bossId && !_boss)
         {
            _boss = _loc7_;
         }
         return _loc7_;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(!_stopStep)
         {
            if(delayAddBuff > 0)
            {
               delayAddBuff -= param1;
               if(delayAddBuff < 0)
               {
                  BuffModelManager.getIns().createBuff(this._levInfo.paramObjc.buffIds || [],[],1,this._player1.userVo);
               }
            }
            if(_boss)
            {
               this.hpTime -= param1;
               if(this.hpTime <= 0)
               {
                  this.hpTime += 1000;
                  TeamHorseModelManager.getIns().senDamage();
               }
            }
            else if(TeamHorseModelManager.getIns().bossOut && !_startBoss)
            {
               _startBoss = true;
               ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",this._bossTrigger);
            }
         }
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         super.createPlayer1(param1,param2,param3);
         delayAddBuff = 1000;
      }
      
      override public function addPlayerInBattle(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:UserVO = null;
         super.addPlayerInBattle(param1);
         var _loc2_:Array = TeamHorseModelManager.getIns().teamsUvos;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(!TeamHorseModelManager.getIns().isDead(_loc3_.userId))
            {
               addPlayer(_loc3_);
            }
            _loc4_++;
         }
      }
      
      override public function removePlayerInBattle(param1:Object) : void
      {
         var _loc3_:RoleEntity = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super.removePlayerInBattle(param1);
         if(param1 == null)
         {
            _loc4_ = _playerVec.length - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = _playerVec[_loc4_];
               if(_loc3_.userVo.userId != _player1.userVo.userId)
               {
                  if(_loc3_.magicWeaponEntity)
                  {
                     BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity.Id,true);
                  }
                  if(_loc3_.magicWeaponEntity2)
                  {
                     BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity2.Id,true);
                  }
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.Id,true);
                  _playerVec.splice(_loc4_,1);
               }
               _loc4_--;
            }
            return;
         }
         var _loc2_:Number = Number(param1.exitPlayerId);
         _loc5_ = _playerVec.length - 1;
         while(_loc5_ >= 0)
         {
            _loc3_ = _playerVec[_loc5_];
            if(_loc3_.userVo.userId == _loc2_)
            {
               if(_loc3_.magicWeaponEntity)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity.Id,true);
               }
               if(_loc3_.magicWeaponEntity2)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.magicWeaponEntity2.Id,true);
               }
               BattleModelManager.getIns().removeEntityByUid(_loc3_.Id,true);
               _playerVec.splice(_loc5_,1);
            }
            _loc5_--;
         }
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
      }
      
      override public function createMagicWeapon(param1:UserVO, param2:Boolean) : void
      {
         super.createMagicWeapon(param1,param2);
      }
      
      override public function createMagicWeapon2(param1:UserVO, param2:Boolean) : void
      {
         super.createMagicWeapon2(param1,param2);
      }
   }
}

