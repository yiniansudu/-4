package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4116 extends MonsterEntity
   {
      
      private var time_to_hide:int;
      
      private var currTime:int;
      
      public function E4116()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.time_to_hide = this.userVo.configVo.param2.time_to_hide;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(time_to_hide < 1)
         {
            time_to_hide = 4000;
         }
         this.isHide = true;
         this.display.visible = false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currTime > 0)
         {
            currTime -= param1;
            if(currTime <= 0)
            {
               this.isHide = true;
               this.Enabled = false;
               this.display.visible = false;
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         currTime = time_to_hide;
         this.Enabled = true;
         this.display.visible = true;
         this.isHide = false;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         currTime = time_to_hide;
         this.Enabled = true;
         this.isHide = false;
         this.display.visible = true;
      }
      
      override public function canCollide() : Boolean
      {
         return super.canCollide();
      }
   }
}

