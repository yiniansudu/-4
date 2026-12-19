package viewers.entitys.man.enemys.skills
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill2001330_aoyi extends SkillEntity
   {
      
      private var _currScale:Number = 0.01;
      
      public function Skill2001330_aoyi(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_nowAnimation)
         {
            this._currScale += param1 / 1000 * 3;
            if(this._currScale > 1)
            {
               this._currScale = 1;
            }
            _nowAnimation.scaleX = _nowAnimation.scaleY = this._currScale;
         }
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_nowAnimation)
         {
            _nowAnimation.scaleX = this._currScale;
            _nowAnimation.scaleY = this._currScale;
         }
      }
      
      override protected function shootEnd() : void
      {
         GameFrame.juggler.remove(this);
         clearShoot();
         if(_body)
         {
            this.updateBodyVelocity(new Vec2(0,0));
         }
         if(getType() != ManType.SKILL)
         {
         }
         GameFrame.juggler.delayCall(this.toIdle2,1000);
      }
      
      private function toIdle2() : void
      {
         this.toNext();
         destory();
         BattleModelManager.getIns().removeEntityByUid(Id,false);
      }
      
      override protected function toNext() : void
      {
         var _loc4_:SkillConfigVO = getSkillconfig2();
         _loc4_.shootTime = 1000;
         _loc4_.shootFrame = -1;
         _loc4_.assetLink = ["effect4_11","effect4_2"];
         _loc4_.x = 0;
         _loc4_.y = 0;
         _loc4_.arrow = 1;
         _loc4_.shootSpeedX = 350;
         _loc4_.alone = 1;
         _loc4_.shootThrough = 0;
         var _loc3_:Vector2D = this.getTarget();
         _loc3_ = _loc3_.clone();
         var _loc5_:Vector2D = new Vector2D(this.position.x + direction * 1,this.position.y);
         var _loc2_:Vector2D = _loc3_.subtract(_loc5_);
         _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.noDamge = true;
         var _loc1_:SkillEntity = addSKillEntity(_loc4_.assetLink[0],_loc4_,_loc5_,true,this.userVo.campId,1,2,2,-1,SkillArrowGround2,1);
         _loc1_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc1_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      private function getTarget() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += 0;
         _loc3_.y += 400;
         if(_loc2_)
         {
            _loc3_.x = _loc2_.position.x;
            _loc3_.y = _loc2_.position.y;
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
         }
         return _loc3_;
      }
   }
}

