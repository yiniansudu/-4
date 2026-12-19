package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.managers.BuffModelManager;
   import models.vo.UserVO;
   import nape.phys.Body;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class OutDeleteBuffEntity extends Trigger
   {
      
      private var buffid:int;
      
      private var time:int;
      
      public function OutDeleteBuffEntity(param1:Rectangle, param2:int, param3:int)
      {
         super();
         this.time = param3;
         this.buffid = param2;
         this.properties = new ObjectVO();
         this.properties.properties = new Dictionary();
         this.properties.properties.deletedAtTriggerAfter = "0";
         var _loc4_:Body = BattleMap.Ins.map.createJITrigger(param1);
         this.setPhysicsBody(_loc4_);
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         var _loc2_:UserVO = null;
         super.outTrigger(param1);
         if(param1)
         {
            _loc2_ = param1.userVo;
         }
         if(_loc2_ && _loc2_.campId == 1)
         {
            if(time == 0)
            {
               devLocal_delBuff(_loc2_);
            }
            else
            {
               GameFrame.juggler.delayCall(devLocal_delBuff,time,_loc2_);
            }
         }
      }
      
      private function devLocal_delBuff(param1:UserVO) : void
      {
         BuffModelManager.getIns().delByconfigId(param1.entitieId,this.buffid);
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc2_:UserVO = null;
         if(param1)
         {
            _loc2_ = param1.userVo;
         }
         if(_loc2_ && _loc2_.campId == 1)
         {
         }
         super.trigger(param1);
      }
   }
}

