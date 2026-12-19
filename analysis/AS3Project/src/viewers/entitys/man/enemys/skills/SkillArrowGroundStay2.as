package viewers.entitys.man.enemys.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillArrowGroundStay2 extends SkillEntity
   {
      
      private var ro:*;
      
      private var dis:Vector2D;
      
      public function SkillArrowGroundStay2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
   }
}

