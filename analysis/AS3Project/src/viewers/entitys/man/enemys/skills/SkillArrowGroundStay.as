package viewers.entitys.man.enemys.skills
{
   import com.game.utils.Vector2D;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillArrowGroundStay extends SkillEntity
   {
      
      private var ro:*;
      
      private var dis:Vector2D;
      
      public function SkillArrowGroundStay(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         ro = this.display.rotation;
         this.shootEnd();
      }
      
      override protected function reSetSk2(param1:SkillEntity) : void
      {
         super.reSetSk2(param1);
      }
      
      override protected function reSetSkc2(param1:SkillConfigVO) : void
      {
         super.reSetSkc2(param1);
         param1.arrow = 1;
         param1.shootTime = 330 - this._shootNowTime;
         dis = new Vector2D(param1.shootSpeedX,param1.shootSpeedY);
      }
      
      override protected function toNext() : void
      {
         if(_cleared)
         {
            return;
         }
         var _loc2_:SkillConfigVO = getSkillconfig2();
         reSetSkc2(_loc2_);
         var _loc1_:SkillEntity = addSKillEntity(this.skillConfigVo.assetLink[0],_loc2_,this.position,false,this.userVo.campId,1,2,2,-1,SkillArrowGroundStay2,1);
         _loc1_.updateByBody(false);
         _loc1_.display.scaleX = 1;
         _loc1_.nowAnimation.scaleX = 1;
         _loc1_.display.rotation = dis.angle2;
      }
   }
}

