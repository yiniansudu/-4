package models.vo.horse
{
   import com.game.utils.StringUtils;
   import com.game.utils.VoBasic;
   import models.vo.HorseConfigVO;
   import models.vo.HorseVO;
   import modules.horse.model.HorseModelManager;
   
   public class HorseInfoVo extends VoBasic
   {
      
      public var horseItemVo:HorseItemVo;
      
      public var horseEquipVo:HorseEquipVo;
      
      public var horseSkillVos:Vector.<HorseSkillVo>;
      
      private var _horseConfigVo:HorseConfigVO;
      
      public var deleted:Boolean;
      
      public var horseVo:HorseVO;
      
      public var data:Object;
      
      public function HorseInfoVo()
      {
         super();
      }
      
      public function get horseConfigVo() : HorseConfigVO
      {
         if(_horseConfigVo == null)
         {
            resethorseConfigVo();
            return _horseConfigVo;
         }
         return _horseConfigVo;
      }
      
      public function resethorseConfigVo() : void
      {
         _horseConfigVo = null;
         _horseConfigVo = HorseModelManager.getIns().getHorseVoById(horseItemVo.id);
         horseItemVo.magRes = String(Number(horseItemVo.magRes) || _horseConfigVo.magRes);
         horseItemVo.toughness = String(Number(horseItemVo.toughness) || _horseConfigVo.toughness);
         horseItemVo.critical = String(Number(horseItemVo.critical) || _horseConfigVo.critical);
         horseItemVo.guardian = String(Number(horseItemVo.guardian) || _horseConfigVo.guardian);
         horseItemVo.hit = String(Number(horseItemVo.hit) || _horseConfigVo.hit);
         horseItemVo.dodge = String(Number(horseItemVo.dodge) || _horseConfigVo.dodge);
         horseItemVo.lucky = String(Number(horseItemVo.lucky) || _horseConfigVo.lucky);
         horseItemVo.phyDef = String(Number(horseItemVo.phyDef) || _horseConfigVo.phyDef);
         horseItemVo.reduceMagDef = String(Number(horseItemVo.reduceMagDef) || _horseConfigVo.reduceMagDef);
         _horseConfigVo.buildFromObject(horseItemVo);
         _horseConfigVo = _horseConfigVo.cloneHorseConfigVO();
         horseEquipVo.update();
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc4_:HorseSkillVo = null;
         horseItemVo.buildFromObject(param1);
         horseSkillVos = new Vector.<HorseSkillVo>();
         var _loc2_:Object = param1.fightSkills;
         for(var _loc3_:String in _loc2_)
         {
            _loc5_ = _loc2_[_loc3_];
            _loc4_ = new HorseSkillVo();
            _loc4_.buildFromObject(_loc5_);
            horseSkillVos.push(_loc4_);
         }
         resethorseConfigVo();
      }
      
      public function getSkillVoById(param1:int) : HorseSkillVo
      {
         var _loc3_:int = 0;
         var _loc2_:HorseSkillVo = null;
         _loc3_ = 0;
         while(_loc3_ < horseSkillVos.length)
         {
            _loc2_ = horseSkillVos[_loc3_];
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
         var _loc2_:HorseSkillVo = null;
         _loc3_ = 0;
         while(_loc3_ < horseSkillVos.length)
         {
            _loc2_ = horseSkillVos[_loc3_];
            if(_loc2_.skillId == param1)
            {
               _loc2_.level++;
               break;
            }
            _loc3_++;
         }
      }
      
      public function addExp(param1:int) : void
      {
         if(horseItemVo)
         {
            horseItemVo.exp += param1;
         }
      }
      
      public function get name() : String
      {
         return horseItemVo.newName != "" ? StringUtils.filterChatContent(horseItemVo.newName) : horseConfigVo.name;
      }
   }
}

