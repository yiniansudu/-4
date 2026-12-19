package viewers.entitys.horses
{
   public class XWEntity extends HorseEntity
   {
      
      public function XWEntity()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         addSKillEntity("effect1_1",skillConfigVo,this.position,false,this.userVo.campId);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
   }
}

