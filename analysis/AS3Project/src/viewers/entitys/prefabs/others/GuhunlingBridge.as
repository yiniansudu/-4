package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import models.vo.BodyUserData;
   import viewers.entitys.others.CheckBirthDead;
   import viewers.entitys.prefabs.WTrigger;
   
   public class GuhunlingBridge extends WTrigger
   {
      
      private var time:Number = 0;
      
      private var check:CheckBirthDead;
      
      private var cd:int = 0;
      
      private var breakGrounds:Array;
      
      public function GuhunlingBridge(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         if(this.objvo.properties.hasOwnProperty("births"))
         {
            check = new CheckBirthDead(this.objvo);
         }
         this.cd = this.objvo.properties.breakCd || 1;
         this.breakGrounds = this.objvo.properties.breakGrounds.split(",");
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         if(this.check && this.check.deleted && this.cd <= 0)
         {
         }
         this.cd = this.objvo.properties.breakCd || 1;
      }
      
      override protected function onExit() : void
      {
         super.onExit();
         this.cd = 0;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         this.time += param1;
         if(this.check)
         {
            if(!check.deleted)
            {
               this.check.advanceTime(param1);
            }
            else if(this.cd > 0)
            {
               this.cd -= param1;
               if(this.cd <= 0)
               {
                  this.PlayAni("break");
                  activeObj(this.breakGrounds,false);
                  if(this.rigid)
                  {
                     this.rigid.Destroy();
                     this.rigid = null;
                  }
               }
            }
         }
         if(this.time >= 1000)
         {
            this.time -= 1000;
         }
      }
   }
}

