package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000920 extends PetEntity
   {
      
      public function P2000920()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:PlayerEntity = null;
         var _loc14_:int = 0;
         if(param1 == "effect1_1")
         {
            param4 = false;
            _loc15_ = this.userVo.getHatredEntity();
            if(_loc15_)
            {
               _loc14_ = param3.y;
               param3 = _loc15_.position.clone();
               param3.y = _loc14_;
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

