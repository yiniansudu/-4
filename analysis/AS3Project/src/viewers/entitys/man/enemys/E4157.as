package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4157 extends MonsterEntity
   {
      
      public function E4157()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.isHide = true;
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
         this.userVo.isWuDi = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            destory();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         try
         {
            param1.x = this.body.position.x;
            param1.y = this.body.position.y - 11;
         }
         catch(error:Error)
         {
         }
      }
   }
}

