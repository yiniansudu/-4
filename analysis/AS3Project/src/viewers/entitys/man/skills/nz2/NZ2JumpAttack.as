package viewers.entitys.man.skills.nz2
{
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.NeZha2Entity;
   import viewers.entitys.man.SkillEntity;
   
   public class NZ2JumpAttack extends SkillEntity
   {
      
      private var shootNum:int;
      
      private var _isReadyNext:Boolean;
      
      private var man:NeZha2Entity;
      
      private var oldDir:int;
      
      public function NZ2JumpAttack(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         if(_isReadyNext)
         {
            _isReadyNext = false;
            shootNum = shootNum + 1;
            _isShoot = true;
            _shootNowTime = 0;
            _shootTotalTime = skillConfigVo.shootTime;
            if(this.man)
            {
               _loc2_ = Vec2.weak(this.man.position.x + this.skillConfigVo.x * this.oldDir,this.man.position.y + this.skillConfigVo.y).sub(this.body.position);
               _loc2_ = _loc2_.normalise();
               _shootVel.setxy(Math.abs(_shootVel.x) * _loc2_.x,Math.abs(_shootVel.x) * _loc2_.y);
            }
            else
            {
               _shootVel.setxy(_shootVel.x * -1,_shootVel.y * -1);
            }
            onShootByVel(_shootVel);
            updateBodyVelocity(_shootVel);
         }
         super.advanceTime(param1);
      }
      
      public function setMan(param1:NeZha2Entity) : void
      {
         this.man = param1;
         this.oldDir = this.man.direction;
      }
      
      override protected function shootEnd() : void
      {
         if(shootNum >= 1)
         {
            super.shootEnd();
            return;
         }
         _body.velocity.setxy(0,0);
         _isReadyNext = true;
      }
      
      override public function toWalk() : void
      {
      }
   }
}

