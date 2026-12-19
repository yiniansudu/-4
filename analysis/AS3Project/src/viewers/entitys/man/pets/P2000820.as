package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class P2000820 extends PetEntity
   {
      
      private var skillConfigVo2:SkillConfigVO;
      
      private var shootSpeedX3:Number;
      
      public function P2000820()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         var _loc6_:ManEntity = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:Vector2D = null;
         super.skill2();
         if(!skillConfigVo2)
         {
            skillConfigVo2 = skillConfigVo;
            skillConfigVo2.shootFrame = -1;
            skillConfigVo2.shootTime = 400;
            skillConfigVo2.shootThrough = 1;
            skillConfigVo2.alone = 1;
         }
         var _loc3_:int = 17;
         var _loc7_:int = 54;
         var _loc1_:int = 3;
         var _loc11_:int = (_loc7_ - _loc3_) / _loc1_;
         var _loc4_:int = _loc1_ * _loc11_;
         var _loc2_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         MathUtil.randArr(_loc2_);
         var _loc10_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc5_];
            if(_loc6_)
            {
               if(!(_loc6_.isDie || _loc6_.deleted))
               {
                  _loc10_.push(_loc6_);
               }
            }
            _loc5_++;
         }
         if(_loc10_.length > 0 && _loc10_.length < _loc1_)
         {
            while(_loc10_.length < _loc1_)
            {
               _loc10_.push(_loc10_[_loc10_.length - 1]);
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc8_ = new Vector2D();
            if(_loc10_.length > 0)
            {
               _loc6_ = _loc10_.shift();
               _loc8_.x = _loc6_.position.x;
            }
            else
            {
               _loc8_.x = BattleModelManager.getIns().viewPort.x + 940 * BattleModelManager.getIns().getRandom();
            }
            _loc8_.y = this.position.y;
            GameFrame.juggler.delayCall(addEffect2_1,(_loc3_ + _loc9_) * 33,_loc8_);
            _loc9_ += _loc11_;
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
            skillConfigVo.x = 121;
            skillConfigVo.y = -163;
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
   }
}

