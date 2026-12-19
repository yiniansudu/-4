package viewers.entitys.man.enemys.skills
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3571_3 extends SkillEntity
   {
      
      public function Skill3571_3(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function checkInput() : void
      {
         if(_isShoot != false)
         {
            super.checkInput();
         }
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         GameFrame.juggler.delayCall(toNext,1500);
      }
      
      override protected function toNext() : void
      {
         var _loc1_:SkillConfigVO = getSkillconfig2();
         _loc1_.shootTime = -1;
         _loc1_.shootFrame = -1;
         _loc1_.assetLink = null;
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.arrow = 0;
         addSKillEntity("effect3_2",_loc1_,this.position,false,this.userVo.campId);
         destory();
         BattleModelManager.getIns().removeEntityByUid(Id,false);
      }
   }
}

