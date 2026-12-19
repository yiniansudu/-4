package viewers.entitys.horses
{
   import models.constants.ManType;
   import viewers.entitys.man.SkillEntity;
   
   public class XSJEntity extends HorseEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      public function XSJEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         if(getType() != ManType.SKILL)
         {
         }
      }
   }
}

