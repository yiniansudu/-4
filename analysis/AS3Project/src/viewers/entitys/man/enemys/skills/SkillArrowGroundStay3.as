package viewers.entitys.man.enemys.skills
{
   import com.game.utils.Vector2D;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillArrowGroundStay3 extends SkillEntity
   {
      
      private var ro:*;
      
      private var dis:Vector2D;
      
      public function SkillArrowGroundStay3(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         var _loc3_:Number = NaN;
         super.handAnyCollided(param1,param2);
         ro = this.display.rotation;
         this.updateByDir(false);
         this.updateByBody(false);
         if(!(skp && skp.cfg.arrow == 0))
         {
            _loc3_ = Math.atan2(skillConfigVo.shootSpeedY,skillConfigVo.shootSpeedX);
            _loc3_ = _loc3_ * 180 / 3.141592653589793;
            display.rotation = _loc3_;
         }
      }
      
      override protected function shootEnd() : void
      {
         var _loc1_:Number = NaN;
         try
         {
            if(skp && skp.destroyDelay > 0)
            {
               this.updateByDir(false);
               this.updateByBody(false);
               _loc1_ = Math.atan2(skillConfigVo.shootSpeedY,skillConfigVo.shootSpeedX);
               _loc1_ = _loc1_ * 180 / 3.141592653589793;
               display.rotation = _loc1_;
            }
         }
         catch(error:Error)
         {
         }
         super.shootEnd();
      }
   }
}

