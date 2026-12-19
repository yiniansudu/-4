package modules.question.model
{
   import models.vo.module.ItemVoManager;
   import models.vo.module.QuestionVo;
   
   public class ResultVo extends SurvivalAttrVo
   {
      
      public var describe:String;
      
      public var integral:int;
      
      public var type:int;
      
      public var currentScore:int;
      
      public var prevScore:int;
      
      public function ResultVo()
      {
         super();
      }
      
      public function get attr() : String
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         var _loc1_:String = "";
         if(integral != 0)
         {
            _loc3_.push("生存积分" + (integral > 0 ? "+" : "") + integral);
         }
         if(health != 0)
         {
            _loc3_.push("健康" + (health > 0 ? "+" : "") + health);
         }
         if(power != 0)
         {
            _loc3_.push("战力" + (power > 0 ? "+" : "") + power);
         }
         if(wisdom != 0)
         {
            _loc3_.push("智慧" + (wisdom > 0 ? "+" : "") + wisdom);
         }
         if(charm != 0)
         {
            _loc3_.push("魅力" + (charm > 0 ? "+" : "") + charm);
         }
         if(luck != 0)
         {
            _loc3_.push("运气" + (luck > 0 ? "+" : "") + luck);
         }
         if(smart != 0)
         {
            _loc3_.push("灵巧" + (smart > 0 ? "+" : "") + smart);
         }
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ += _loc3_[_loc2_];
            if(_loc2_ < _loc3_.length - 1)
            {
               _loc1_ += "，";
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function update(param1:Object) : void
      {
         var _loc2_:QuestionVo = ItemVoManager.getIns().getQuestionId(param1.curQuestionId);
         type = param1.isTrue == true ? 1 : 2;
         if(type == 1)
         {
            describe = _loc2_["result" + int(param1.answer) + "Suc"];
         }
         else
         {
            describe = _loc2_["result" + int(param1.answer) + "Fail"];
         }
      }
   }
}

