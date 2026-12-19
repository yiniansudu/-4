package viewers.entitys.man.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class WJSkill5 extends SkillEntity
   {
      
      private var shootNum:int;
      
      private var _isFirst:Boolean = true;
      
      private var _dirs:Array;
      
      private var _skTime:Array;
      
      public function WJSkill5(param1:String, param2:SkillConfigVO, param3:int)
      {
         this.shootNum = param3;
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         if(_isFirst == true)
         {
            if(_direction == 1)
            {
               _dirs = [-1,-1,1,1,-1,-1,1,1,-1];
               _skTime = [skillConfigVo.shootTime,skillConfigVo.shootTime / 2,skillConfigVo.shootTime / 2,skillConfigVo.shootTime,skillConfigVo.shootTime,skillConfigVo.shootTime / 2,skillConfigVo.shootTime / 2,skillConfigVo.shootTime];
            }
            else if(_direction == -1)
            {
               _dirs = [1,1,-1,-1,1,1,-1,-1,1];
               _skTime = [skillConfigVo.shootTime,skillConfigVo.shootTime / 2,skillConfigVo.shootTime / 2,skillConfigVo.shootTime,skillConfigVo.shootTime,skillConfigVo.shootTime / 2,skillConfigVo.shootTime / 2,skillConfigVo.shootTime,skillConfigVo.shootTime];
            }
            skillConfigVo.shootTime;
            _isFirst = false;
            shootNum = shootNum - 1;
         }
         if(_dirs.length == 0)
         {
            super.shootEnd();
            return;
         }
         _direction = _dirs.shift();
         shoot();
      }
      
      override public function updateDisplay() : void
      {
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
      }
   }
}

