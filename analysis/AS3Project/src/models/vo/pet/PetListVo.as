package models.vo.pet
{
   import com.game.utils.VoBasic;
   import models.configs.CommonConfig;
   import modules.pet.model.PetModelManager;
   
   public class PetListVo extends VoBasic
   {
      
      public var itemCount:int;
      
      private var _petInfoVos:Vector.<PetInfoVo> = new Vector.<PetInfoVo>();
      
      public function PetListVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = param1.pets;
         for(var _loc2_:String in _loc4_)
         {
            _loc3_ = _loc4_[_loc2_];
            pushPetInfoVo(_loc3_);
         }
      }
      
      private function pushPetInfoVo(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc4_:PetSkillVo = null;
         var _loc6_:PetInfoVo = new PetInfoVo();
         _loc6_.petItemVo = new PetItemVo();
         _loc6_.petSkillVos = [];
         _loc6_.petItemVo.buildFromObject(param1);
         _loc6_.petEquipVo = new PetEquipVo();
         _loc6_.petEquipVo.petInfoVo = _loc6_;
         _loc6_.petEquipVo.buildFromObject(param1.equipments);
         var _loc2_:Object = param1.fightSkills;
         for(var _loc3_:String in _loc2_)
         {
            _loc5_ = _loc2_[_loc3_];
            _loc4_ = new PetSkillVo();
            _loc4_.buildFromObject(_loc5_);
            if(_loc5_.type == "passive")
            {
               _loc4_.calcMethod(_loc6_.petItemVo);
               _loc6_.petSkillVos.push(_loc4_);
            }
            else
            {
               _loc6_.petSkillVos.unshift(_loc4_);
            }
         }
         _loc6_.hp = _loc6_.petConfigVo.hpMax;
         _petInfoVos.push(_loc6_);
      }
      
      public function sortHandler() : void
      {
         _petInfoVos.sort((function():*
         {
            var sortHandler1:Function;
            return sortHandler1 = function(param1:PetInfoVo, param2:PetInfoVo):*
            {
               if(param2.petItemVo.status == 0 && param2.petItemVo.status == param1.petItemVo.status)
               {
                  return PetModelManager.getIns().petTotalFight(param2) - PetModelManager.getIns().petTotalFight(param1);
               }
               return param2.petItemVo.status - param1.petItemVo.status;
            };
         })());
      }
      
      public function get petInfoVos() : Vector.<PetInfoVo>
      {
         return _petInfoVos;
      }
      
      public function getPetInfoVoByEntityId(param1:String) : PetInfoVo
      {
         var _loc2_:Array = null;
         var _loc3_:PetInfoVo = null;
         var _loc4_:int = 0;
         if(param1.indexOf(";") > 0)
         {
            _loc2_ = param1.split(";");
            param1 = _loc2_[0];
         }
         _loc4_ = 0;
         while(_loc4_ < _petInfoVos.length)
         {
            _loc3_ = _petInfoVos[_loc4_];
            if(_loc3_.petItemVo.entityId == param1)
            {
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getPetInfoVoById(param1:int) : PetInfoVo
      {
         var _loc2_:PetInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _petInfoVos.length)
         {
            _loc2_ = _petInfoVos[_loc3_];
            if(_loc2_.petItemVo.id == param1)
            {
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function resetPetRest(param1:int) : void
      {
         var _loc2_:PetInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _petInfoVos.length)
         {
            _loc2_ = _petInfoVos[_loc3_];
            if(_loc2_.petItemVo.status == param1)
            {
               _loc2_.petItemVo.status = 0;
               break;
            }
            _loc3_++;
         }
      }
      
      public function addPetInfo(param1:Object) : void
      {
         removePetInfoVoByEntityId(param1.entityId);
         pushPetInfoVo(param1);
      }
      
      public function removePetInfoVoByEntityId(param1:String) : void
      {
         var _loc2_:PetInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _petInfoVos.length)
         {
            _loc2_ = _petInfoVos[_loc3_];
            if(_loc2_.petItemVo.entityId == param1)
            {
               _petInfoVos.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function addFightExp(param1:int) : void
      {
         var _loc2_:PetInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _petInfoVos.length)
         {
            _loc2_ = _petInfoVos[_loc3_];
            if(_loc2_.petItemVo.status != 0)
            {
               if(_loc2_.petItemVo.level < CommonConfig.levelMax)
               {
                  _loc2_.addExp(param1);
               }
            }
            _loc3_++;
         }
      }
   }
}

