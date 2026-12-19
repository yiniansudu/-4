package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3370 extends MonsterEntity
   {
      
      public function E3370()
      {
         super();
      }
      
      override protected function skill3() : void
      {
         skillConfigVo.level = -2;
         super.skill3();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = null;
         if(param1 == "effect3_1")
         {
            param3.x = this.screenRange.x + 112 + 250 + Math.random() * 490;
            param3.y = 450 + (Math.random() * 200 - 150);
         }
         _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect3_1")
         {
            _loc14_.setLayerIndex(1000);
         }
         return _loc14_;
      }
   }
}

