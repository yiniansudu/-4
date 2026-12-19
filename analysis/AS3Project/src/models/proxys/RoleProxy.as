package models.proxys
{
   import com.game.engine.character.ActionState;
   import com.game.utils.StringUtils;
   import models.configs.ShipConfigVO;
   import models.configs.ShipEquConfigVO;
   import models.constants.ManType;
   import models.managers.ManModelManager;
   import models.managers.SkillModelManager;
   import models.vo.FightAttributeVO;
   import models.vo.HorseBattleConfigVO;
   import models.vo.HorseConfigVO;
   import models.vo.NpcConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.module.ItemVoManager;
   
   public class RoleProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "RoleProxy";
      
      public function RoleProxy(param1:Object = null)
      {
         super("RoleProxy",param1);
      }
      
      override protected function load(param1:String) : void
      {
         _priority = 1;
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["Role.xml"]));
               parseHorse(new XML(_dataItem.fzDict["Horse.xml"]));
               parseBattleHorse("DungeonHorse.xml");
               parseNpc(new XML(_dataItem.fzDict["Npc.xml"]));
               parsePet(new XML(_dataItem.fzDict["Pet.xml"]));
               parseShip("Ship.xml");
               parseShipEqu("ShipEqu.xml");
            }
            else
            {
               parseJson(_dataItem.fzDict);
               parseBattleHorse("DungeonHorse.xml");
               parseShip("Ship.xml");
               parseShipEqu("ShipEqu.xml");
            }
         }
      }
      
      private function parseShipEqu(param1:String) : void
      {
         var _loc4_:ShipEquConfigVO = null;
         var _loc3_:* = getConfigDataByName(param1);
         for each(var _loc2_:XML in _loc3_)
         {
            _loc4_ = new ShipEquConfigVO();
            _loc4_.buildFormXML(_loc2_);
            ItemVoManager.getIns().addShipEqu(_loc4_);
         }
      }
      
      override protected function onDataLoadComplete(... rest) : void
      {
         super.onDataLoadComplete(rest[0]);
      }
      
      public function getConfigDataByName(param1:String) : *
      {
         var _loc2_:* = _dataItem.fzDict[param1];
         if(!_dataItem.fzDictXmlObj[param1])
         {
            _loc2_ = new XML(_dataItem.fzDict[param1]).RECORD;
         }
         return _loc2_;
      }
      
      private function parseShip(param1:String) : void
      {
         var _loc4_:ShipConfigVO = null;
         var _loc3_:* = getConfigDataByName(param1);
         for each(var _loc2_:XML in _loc3_)
         {
            _loc4_ = new ShipConfigVO();
            _loc4_.buildFormXML(_loc2_);
            buildSkill(_loc4_);
            ManModelManager.getIns().addManConfig(_loc4_,ManType.SHIP);
         }
      }
      
      private function parseHorse(param1:XML) : void
      {
         var _loc4_:HorseConfigVO = null;
         var _loc2_:FightAttributeVO = null;
         var _loc5_:FightAttributeProxy = facade.retrieveProxy("FightAttributeProxy") as FightAttributeProxy;
         for each(var _loc3_:XML in param1.RECORD)
         {
            _loc4_ = new HorseConfigVO();
            _loc4_.buildFormXML(_loc3_);
            _loc2_ = _loc5_.getFightAttributeByRoleId(_loc4_.id);
            _loc4_.fightConfig = _loc2_;
            if(!_loc2_)
            {
               throw new Error("FightAttribute找不到=" + _loc4_.id);
            }
            buildSkill(_loc4_);
            ManModelManager.getIns().addManConfig(_loc4_,ManType.HORSE);
         }
      }
      
      override protected function parseAll(param1:XML) : void
      {
         for each(var _loc2_:XML in param1.RECORD)
         {
            parse(_loc2_);
         }
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc2_:RoleConfigVO = new RoleConfigVO();
         _loc2_.buildFormXML(param1);
         var _loc3_:FightAttributeProxy = facade.retrieveProxy("FightAttributeProxy") as FightAttributeProxy;
         _loc2_.fightConfig = _loc3_.getFightAttributeByRoleId(_loc2_.id);
         buildSkill(_loc2_);
         ManModelManager.getIns().addManConfig(_loc2_,"role");
      }
      
      protected function parse2(param1:XML) : RoleConfigVO
      {
         var _loc2_:RoleConfigVO = new RoleConfigVO();
         _loc2_.buildFormXML(param1);
         var _loc3_:FightAttributeProxy = facade.retrieveProxy("FightAttributeProxy") as FightAttributeProxy;
         _loc2_.fightConfig = _loc3_.getFightAttributeByRoleId(_loc2_.id);
         buildSkill(_loc2_);
         ManModelManager.getIns().addManConfig(_loc2_,"role");
         return _loc2_;
      }
      
      protected function buildSkill(param1:RoleConfigVO) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc5_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc6_:String = null;
         var _loc2_:int = 0;
         var _loc3_:Boolean = true;
         _loc7_ = 0;
         while(_loc7_ < ActionState.ATTACK_NAMES.length)
         {
            _loc6_ = ActionState.ATTACK_NAMES[_loc7_];
            _loc2_ = int(param1[_loc6_]);
            _loc6_ = StringUtils.toLowerCaseFirst(_loc6_);
            if(_loc2_ > 0)
            {
               _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
               if(!_loc4_)
               {
                  throw new Error("找不到技能:" + _loc2_ + "_" + param1.name);
               }
               if(_loc3_)
               {
                  RoleConfigVO(param1).buildSkills(_loc4_,_loc6_);
               }
               else
               {
                  RoleConfigVO(param1).buildSkills(_loc4_,_loc6_);
                  if(_loc4_.subSkillID.length > 0)
                  {
                     _loc2_ = int(_loc4_.subSkillID[0]);
                     _loc5_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
                     if(!_loc5_)
                     {
                        throw new Error("找不到技能:" + _loc2_ + "_" + param1.name);
                     }
                     _loc4_.sub = _loc5_;
                     _loc5_.parent = _loc4_;
                     RoleConfigVO(param1).buildSkills(_loc5_,_loc6_ + "_sub");
                  }
               }
            }
            _loc7_++;
         }
         _loc2_ = param1.xpSkill;
         _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
         RoleConfigVO(param1).buildSkills(_loc4_,"xpSkill");
      }
      
      private function parseBattleHorse(param1:String) : void
      {
         var _loc4_:HorseBattleConfigVO = null;
         var _loc6_:FightAttributeProxy = null;
         var _loc5_:HorseConfigVO = null;
         var _loc3_:* = getConfigDataByName(param1);
         _loc3_;
         for each(var _loc2_:XML in _loc3_)
         {
            _loc4_ = new HorseBattleConfigVO();
            _loc4_.buildFormXML(_loc2_);
            _loc6_ = facade.retrieveProxy("FightAttributeProxy") as FightAttributeProxy;
            _loc4_.fightConfig = _loc6_.getFightAttributeByRoleId(_loc4_.horseId);
            _loc5_ = ManModelManager.getIns().getManById(_loc4_.horseId,ManType.HORSE) as HorseConfigVO;
            _loc4_.resourcesId = _loc5_.resourcesId;
            _loc4_.type = _loc5_.type;
            buildSkill(_loc4_);
            ManModelManager.getIns().addManConfig(_loc4_,ManType.HORSE);
         }
      }
      
      private function parseNpc(param1:XML) : void
      {
         var _loc3_:NpcConfigVO = null;
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc3_ = new NpcConfigVO();
            _loc3_.buildFormXML(_loc2_);
            ManModelManager.getIns().addManConfig(_loc3_,"npc");
         }
      }
      
      private function parsePet(param1:XML) : void
      {
         var _loc3_:PetConfigVO = null;
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc3_ = new PetConfigVO();
            _loc3_.buildFormXML(_loc2_);
            buildSkill(_loc3_);
            ManModelManager.getIns().addPetConfig(_loc3_,"pet");
         }
      }
      
      public function getPetConfigVoById(param1:int) : PetConfigVO
      {
         if(!dataIsObject)
         {
            return null;
         }
         var _loc2_:Object = this.getData()["Pet.xml"];
         if(!_loc2_[param1])
         {
            return null;
         }
         var _loc3_:PetConfigVO = new PetConfigVO();
         _loc3_.buildFormXML(_loc2_[param1]);
         buildSkill(_loc3_);
         return _loc3_;
      }
      
      public function getRoleConfigVoById(param1:int) : RoleConfigVO
      {
         var _loc3_:* = null;
         if(!dataIsObject)
         {
            return null;
         }
         var _loc2_:Object = this.getData()["Role.xml"];
         if(_loc2_[param1])
         {
            return parse2(_loc2_[param1]);
         }
         return null;
      }
      
      public function getHorseConfigVOById(param1:int) : HorseConfigVO
      {
         if(!dataIsObject)
         {
            return null;
         }
         var _loc3_:Object = this.getData()["Horse.xml"];
         if(!_loc3_[param1])
         {
            return null;
         }
         var _loc5_:FightAttributeProxy = facade.retrieveProxy("FightAttributeProxy") as FightAttributeProxy;
         var _loc4_:HorseConfigVO = new HorseConfigVO();
         _loc4_.buildFormXML(_loc3_[param1]);
         var _loc2_:FightAttributeVO = _loc5_.getFightAttributeByRoleId(_loc4_.id);
         _loc4_.fightConfig = _loc2_;
         if(!_loc2_)
         {
            throw new Error("FightAttribute找不到=" + _loc4_.id);
         }
         buildSkill(_loc4_);
         return _loc4_;
      }
      
      public function getNPCConfigVoById(param1:int) : NpcConfigVO
      {
         if(!dataIsObject)
         {
            return null;
         }
         var _loc2_:Object = this.getData()["Npc.xml"];
         if(!_loc2_[param1])
         {
            return null;
         }
         var _loc3_:NpcConfigVO = new NpcConfigVO();
         _loc3_.buildFormXML(_loc2_[param1]);
         return _loc3_;
      }
   }
}

