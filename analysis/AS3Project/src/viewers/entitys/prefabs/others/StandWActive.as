package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import models.vo.BodyUserData;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WActive;
   import viewers.entitys.prefabs.WTrigger;
   
   public class StandWActive extends WActive
   {
      
      private var delayActive:int;
      
      private var bdOther:BodyUserData;
      
      private var triggerData:Array;
      
      private var triggerAni:String;
      
      public function StandWActive(param1:ObjectVO)
      {
         super(param1);
         this.triggerData = this.objvo.properties.triggerData.split(",");
         this.triggerAni = this.objvo.properties.triggerAni;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WTrigger = null;
         super.advanceTime(param1);
         if(this.delayActive > 0)
         {
            this.delayActive -= param1;
            if(this.delayActive <= 0)
            {
               super.onEnter(this.bdOther);
               this.active = false;
               _loc3_ = 0;
               while(_loc3_ < triggerData.length)
               {
                  _loc2_ = Prefab.getObjByName(this.triggerData[_loc3_]);
                  if(_loc2_ && !_loc2_.active)
                  {
                     _loc2_.active = true;
                     _loc2_.LoadRes(int(this.objvo.properties.triggerResourceId),triggerAni);
                     break;
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      override protected function onExit() : void
      {
         super.onExit();
         this.delayActive = 0;
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         if(this.objvo.properties.hasOwnProperty("delayActive"))
         {
            if(this.delayActive <= 0)
            {
               this.delayActive = this.objvo.properties.delayActive;
               this.bdOther = param1;
            }
            return;
         }
         super.onEnter(param1);
      }
   }
}

