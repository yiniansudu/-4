package models.managers
{
   import com.game.net.vo.AssetVO;
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.configs.ShipConfigVO;
   import models.constants.ManType;
   import models.proxys.DungeonItemProxy;
   import models.proxys.MonsterProxy;
   import models.proxys.RoleProxy;
   import models.vo.DungeonItemVO;
   import models.vo.HorseConfigVO;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.NpcConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.PlayerEntity;
   
   public class ManModelManager extends Singleton
   {
      
      private var _mansVec:Vector.<RoleConfigVO>;
      
      public var playerEntity:PlayerEntity;
      
      public var loseHp:int = 0;
      
      private var _npcVec:Vector.<NpcConfigVO>;
      
      private var _petVec:Vector.<PetConfigVO>;
      
      private var _monsterVec:Vector.<MonsterConfigVO>;
      
      private var _items:Dictionary = new Dictionary();
      
      private var _horseVec:Vector.<HorseConfigVO>;
      
      private var _shipVec:Vector.<ShipConfigVO>;
      
      private var _monstetTypeIds:Object = {};
      
      public function ManModelManager()
      {
         super();
         _mansVec = new Vector.<RoleConfigVO>();
         _npcVec = new Vector.<NpcConfigVO>();
         _monsterVec = new Vector.<MonsterConfigVO>();
         _horseVec = new Vector.<HorseConfigVO>();
         _petVec = new Vector.<PetConfigVO>();
         _shipVec = new Vector.<ShipConfigVO>();
      }
      
      public static function getIns() : ManModelManager
      {
         return Singleton.getIns(ManModelManager);
      }
      
      public function get npcVec() : Vector.<NpcConfigVO>
      {
         return _npcVec;
      }
      
      public function addManConfig(param1:ManConfigVO, param2:String) : void
      {
         if(param2 == "npc")
         {
            _npcVec.push(param1);
         }
         else if(param2 == "role")
         {
            _mansVec.push(param1);
         }
         else if(param2 == "monster")
         {
            _monsterVec.push(param1);
         }
         else if(param2 == ManType.HORSE)
         {
            _horseVec.push(param1);
         }
         else if(param2 == ManType.SHIP)
         {
            _shipVec.push(param1);
         }
      }
      
      public function addPetConfig(param1:PetConfigVO, param2:String) : void
      {
         if(param2 == "pet")
         {
            _petVec.push(param1);
         }
      }
      
      public function getNormalNeedLoadURLs() : Vector.<AssetVO>
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<AssetVO> = new Vector.<AssetVO>();
         _loc2_ = 0;
         while(_loc2_ < _mansVec.length)
         {
            _loc1_.push(_mansVec[_loc2_].resources[0]);
            _loc1_.push(_mansVec[_loc2_].resources[_mansVec[_loc2_].resources.length - 2]);
            _loc1_.push(_mansVec[_loc2_].resources[_mansVec[_loc2_].resources.length - 1]);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getAllAssetsURLsByManID(param1:int) : Vector.<AssetVO>
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<AssetVO> = new Vector.<AssetVO>();
         _loc3_ = 0;
         while(_loc3_ < _mansVec.length)
         {
            if(_mansVec[_loc3_].id == param1)
            {
               return _loc2_.concat(_mansVec[_loc3_].resources);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getManById(param1:int, param2:String) : RoleConfigVO
      {
         var _loc3_:RoleConfigVO = null;
         if(param2 == "monster")
         {
            _loc3_ = getMons(param1);
         }
         else if(param2 == "role")
         {
            _loc3_ = getMan(param1);
         }
         else if(param2 == ManType.HORSE)
         {
            _loc3_ = getHorse(param1);
         }
         else if(param2 == ManType.SHIP)
         {
            _loc3_ = getShip(param1);
         }
         else
         {
            _loc3_ = getMan(param1);
            if(_loc3_ == null)
            {
               _loc3_ = getMons(param1);
            }
            if(_loc3_ == null)
            {
               _loc3_ = getHorse(param1);
            }
            if(_loc3_ == null)
            {
               _loc3_ = getPetConfigById(param1);
            }
            if(_loc3_ == null)
            {
               _loc3_ = getNPCById(param1);
            }
            if(_loc3_ == null)
            {
               _loc3_ = getShip(param1);
            }
         }
         if(_loc3_)
         {
         }
         return _loc3_;
      }
      
      private function getShip(param1:int) : RoleConfigVO
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _shipVec.length)
         {
            if(_shipVec[_loc2_].id == param1)
            {
               return _shipVec[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getManByTypeId(param1:int, param2:String, param3:int) : RoleConfigVO
      {
         var _loc4_:Vector.<RoleConfigVO> = undefined;
         var _loc5_:int = 0;
         if(param2 == "monster")
         {
            _loc4_ = getMonsTypeId(param1);
         }
         if(!_loc4_)
         {
            throw new Error("找不到typid=" + param1);
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_].dungeonLevel == param3)
            {
               return _loc4_[_loc5_];
            }
            _loc5_++;
         }
         return null;
      }
      
      private function getMonsTypeId(param1:int) : Vector.<RoleConfigVO>
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:RoleConfigVO = null;
         if(this._monstetTypeIds[param1])
         {
            return this._monstetTypeIds[param1];
         }
         var _loc2_:Vector.<RoleConfigVO> = new Vector.<RoleConfigVO>();
         _loc6_ = 0;
         while(_loc6_ < _monsterVec.length)
         {
            if(_monsterVec[_loc6_].typeId == param1)
            {
               _loc2_.push(_monsterVec[_loc6_]);
            }
            _loc6_++;
         }
         if(MonsterProxy.getIsJson())
         {
            _loc5_ = MonsterProxy(ApplicationFacade.getInstance().retrieveProxy("MonsterProxy")).getData();
            for each(var _loc4_:Object in _loc5_)
            {
               if(_loc4_.typeId == param1)
               {
                  _loc3_ = MonsterProxy(ApplicationFacade.getInstance().retrieveProxy("MonsterProxy")).getMonsterConfigVoById(_loc4_.id);
                  _loc2_.push(_loc3_);
               }
            }
         }
         this._monstetTypeIds[param1] = _loc2_;
         return _loc2_;
      }
      
      private function getMan(param1:int) : RoleConfigVO
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _mansVec.length)
         {
            if(_mansVec[_loc3_].id == param1)
            {
               return _mansVec[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:RoleConfigVO = RoleProxy(ApplicationFacade.getInstance().retrieveProxy("RoleProxy")).getRoleConfigVoById(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function getHorse(param1:int) : HorseConfigVO
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _horseVec.length)
         {
            if(_horseVec[_loc3_].id == param1)
            {
               return _horseVec[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:HorseConfigVO = RoleProxy(ApplicationFacade.getInstance().retrieveProxy("RoleProxy")).getHorseConfigVOById(param1);
         if(_loc2_)
         {
            addManConfig(_loc2_,ManType.HORSE);
            return _loc2_;
         }
         return null;
      }
      
      private function getMons(param1:int) : RoleConfigVO
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _monsterVec.length)
         {
            if(_monsterVec[_loc3_].id == param1)
            {
               return _monsterVec[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:RoleConfigVO = MonsterProxy(ApplicationFacade.getInstance().retrieveProxy("MonsterProxy")).getMonsterConfigVoById(param1);
         if(_loc2_)
         {
            addManConfig(_loc2_,"monster");
            return _loc2_;
         }
         return null;
      }
      
      public function getNPCById(param1:int) : NpcConfigVO
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _npcVec.length)
         {
            if(_npcVec[_loc3_].id == param1)
            {
               return _npcVec[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:NpcConfigVO = RoleProxy(ApplicationFacade.getInstance().retrieveProxy("RoleProxy")).getNPCConfigVoById(param1);
         if(_loc2_)
         {
            addManConfig(_loc2_,"npc");
            return _loc2_;
         }
         return null;
      }
      
      public function getPetConfigById(param1:int) : PetConfigVO
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _petVec.length)
         {
            if(_petVec[_loc3_].id == param1)
            {
               return _petVec[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:PetConfigVO = RoleProxy(ApplicationFacade.getInstance().retrieveProxy("RoleProxy")).getPetConfigVoById(param1);
         if(_loc2_)
         {
            addPetConfig(_loc2_,"pet");
            return _loc2_;
         }
         return null;
      }
      
      public function addItem(param1:DungeonItemVO) : void
      {
         _items[param1.id] = param1;
      }
      
      public function getItemById(param1:int) : DungeonItemVO
      {
         if(_items[param1])
         {
            return _items[param1] as DungeonItemVO;
         }
         var _loc2_:DungeonItemVO = DungeonItemProxy.getConfigById(param1);
         if(_loc2_)
         {
            ManModelManager.getIns().addItem(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getConfigs(param1:String) : *
      {
         if(param1 == "pet")
         {
            return _petVec;
         }
         if(param1 == ManType.HORSE)
         {
            return _horseVec;
         }
         return [];
      }
      
      public function getRoleIconFrame(param1:int) : int
      {
         var _loc2_:int = param1 - 2000;
         if(_loc2_ > 10)
         {
            _loc2_ -= 5;
         }
         if(_loc2_ > 5)
         {
            _loc2_ -= 5;
         }
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(this.getManById(param1,"role").resourcesId);
         if(_loc3_ && _loc3_.frame > 0)
         {
            _loc2_ = _loc3_.frame;
         }
         return _loc2_;
      }
      
      public function getRoleXPColor(param1:int) : int
      {
         var _loc5_:ResourceVO = null;
         var _loc3_:Array = [16723968,47871,13544559,4380672,16774656,11342565];
         var _loc2_:int = param1 - 2000;
         try
         {
            _loc5_ = ResourceManager.getIns().getResourcesByID(this.getManById(param1,"role").resourcesId);
         }
         catch(error:Error)
         {
            _loc2_ = 5;
         }
         if(_loc5_ && _loc5_.frame > 0)
         {
            _loc2_ = _loc5_.frame;
         }
         _loc2_--;
         return int(_loc3_[_loc2_] || _loc3_[0]);
      }
      
      public function getNextMons(param1:int) : RoleConfigVO
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _monsterVec.length)
         {
            if(_monsterVec[_loc2_].id == param1 && _loc2_ < _monsterVec.length - 1)
            {
               return _monsterVec[_loc2_ + 1];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

