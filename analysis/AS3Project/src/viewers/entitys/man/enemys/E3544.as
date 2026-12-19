package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3544 extends MonsterEntity
   {
      
      public function E3544()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:SkillConfigVO = null;
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "attack1_1")
         {
            _loc15_ = param2.clone();
            _loc15_.shootSpeedX = Math.cos(0.5235987755982988) * param2.shootSpeedX;
            _loc15_.shootSpeedY = Math.sin(0.5235987755982988) * param2.shootSpeedX;
            super.addSKillEntity(param1,_loc15_,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
            _loc15_ = param2.clone();
            _loc15_.shootSpeedX = Math.cos(-0.5235987755982988) * param2.shootSpeedX;
            _loc15_.shootSpeedY = Math.sin(-0.5235987755982988) * param2.shootSpeedX;
            super.addSKillEntity(param1,_loc15_,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         }
         return _loc14_;
      }
   }
}

