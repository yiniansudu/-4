package viewers.entitys.man.skills.nz2
{
   import com.game.engine.utils.SimpleTextLog;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class NZ2Attack1 extends SkillEntity
   {
      
      private var shootNum:int;
      
      private var _isReadyNext:Boolean;
      
      public function NZ2Attack1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_isReadyNext)
         {
            _isReadyNext = false;
            shootNum = shootNum + 1;
            _isShoot = true;
            _shootNowTime = 0;
            _shootTotalTime = skillConfigVo.shootTime;
            _shootVel.setxy(_shootVel.x * -1,_shootVel.y * -1);
            onShootByVel(_shootVel);
            updateBodyVelocity(_shootVel);
         }
         super.advanceTime(param1);
      }
      
      override protected function shootEnd() : void
      {
         if(shootNum >= 1)
         {
            SimpleTextLog.getIns().log2("xxxxxxxxxxxxxxx",this.position.x);
            super.shootEnd();
            return;
         }
         _body.velocity.setxy(0,0);
         SimpleTextLog.getIns().log2("xxxxxxxxxxxxxxx",this.position.x);
         _isReadyNext = true;
      }
      
      override public function toWalk() : void
      {
      }
   }
}

