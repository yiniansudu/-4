package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3028 extends MonsterEntity
   {
      
      public function E3028()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillConfigVO = null;
         var _loc15_:int = 0;
         _loc15_ = 1;
         while(_loc15_ <= 2)
         {
            _loc14_ = param2.clone();
            _loc14_.shootSpeedY = -_loc15_ * 40;
            super.addSKillEntity(param1,_loc14_,param3,param4,param5,param6,param7,param8,param9);
            _loc15_++;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
         }
         super.onBeginSkil();
      }
   }
}

