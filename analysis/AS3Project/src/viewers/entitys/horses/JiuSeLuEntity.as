package viewers.entitys.horses
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class JiuSeLuEntity extends HorseEntity
   {
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function JiuSeLuEntity()
      {
         super();
      }
      
      override public function canJump3() : Boolean
      {
         return true;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
      }
      
      override protected function skill4() : void
      {
         var _loc1_:int = 0;
         super.skill4();
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            GameFrame.juggler.delayCall(addskill41,(16 + _loc1_ * 10) * 33);
            _loc1_++;
         }
      }
      
      private function addskill41() : void
      {
         var _loc5_:PlayerEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc6_:SkillConfigVO = this._skillConfigVo4.clone();
         var _loc7_:Vector2D = this.position.clone();
         var _loc3_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc3_ && _loc3_.length > 0)
         {
            _loc5_ = _loc3_[0];
         }
         if(_loc5_)
         {
            _loc7_ = _loc5_.position.clone();
            if(RoleConfigVO(_loc5_.manConfigVo).targetCenter)
            {
               _loc7_.x += _loc5_.direction * RoleConfigVO(_loc5_.manConfigVo).targetCenter.x;
               _loc7_.y -= RoleConfigVO(_loc5_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc5_.manConfigVo).targetCenter.y == 0)
               {
                  _loc7_.y -= 60;
               }
            }
            else
            {
               _loc7_.y -= 60;
            }
            if(this.body)
            {
               _loc7_.y -= 10;
            }
         }
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += this.direction * _loc6_.x;
         _loc2_.y += _loc6_.y;
         var _loc4_:Vector2D = _loc7_.subtract(_loc2_);
         _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc6_.shootSpeedX;
         _loc6_.shootSpeedX = Math.abs(Math.cos(_loc4_.angle) * _loc6_.shootSpeedX);
         var _loc1_:SkillEntity = addSKillEntity("effect4_1",_loc6_,this.position.clone(),true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc1_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc1_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Array = null;
         var _loc15_:PlayerEntity = null;
         if(param1 == "effect3_1")
         {
            _loc14_ = BattleModelManager.getIns().getManInNearViewByX(this,[]);
            if(_loc14_ && _loc14_.length > 0)
            {
               _loc15_ = _loc14_[0];
            }
            if(_loc15_)
            {
               param3 = _loc15_.position.clone();
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

