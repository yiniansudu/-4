package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import viewers.container.BattleMap;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class CheckGhostWTrigger extends WTrigger
   {
      
      private var currTime:Number = 0;
      
      private var conditionObjectNames:Array;
      
      private var delayTime:int;
      
      private var currDelay:Number;
      
      public function CheckGhostWTrigger(param1:ObjectVO)
      {
         super(param1);
         if(param1.properties.hasOwnProperty("conditionObjectNames"))
         {
            conditionObjectNames = param1.properties.conditionObjectNames.split(",");
         }
         if(param1.properties.hasOwnProperty("delayTime"))
         {
            delayTime = param1.properties.delayTime;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(!isNaN(currDelay) && currDelay >= 0)
         {
            currDelay -= param1;
            if(currDelay < 0)
            {
               _loc2_ = int(this.objvo.properties.completeObjectNames || -1);
               if(_loc2_ > -1)
               {
                  BattleMap.Ins.map.findEntityByTriggerID(_loc2_);
               }
               this.destroy();
            }
            return;
         }
         this.currTime += param1;
         if(this.currTime >= 1000)
         {
            this.currTime -= 1000;
            check();
         }
      }
      
      private function check() : void
      {
         var _loc3_:int = 0;
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         _loc3_ = 0;
         for(; _loc3_ < conditionObjectNames.length; _loc3_++)
         {
            _loc1_ = Prefab.getObjByName(conditionObjectNames[_loc3_]);
            if(!(_loc1_ is WTrigger))
            {
               if(!_loc1_)
               {
                  _loc1_ = BattleMap.Ins.map.getEntityByName(conditionObjectNames[_loc3_]);
                  if(_loc1_)
                  {
                     try
                     {
                        if(_loc1_.isComplete)
                        {
                           _loc2_++;
                        }
                     }
                     catch(error:Error)
                     {
                        continue;
                     }
                  }
               }
            }
         }
         if(_loc2_ >= conditionObjectNames.length)
         {
            this.currDelay = delayTime;
         }
      }
   }
}

