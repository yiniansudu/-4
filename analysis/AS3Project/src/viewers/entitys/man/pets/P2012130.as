package viewers.entitys.man.pets
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   
   public class P2012130 extends PetEntity
   {
      
      private var changeSkillIds:Array;
      
      private var _changeSkillIds:Array;
      
      private var changeSkillTime:int;
      
      private var changeTimeMax:int;
      
      public function P2012130()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.changeSkillIds = this.userVo.configVo.param2.changeSkillIds;
               this.changeTimeMax = this.userVo.configVo.param2.changeTime;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.changeSkillTime > 0)
         {
            this.changeSkillTime -= param1;
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:* = 0;
         var _loc2_:int = 0;
         _skillConfigVo = getSkillConfigVo(_actionState);
         if(_actionState == 71 || _actionState == 72 || _actionState == 73 || _actionState == 74)
         {
            if(this.changeSkillTime > 0 && this.changeSkillIds)
            {
               if(!_changeSkillIds)
               {
                  _changeSkillIds = [];
               }
               _loc1_ = -1;
               _loc2_ = 0;
               while(_loc2_ < this.changeSkillIds.length)
               {
                  if(_skillConfigVo.id == this.changeSkillIds[_loc2_][0])
                  {
                     if(!_changeSkillIds[_loc2_])
                     {
                        _changeSkillIds[_loc2_] = [_skillConfigVo];
                     }
                     _loc1_ = _loc2_;
                     break;
                  }
                  _loc2_++;
               }
               if(_loc1_ != -1)
               {
                  if(!_changeSkillIds[_loc1_][1])
                  {
                     _changeSkillIds[_loc1_][1] = SkillModelManager.getIns().getSkillConfigVOByID(this.changeSkillIds[_loc1_][1]).clone();
                  }
                  _skillConfigVo = _changeSkillIds[_loc1_][1];
               }
            }
         }
         return _skillConfigVo;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         this.changeSkillTime = this.changeTimeMax;
      }
   }
}

