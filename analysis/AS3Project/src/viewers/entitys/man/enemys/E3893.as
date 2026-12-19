package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3893 extends MonsterEntity
   {
      
      public function E3893()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Number = NaN;
         if(param1 == "effect1_1")
         {
            _loc14_ = Math.random() * 3.141592653589793 * 2;
            param2.shootSpeedY = Math.cos(_loc14_) * param2.shootSpeedX;
            param2.shootSpeedX = Math.sin(_loc14_) * param2.shootSpeedX;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
   }
}

