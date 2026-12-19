package viewers.entitys.man.enemys.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class E3222_Attack extends SkillEntity
   {
      
      private var _isFirst:Boolean = true;
      
      private var _dirs:Array;
      
      private var shootNum:int;
      
      public function E3222_Attack(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         if(_isFirst == true)
         {
            if(_direction == 1)
            {
               _dirs = [-1];
            }
            else if(_direction == -1)
            {
               _dirs = [1];
            }
            _isFirst = false;
         }
         if(_dirs.length == 0)
         {
            super.shootEnd();
            return;
         }
         _direction = _dirs.shift();
         shoot();
      }
   }
}

