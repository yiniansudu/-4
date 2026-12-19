package models.vo.pet
{
   import com.game.utils.VoBasic;
   import models.managers.ManModelManager;
   import models.vo.PetConfigVO;
   import modules.pet.model.PetModelManager;
   
   public class PetSkillVo extends VoBasic
   {
      
      public var skillId:int;
      
      public var level:int;
      
      public var type:String;
      
      public var commonAttribute:String;
      
      public var commonValue:Number;
      
      public var commonTime:Number;
      
      public var describe:String;
      
      public var cd:Number;
      
      public function PetSkillVo()
      {
         super();
      }
      
      public function calcMethod(param1:PetItemVo) : void
      {
         var _loc6_:Number = NaN;
         var _loc7_:PetPerksVo = PetModelManager.getIns().getPetPerksById(skillId);
         var _loc3_:int = _loc7_.parameterType == 1 ? param1.bone : param1.wakan;
         var _loc5_:PetConfigVO = ManModelManager.getIns().getPetConfigById(param1.id);
         commonAttribute = _loc7_.attributeT1;
         var _loc2_:String = "";
         var _loc4_:Array = _loc7_.describe.split("：");
         if(_loc7_.type == 0)
         {
            commonValue = (_loc7_.parameterV1 + _loc7_.parameterV2 * (_loc5_.grow + 1)) * _loc3_ * 0.1;
            _loc6_ = getValue(_loc4_[1]);
            describe = _loc4_[0] + _loc2_ + _loc6_ + _loc4_[1];
            param1[commonAttribute] = Number(param1[commonAttribute]) + commonValue;
         }
         else
         {
            commonTime = Math.floor(8 + 13 * (_loc5_.grow + 1) * param1.bone * 0.1);
            commonValue = (_loc7_.parameterV1 + _loc7_.parameterV2 * (_loc5_.grow + 1)) * param1.wakan * 0.1;
            _loc6_ = getValue(_loc4_[1]);
            describe = _loc4_[0] + _loc2_ + _loc6_ + _loc4_[1] + commonTime + _loc4_[2];
         }
         describe = describe;
      }
      
      public function getValue(param1:String) : int
      {
         var _loc2_:Number = commonValue;
         if(param1 == "%")
         {
            if(_loc2_ < 0.01)
            {
               _loc2_ = 0.01;
            }
            _loc2_ = Math.round(_loc2_ * 100);
         }
         else
         {
            _loc2_ = Math.round(_loc2_);
            if(_loc2_ < 1)
            {
               _loc2_ = 1;
            }
         }
         return _loc2_;
      }
      
      public function get order() : int
      {
         return skillId;
      }
   }
}

