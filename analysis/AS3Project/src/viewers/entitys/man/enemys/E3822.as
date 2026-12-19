package viewers.entitys.man.enemys
{
   import flash.geom.Point;
   import models.ai.acs.SeekTargetAI;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3822 extends E3821
   {
      
      public function E3822()
      {
         super();
      }
      
      override protected function toseek() : void
      {
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc1_)
         {
            _loc1_ = this.getPlayer();
         }
         if(_loc1_)
         {
            _seekTargetAI = new SeekTargetAI(this,null,new Point());
         }
      }
   }
}

