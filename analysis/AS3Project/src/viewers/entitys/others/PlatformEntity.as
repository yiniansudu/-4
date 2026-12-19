package viewers.entitys.others
{
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import nape.callbacks.InteractionCallback;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class PlatformEntity extends BattleItemEntity
   {
      
      public function PlatformEntity()
      {
         super();
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         var _loc2_:Number = NaN;
         super.handOnFloor(param1);
         var _loc3_:String = BodyUserData(param1.int1.castBody.userData.data).entity.userVo.type;
         if(_loc3_ == "role" || _loc3_ == ManType.HORSE)
         {
            BattleMap.Ins.onStopScreen(this.position.y);
            _loc2_ = this.position.y;
         }
      }
      
      private function check() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Entity = null;
         if(properties.properties.hasOwnProperty("dieByMonsterId"))
         {
            _loc1_ = Number(properties.properties.dieByMonsterId);
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc1_);
            if(_loc2_ && _loc2_.isDie)
            {
               destory();
               BattleMap.Ins.setCameraToNext(this.position.y);
            }
         }
      }
   }
}

