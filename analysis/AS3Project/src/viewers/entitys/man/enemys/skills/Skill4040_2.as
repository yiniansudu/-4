package viewers.entitys.man.enemys.skills
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.ManConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill4040_2 extends SkillEntity
   {
      
      private var _backTime:int = -1;
      
      private var _stayTime:int = -1;
      
      private var doingIndex:int = -1;
      
      private var skill2_back:Object;
      
      public function Skill4040_2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
         this.skill2_back = [[200],[100,0,-300],[0,1000,0]];
         if(this.userVo.configVo.param2)
         {
            if(this.userVo.configVo.param2.skill2)
            {
               this.skill2_back = this.userVo.configVo.param2.skill2.back;
            }
         }
      }
      
      override protected function shootEnd() : void
      {
         if(doingIndex == -1)
         {
            clearShoot();
            keyboard.reset();
            keyControl.reset();
            doingIndex = 0;
            _stayTime = this.skill2_back[0][0];
         }
         else if(doingIndex == 1)
         {
            _backTime = 1;
         }
         else if(doingIndex == 2)
         {
            destory();
            BattleModelManager.getIns().removeEntityByUid(Id,false);
         }
      }
      
      override public function toIdle() : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc5_:int = 0;
         var _loc2_:Number = NaN;
         super.advanceTime(param1);
         if(_stayTime > 0)
         {
            _stayTime -= param1;
            if(_stayTime <= 0)
            {
               _stayTime = 0;
               _isShoot = true;
               skillConfigVo.shootSpeedX = this.skill2_back[1][1];
               skillConfigVo.shootSpeedY = this.skill2_back[1][2];
               shoot2(this.skill2_back[1][0]);
               doingIndex = 1;
            }
         }
         if(_backTime > 0)
         {
            _backTime -= param1;
            if(_backTime <= 0)
            {
               skillConfigVo.shootSpeedX = this.skill2_back[2][1];
               skillConfigVo.shootSpeedY = 0;
               _loc3_ = this.par;
               _loc3_.y -= 60;
               _loc4_ = _loc3_.subtract(this.position);
               _loc5_ = _loc4_.length;
               _loc2_ = Math.abs(_loc5_ / skillConfigVo.shootSpeedX * 1000 / 3);
               _loc4_.normalize();
               skillConfigVo.shootSpeedY = skillConfigVo.shootSpeedX * Math.sin(_loc4_.angle);
               skillConfigVo.shootSpeedX *= Math.cos(_loc4_.angle);
               shoot2(_loc2_);
               doingIndex = 2;
            }
         }
      }
      
      private function get par() : Vector2D
      {
         var _loc2_:Vector2D = Vector2D.zero;
         var _loc1_:Entity = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId);
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         return _loc2_;
      }
      
      private function shoot2(param1:Number) : void
      {
         if(!_body || !skillConfigVo)
         {
            return;
         }
         var _loc2_:Vec2 = _body.velocity.copy();
         _loc2_.x = skillConfigVo.shootSpeedX;
         _loc2_.y = skillConfigVo.shootSpeedY;
         maxVelocity.x = Math.abs(skillConfigVo.shootSpeedX);
         maxVelocity.y = Math.abs(_loc2_.y);
         if(skillConfigVo.gravity == 1 && this is SkillEntity)
         {
            _body.gravMass = SkillEntity(this).gravMass;
            maxVelocity.y = 0;
         }
         else
         {
            setMaterial(0,0);
         }
         _isShoot = true;
         _shootNowTime = 0;
         _shootTotalTime = param1;
         _shootVel = _loc2_;
         onShootByVel(_loc2_);
         updateBodyVelocity(_loc2_);
      }
   }
}

