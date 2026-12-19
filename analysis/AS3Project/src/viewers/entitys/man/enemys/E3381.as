package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3381 extends MonsterEntity
   {
      
      public function E3381()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = skillConfigVo.clone();
         _loc1_.x = 0;
         _loc1_.y = -141;
         GameFrame.juggler.delayCall(addeff1,528,_loc1_,_loc2_,-1);
         _loc1_ = skillConfigVo.clone();
         _loc1_.x = 80;
         _loc1_.y = -180;
         _loc1_.shootSpeedX *= 1.6;
         _loc1_.shootTime *= 1.1;
         GameFrame.juggler.delayCall(addeff1,627,_loc1_,_loc2_,-1);
         _loc1_ = skillConfigVo.clone();
         _loc1_.x = 160;
         _loc1_.y = -220;
         _loc1_.shootSpeedX *= 2.2;
         _loc1_.shootTime *= 1.2;
         GameFrame.juggler.delayCall(addeff1,726,_loc1_,_loc2_,-1);
         _loc1_ = skillConfigVo.clone();
         _loc1_.x = 0;
         _loc1_.y = -141;
         GameFrame.juggler.delayCall(addeff1,528,_loc1_,_loc2_,1);
         _loc1_ = skillConfigVo.clone();
         _loc1_.x = 80;
         _loc1_.y = -180;
         _loc1_.shootSpeedX *= 1.6;
         _loc1_.shootTime *= 1.1;
         GameFrame.juggler.delayCall(addeff1,627,_loc1_,_loc2_,1);
         _loc1_ = skillConfigVo.clone();
         _loc1_.x = 160;
         _loc1_.y = -220;
         _loc1_.shootSpeedX *= 2.2;
         _loc1_.shootTime *= 1.2;
         GameFrame.juggler.delayCall(addeff1,726,_loc1_,_loc2_,1);
      }
      
      private function addeff1(param1:SkillConfigVO, param2:Vector2D, param3:int) : void
      {
         if(param1.assetLink)
         {
         }
         addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,null,param3);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override public function toWalk() : void
      {
      }
   }
}

