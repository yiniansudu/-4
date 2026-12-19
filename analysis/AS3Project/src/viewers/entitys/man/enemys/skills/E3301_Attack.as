package viewers.entitys.man.enemys.skills
{
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.SkillEntity;
   
   public class E3301_Attack extends SkillEntity
   {
      
      private var _isFirst:Boolean = true;
      
      private var _dirs:Array;
      
      private var shootNum:int;
      
      public function E3301_Attack(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         if(_isFirst == false)
         {
            super.shootEnd();
            return;
         }
         if(_isFirst == true)
         {
            _isFirst = false;
         }
         shoot();
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         if(_isFirst == false)
         {
            param1.x *= -1;
            param1.y *= -1;
         }
         super.onShootByVel(param1);
      }
   }
}

