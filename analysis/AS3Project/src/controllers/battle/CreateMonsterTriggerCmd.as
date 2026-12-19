package controllers.battle
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.utils.getTimer;
   import models.GameData;
   import models.configs.ShipConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterBirthVO;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.ShipVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.BattleMapBase;
   import viewers.container.BattleMapMediator;
   
   public class CreateMonsterTriggerCmd extends SimpleCommand
   {
      
      private var c:CreateMonsterTrigger;
      
      public function CreateMonsterTriggerCmd()
      {
         super();
         "createMonsterTrigger";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc7_:Vector.<CreateMonsterTrigger> = undefined;
         var _loc6_:int = 0;
         var _loc3_:MonsterBirthVO = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         c = param1.getBody() as CreateMonsterTrigger;
         if(param1.getType() == "cmdEntityDead")
         {
            _loc2_ = int(param1.getBody().birthId);
            _loc7_ = BattleModelManager.getIns().getCreateMonsterTrigger();
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               c = _loc7_[_loc6_];
               _loc5_ = 0;
               while(_loc5_ < c.monsterBirths.length)
               {
                  _loc3_ = c.monsterBirths[_loc5_];
                  if(_loc3_.id == _loc2_)
                  {
                     _loc3_.lifeTotal--;
                     if(_loc3_.lifeTotal == 0)
                     {
                        getNeedDeadBirth(_loc2_);
                     }
                  }
                  _loc5_++;
               }
               _loc6_++;
            }
         }
         else if(param1.getType() == "createWave")
         {
            _loc4_ = param1.getBody().wave as int;
            createWave(_loc4_);
         }
         else
         {
            createMonster();
            BattleModelManager.getIns().addCreateMonsterTrigger(c);
         }
      }
      
      private function createWave(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MonsterBirthVO = null;
         var _loc3_:int = 0;
         var _loc5_:Vector.<CreateMonsterTrigger> = BattleModelManager.getIns().getCreateMonsterTrigger();
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            c = _loc5_[_loc4_];
            _loc3_ = 0;
            while(_loc3_ < c.monsterBirths.length)
            {
               _loc2_ = c.monsterBirths[_loc3_];
               if(_loc2_.wave == param1)
               {
                  _loc2_.createAfterPointDealAll = -2;
                  if(_loc2_.properties.hasOwnProperty("createAfterAllPointDead"))
                  {
                     delete _loc2_.properties["createAfterAllPointDead"];
                     _loc2_.createAfterAllPointDead = null;
                     _loc2_.createAfterPoint = 0;
                     getNeedDeadBirth(-2);
                  }
               }
               _loc3_++;
            }
            _loc4_++;
         }
      }
      
      private function getNeedDeadBirth(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:MonsterBirthVO = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:Vector.<CreateMonsterTrigger> = BattleModelManager.getIns().getCreateMonsterTrigger();
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            c = _loc6_[_loc5_];
            _loc4_ = 0;
            while(_loc4_ < c.monsterBirths.length)
            {
               _loc3_ = c.monsterBirths[_loc4_];
               if(_loc3_.createAfterPointDealAll == param1)
               {
                  createMonsterByBirth(_loc3_);
               }
               if(_loc3_.properties.hasOwnProperty("createAfterAllPointDead") && _loc3_.createAfterAllPointDead == null)
               {
                  _loc3_.createAfterAllPointDead = String(_loc3_.properties.createAfterAllPointDead).split(",");
               }
               if(_loc3_.createAfterAllPointDead)
               {
                  _loc2_ = _loc3_.createAfterAllPointDead.indexOf(param1.toString());
                  if(_loc2_ > -1)
                  {
                     _loc3_.createAfterAllPointDead.splice(_loc2_,1);
                  }
                  if(_loc3_.createAfterAllPointDead.length == 0)
                  {
                     _loc3_.createAfterPoint = 0;
                     createMonsterByBirth(_loc3_);
                     delete _loc3_.properties["createAfterAllPointDead"];
                     _loc3_.createAfterAllPointDead = null;
                  }
               }
               _loc4_++;
            }
            _loc5_++;
         }
      }
      
      private function createMonsterByBirth(param1:MonsterBirthVO, param2:int = 0) : void
      {
         var _loc3_:int = 0;
         if(param1.createAfterPoint == -1)
         {
            return;
         }
         param1.createAfterPoint = -1;
         if(param1.created)
         {
         }
         param1.created = true;
         _loc3_ = 0;
         while(_loc3_ < param1.total)
         {
            if(isNaN(param1.tile.birthInterval))
            {
               param1.tile.birthInterval = 0;
            }
            GameFrame.juggler.delayCall(send,param1.tile.birthInterval * 1000 * (_loc3_ + 1) + param2,param1);
            _loc3_++;
         }
      }
      
      private function createMonster() : void
      {
         var _loc1_:MonsterBirthVO = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < c.monsterBirths.length)
         {
            _loc1_ = c.monsterBirths[_loc2_];
            if(_loc1_.createAfterPoint == 0 && _loc1_.createAfterPointDealAll == 0)
            {
               createMonsterByBirth(_loc1_,c.properties.properties.createAfterTime);
            }
            _loc2_++;
         }
      }
      
      private function send(param1:MonsterBirthVO) : void
      {
         var _loc7_:RoleConfigVO = null;
         var _loc5_:Array = null;
         var _loc3_:UserVO = null;
         var _loc10_:MonsterBirthVO = null;
         var _loc9_:int = 0;
         var _loc2_:BattleMapBase = null;
         if(GameData.playerIsInTown == true)
         {
            return;
         }
         var _loc6_:int = int(param1.tile.monsterId);
         var _loc8_:Number = getTimer();
         if(param1.properties.hasOwnProperty("randomMonsterIds"))
         {
            _loc5_ = String(param1.properties.randomMonsterIds).split(",");
            _loc6_ = BattleModelManager.getIns().getRandom() * _loc5_.length;
            _loc6_ = int(_loc5_[_loc6_]);
         }
         if(param1.properties.hasOwnProperty("randomMonsterId_ok"))
         {
            _loc6_ = int(param1.properties.randomMonsterId_ok);
         }
         if(BattleModelManager.getIns().levelInfo.level > 1)
         {
            _loc7_ = ManModelManager.getIns().getManByTypeId(_loc6_,"monster",BattleModelManager.getIns().levelInfo.level) as MonsterConfigVO;
         }
         else
         {
            _loc7_ = ManModelManager.getIns().getManById(param1.tile.getMonsterId(UserModelManager.getIns().playerUserVo1.level,_loc6_),"monster") as MonsterConfigVO;
         }
         if(!_loc7_)
         {
            if(param1.tile.type)
            {
               if(BattleModelManager.getIns().levelInfo.level > 1)
               {
                  _loc7_ = ManModelManager.getIns().getManByTypeId(_loc6_,param1.tile.type,BattleModelManager.getIns().levelInfo.level);
               }
               else
               {
                  _loc7_ = ManModelManager.getIns().getManById(param1.tile.getMonsterId(UserModelManager.getIns().playerUserVo1.level,_loc6_),param1.tile.type);
               }
            }
         }
         var _loc11_:Vector2D = new Vector2D(param1.x,param1.y);
         if(_loc7_ is ShipConfigVO)
         {
            _loc3_ = ShipVO.build(_loc7_);
         }
         else
         {
            _loc3_ = UserVO.buildFrom(_loc7_ as MonsterConfigVO);
            _loc3_.charID = _loc7_.id;
            _loc3_.configVo = _loc7_.clone();
            _loc3_.enabled = true;
         }
         _loc3_.type = "monster";
         param1.total--;
         if(param1.total == 0)
         {
            param1.createAfterPoint = -1;
            _loc9_ = 0;
            while(_loc9_ < c.monsterBirths.length)
            {
               _loc10_ = c.monsterBirths[_loc9_];
               if(_loc10_.createAfterPoint == param1.id)
               {
                  _loc10_.createAfterPoint = 0;
                  createMonster();
                  break;
               }
               _loc9_++;
            }
         }
         _loc3_.path = param1.path;
         facade.sendNotification("addMonster",{
            "userVo":_loc3_,
            "pos":_loc11_,
            "birthId":param1.id,
            "npc":param1.properties.npc,
            "scaleX":param1.scaleX,
            "mbvo":param1
         });
         var _loc4_:BattleMapMediator = facade.retrieveMediator("BattleMapMediator") as BattleMapMediator;
         if(_loc4_)
         {
            _loc2_ = _loc4_.getViewComponent() as BattleMapBase;
            _loc2_.updateWave(param1.wave);
         }
         if(param1.mId2 > 0)
         {
            this.buildMid2(param1.mId2,_loc11_.clone(),param1);
            param1.mId2 = 0;
         }
      }
      
      private function buildMid2(param1:int, param2:Vector2D, param3:MonsterBirthVO) : void
      {
         var _loc4_:BattleMapBase = null;
         var _loc7_:MonsterConfigVO = ManModelManager.getIns().getManById(param1,"monster") as MonsterConfigVO;
         var _loc5_:UserVO = UserVO.buildFrom(_loc7_ as MonsterConfigVO);
         _loc5_.charID = _loc7_.id;
         _loc5_.configVo = _loc7_.clone();
         _loc5_.enabled = true;
         _loc5_.type = "monster";
         facade.sendNotification("addMonster",{
            "userVo":_loc5_,
            "pos":param2,
            "birthId":param3.id,
            "npc":param3.properties.npc,
            "scaleX":param3.scaleX,
            "mbvo":param3
         });
         var _loc6_:BattleMapMediator = facade.retrieveMediator("BattleMapMediator") as BattleMapMediator;
         if(_loc6_)
         {
            _loc4_ = _loc6_.getViewComponent() as BattleMapBase;
            _loc4_.updateWave(param3.wave);
         }
      }
   }
}

