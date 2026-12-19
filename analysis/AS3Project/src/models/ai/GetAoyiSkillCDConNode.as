package models.ai
{
   import com.game.engine.character.ActionState;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.ManEntity;
   
   public class GetAoyiSkillCDConNode extends GetSkill1CDConNode
   {
      
      public function GetAoyiSkillCDConNode()
      {
         super();
      }
      
      override protected function onExecute(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         if(!param1)
         {
            if(sk && sk.cd <= 0)
            {
               _loc2_ = true;
            }
         }
         super.onExecute(param1);
         if(_loc2_)
         {
            sk.cd = 0;
         }
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:SkillConfigVO = null;
         var _loc1_:Boolean = super.checkCondition();
         try
         {
            _loc2_ = ManEntity(this.input).userVo.configVo.skills[ActionState.getName(756)];
            if(_loc2_.level < 1)
            {
               _loc1_ = false;
            }
         }
         catch(error:Error)
         {
         }
         return _loc1_;
      }
      
      override protected function get sk() : Object
      {
         return getCD("aoyiSkill");
      }
   }
}

