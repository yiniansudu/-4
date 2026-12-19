package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3357 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3357()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc3_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
         }
         var _loc1_:Vector2D = this.position.subtract(_loc3_);
         _skillConfigVo2.shootSpeedX = Math.abs(_loc1_.x) / (_skillConfigVo2.shootTime / 1000) / 3;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = null;
         if(param1 == "effect2_1")
         {
            _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,SkillArrowGround,param11,param12);
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 2048;
         }
         else
         {
            _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         }
         return _loc14_;
      }
   }
}

