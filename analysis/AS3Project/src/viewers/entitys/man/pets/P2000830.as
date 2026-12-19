package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   
   public class P2000830 extends PetEntity
   {
      
      private var skillConfigVo2:SkillConfigVO;
      
      private var shootSpeedX3:Number;
      
      private var _aoyiSkill:SkillConfigVO;
      
      public function P2000830()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(currentActionState == 73)
         {
            skillConfigVo.gravity = 0;
            skillConfigVo.arrow = 1;
            if(isNaN(shootSpeedX3))
            {
               shootSpeedX3 = skillConfigVo.shootSpeedX;
               if(shootSpeedX3 == -1)
               {
                  shootSpeedX3 = 1000;
               }
            }
            _loc3_ = this.userVo.getHatredEntity();
            _loc2_ = BattleModelManager.getIns().getManInNearViewByX(this,[]);
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(this.direction == 1)
               {
                  if(_loc2_[_loc6_].position.x >= this.position.x)
                  {
                     _loc3_ = _loc2_[_loc6_];
                     break;
                  }
               }
               else if(this.direction == -1)
               {
                  if(_loc2_[_loc6_].position.x < this.position.x)
                  {
                     _loc3_ = _loc2_[_loc6_];
                     break;
                  }
               }
               _loc6_++;
            }
            _loc5_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc3_)
            {
               _loc5_ = _loc3_.position.clone();
               if(RoleConfigVO(_loc3_.manConfigVo).targetCenter)
               {
                  _loc5_.x += _loc3_.direction * RoleConfigVO(_loc3_.manConfigVo).targetCenter.x;
                  _loc5_.y -= RoleConfigVO(_loc3_.manConfigVo).targetCenter.y;
               }
            }
            _loc4_ = this.position.clone();
            _loc4_.x = _loc4_.x + this.direction * this.skillConfigVo.x;
            _loc4_.y += this.skillConfigVo.y;
            _loc1_ = _loc5_.subtract(_loc4_);
            skillConfigVo.shootSpeedX = Math.abs(shootSpeedX3 * Math.cos(_loc1_.angle));
            skillConfigVo.shootSpeedY = shootSpeedX3 * Math.sin(_loc1_.angle);
            skillConfigVo.shootTime = Math.abs(_loc1_.length) / (skillConfigVo.shootSpeedX / 1000) / 3;
            if(skillConfigVo.shootTime < 33 || isNaN(skillConfigVo.shootTime))
            {
               skillConfigVo.shootTime = 33;
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Vector2D = null;
         super.skill2();
         if(!skillConfigVo2)
         {
            skillConfigVo2 = skillConfigVo;
            skillConfigVo2.shootFrame = -1;
            skillConfigVo.shootTime = 400;
            skillConfigVo.shootThrough = 1;
            skillConfigVo.alone = 1;
         }
         var _loc2_:int = 13;
         var _loc1_:int = 7;
         var _loc3_:int = _loc1_ * 5;
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new Vector2D();
            _loc4_.x = BattleModelManager.getIns().viewPort.x + 940 * BattleModelManager.getIns().getRandom();
            _loc4_.y = this.position.y;
            GameFrame.juggler.delayCall(addEffect2_1,(_loc2_ + _loc5_) * 33,_loc4_);
            _loc5_ += 5;
         }
      }
      
      private function addEffect2_1(param1:Vector2D) : void
      {
         if(currentActionState != 72 || isDie || deleted)
         {
            return;
         }
         this.addSKillEntity(skillConfigVo2.assetLink[0],skillConfigVo2,param1,false,this.userVo.campId);
      }
      
      override protected function aoyiSkill() : void
      {
         super.aoyiSkill();
         if(!_aoyiSkill)
         {
            _aoyiSkill = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addAoyiSkill1,1000);
      }
      
      private function addAoyiSkill1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Vector2D = this.position.clone();
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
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
            if(this.body)
            {
               this.body.position = new Vec2(_loc3_.x,_loc3_.y);
            }
         }
      }
   }
}

