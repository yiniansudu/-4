package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.GameData;
   import models.GameEvent;
   import viewers.component.Trigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.enemys.E3027;
   import viewers.entitys.man.enemys.E3373;
   
   public class AreaTrigger100004 extends Trigger
   {
      
      private var items:Array;
      
      private var _in:Boolean;
      
      private var _ins:Array = [];
      
      private var camp1:Array = [];
      
      private var camp2:Array = [];
      
      private var _per:Number = 0;
      
      private var cd:Number = 0;
      
      private var baohu:Number = 0;
      
      public function AreaTrigger100004()
      {
         super();
         GameFrame.juggler.add(this);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.baohu > 0)
         {
            this.baohu -= param1;
            return;
         }
         if(this.cd > 0)
         {
            this.cd -= param1;
         }
         if(this.camp1.length > 0 && this.camp2.length < 1)
         {
            this._per += param1 / 1000 * this.properties.properties.growMyCamp;
         }
         else if(this.camp1.length < 1 && this.camp2.length > 0)
         {
            this._per += param1 / 1000 * this.properties.properties.growEnemyCamp;
         }
         else if(this.camp1.length < 1 && this.camp2.length < 1)
         {
            this._per += param1 / 1000 * this.properties.properties.growBoth;
         }
         if(this._per < -1)
         {
            this._per = -1;
         }
         if(this._per >= 1)
         {
            if(this.cd <= 0)
            {
               this.cd = this.properties.properties.cd * 1000;
               this.baohu = this.properties.properties.baohu * 1000;
            }
            this._per = 1;
         }
         if(GameData.stage)
         {
            GameData.stage.dispatchEvent(new GameEvent(this.properties.properties.eventName,[this.camp1.length,this.camp2.length,this._per,this.baohu > 0,this]));
         }
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         SimpleTextLog.getIns().log2("进入",param1);
         if(param1.userVo.charID == 3013 || param1.userVo.charID == 3083 || param1.userVo.charID == 3413 || param1.userVo.charID == 3407 || param1.userVo.charID == 3027 || param1.userVo.charID == 3506 || param1.userVo.charID == 3373 || param1.userVo.charID == 3380 || param1 is E3373 || param1 is E3027)
         {
            return;
         }
         this._in = true;
         if(param1.userVo.campId == 1)
         {
            this.camp1.push(param1.Id);
         }
         else if(param1.userVo.campId == 2)
         {
            this.camp2.push(param1.Id);
         }
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         SimpleTextLog.getIns().log2("退出",param1);
         var _loc2_:int = this.camp1.indexOf(param1.Id);
         if(_loc2_ > -1)
         {
            this.camp1.splice(_loc2_,1);
         }
         _loc2_ = this.camp2.indexOf(param1.Id);
         if(_loc2_ > -1)
         {
            this.camp2.splice(_loc2_,1);
         }
         if(this.camp1.length == 0 && this.camp2.length == 0)
         {
            this._in = false;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         GameFrame.juggler.remove(this);
      }
   }
}

