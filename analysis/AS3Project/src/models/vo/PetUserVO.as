package models.vo
{
   import models.managers.BuffModelManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetPerksVo;
   import models.vo.pet.PetSkillVo;
   import modules.pet.model.PetModelManager;
   
   public class PetUserVO extends UserVO
   {
      
      public var petInfo:PetInfoVo;
      
      public function PetUserVO()
      {
         super();
      }
      
      public function updateSkill(param1:PetInfoVo) : void
      {
         var _loc2_:String = null;
         var _loc5_:SkillConfigVO = null;
         this.petInfo = param1;
         for(_loc2_ in configVo.skills)
         {
            _loc5_ = configVo.skills[_loc2_];
            _loc5_.level = 0;
            _loc5_.level2 = 10;
            if(_loc2_.indexOf("ttack") > -1)
            {
               _loc5_.level = 1;
               _loc5_.level2 = 11;
            }
         }
         for each(var _loc3_:SkillConfigVO in this.configVo.skills)
         {
            if(_loc3_)
            {
               for each(var _loc4_:PetSkillVo in param1.petSkillVos)
               {
                  if(_loc4_.skillId == _loc3_.id)
                  {
                     _loc3_.level = _loc4_.level;
                     _loc3_.level2 = _loc4_.level + 10;
                     _loc3_.updateBuff();
                  }
               }
            }
         }
      }
      
      public function getCanReleaseBuffSkill(param1:int) : BuffConfigVO
      {
         var _loc4_:PetPerksVo = null;
         var _loc2_:BuffConfigVO = null;
         for each(var _loc3_:PetSkillVo in petInfo.petSkillVos)
         {
            if(_loc3_.type != "atk")
            {
               _loc4_ = PetModelManager.getIns().getPetPerksById(_loc3_.skillId);
               if(!_loc4_)
               {
                  throw new Error("找不到petPerks _PetSkillVo_skillid=" + _loc3_.skillId);
               }
               if(_loc4_.type == 1)
               {
                  if(isNaN(_loc3_.cd))
                  {
                     _loc3_.cd = _loc4_.cd;
                  }
                  _loc3_.cd -= param1;
                  if(_loc3_.cd <= 0)
                  {
                     _loc3_.cd = _loc4_.cd;
                     _loc2_ = new BuffConfigVO();
                     _loc2_.buildFromObject(BuffModelManager.getIns().getBuffById(_loc4_.buffId).cloneToObject());
                     _loc2_.describe = _loc4_.name + "：" + _loc3_.describe;
                     _loc2_.setAttributeV2(_loc3_.commonValue);
                     _loc2_.time = _loc3_.commonTime * 1000;
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      override public function updateHP(param1:Number, param2:Boolean, param3:Boolean = true) : void
      {
         super.updateHP(param1,param2);
         if(this.petInfo)
         {
            this.petInfo.hp = this.hp;
         }
      }
   }
}

