package models.vo.pet
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.StringUtils;
   import com.game.utils.VoBasic;
   import models.managers.BattleModelManager;
   import models.vo.PetConfigVO;
   import modules.pet.model.PetModelManager;
   import viewers.entitys.man.pets.PetEntity;
   
   public class PetInfoVo extends VoBasic
   {
      
      public var petItemVo:PetItemVo;
      
      public var petEquipVo:PetEquipVo;
      
      public var petSkillVos:Array;
      
      private var _petConfigVo:PetConfigVO;
      
      public var isDie:Boolean = false;
      
      public var hp:int;
      
      public var data:Object;
      
      public function PetInfoVo()
      {
         super();
      }
      
      public function get petConfigVo() : PetConfigVO
      {
         if(_petConfigVo == null)
         {
            resetPetConfigVo();
            return _petConfigVo;
         }
         return _petConfigVo;
      }
      
      public function getSkillvo(param1:int) : PetSkillVo
      {
         for each(var _loc2_:PetSkillVo in petSkillVos)
         {
            if(_loc2_.skillId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function resetPetConfigVo() : void
      {
         _petConfigVo = null;
         _petConfigVo = PetModelManager.getIns().getPetConfigById(petItemVo.id);
         _petConfigVo.buildFromObject(petItemVo);
         _petConfigVo = _petConfigVo.clone() as PetConfigVO;
         petEquipVo.update();
      }
      
      private function useBattlePetAttribute() : void
      {
         var _loc1_:PetEntity = null;
         var _loc3_:int = _petConfigVo.id;
         for each(var _loc2_:ICollide in BattleModelManager.getIns().getCamp1())
         {
            _loc1_ = _loc2_ as PetEntity;
            if(_loc1_)
            {
               if(_loc1_.userVo.configVo.id == _loc3_)
               {
                  _petConfigVo.buildFromObject(_loc1_.userVo);
               }
            }
         }
      }
      
      public function addExp(param1:int) : void
      {
         if(petItemVo)
         {
            petItemVo.exp += param1;
         }
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc4_:PetSkillVo = null;
         petItemVo = new PetItemVo();
         petItemVo.buildFromObject(param1);
         petSkillVos.length = 0;
         var _loc2_:Object = param1.fightSkills;
         for(var _loc3_:String in _loc2_)
         {
            _loc5_ = _loc2_[_loc3_];
            _loc4_ = new PetSkillVo();
            _loc4_.buildFromObject(_loc5_);
            _loc4_.cd = NaN;
            if(_loc5_.type == "passive")
            {
               _loc4_.calcMethod(petItemVo);
               petSkillVos.push(_loc4_);
            }
            else
            {
               petSkillVos.unshift(_loc4_);
            }
         }
         resetPetConfigVo();
         this.hp = this._petConfigVo.hpMax;
      }
      
      public function get hasAoYiSkill() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < petSkillVos.length)
         {
            if(petSkillVos[_loc1_].skillId == petConfigVo.aoyiSkill)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function getSkillVoById(param1:int) : PetSkillVo
      {
         var _loc3_:int = 0;
         var _loc2_:PetSkillVo = null;
         _loc3_ = 0;
         while(_loc3_ < petSkillVos.length)
         {
            _loc2_ = petSkillVos[_loc3_];
            if(_loc2_.skillId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function skillUpgrade(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PetSkillVo = null;
         _loc3_ = 0;
         while(_loc3_ < petSkillVos.length)
         {
            _loc2_ = petSkillVos[_loc3_];
            if(_loc2_.skillId == param1)
            {
               _loc2_.level++;
               break;
            }
            _loc3_++;
         }
      }
      
      public function get name() : String
      {
         return petItemVo.newName != "" ? StringUtils.filterChatContent(petItemVo.newName) : petConfigVo.name;
      }
   }
}

