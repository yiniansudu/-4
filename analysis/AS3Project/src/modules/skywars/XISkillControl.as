package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class XISkillControl extends SkillControl
   {
      
      public function XISkillControl(param1:SWSKillEntity, param2:String, param3:SkillConfigVO, param4:*, param5:Vector2D, param6:Vector2D, param7:int, param8:RigidBody)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function Oncollide() : void
      {
         super.Oncollide();
      }
   }
}

