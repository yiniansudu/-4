package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3578_1;
   
   public class E90086 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function E90086()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff1,1518);
      }
      
      private function addeff1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(_skillConfigVo1.assetLink[0],_skillConfigVo1,this.position.clone(),true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:Vector2D = null;
         var _loc15_:Vector2D = null;
         var _loc17_:Vector2D = null;
         var _loc18_:PlayerEntity = null;
         if(param1 == "effect1_1")
         {
            param2 = param2.clone();
            _loc18_ = this.getHatredEntity();
            if(_loc18_)
            {
               _loc16_ = _loc18_.position.clone();
               _loc16_.y = _loc16_.y - 60;
               _loc15_ = this.position.clone();
               _loc15_.x = _loc15_.x + param2.x * this.direction;
               _loc15_.y += param2.y;
               _loc17_ = _loc16_.subtract(_loc15_);
               param2.shootSpeedY = Math.sin(_loc17_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.cos(_loc17_.angle) * param2.shootSpeedX;
               param2.shootSpeedX = Math.abs(param2.shootSpeedX);
            }
            param10 = Skill3578_1;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

