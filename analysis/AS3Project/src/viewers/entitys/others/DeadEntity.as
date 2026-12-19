package viewers.entitys.others
{
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class DeadEntity extends BattleItemEntity
   {
      
      public function DeadEntity()
      {
         super();
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Entity = param1.int1.castBody.userData.data.entity;
         if(_loc2_.getType() != null)
         {
            if(this.properties.properties.hasOwnProperty("who"))
            {
               _loc3_ = String(this.properties.properties.who).split("|");
               if(_loc3_.indexOf(_loc2_.getType()) < 0)
               {
                  return;
               }
            }
            if(_loc2_.canDeadByEdge())
            {
               if(RoleEntity(_loc2_).isKillByDeadEntity == false)
               {
                  RoleEntity(_loc2_).isKillByDeadEntity = true;
                  _loc2_.userVo.clearCheckDead();
                  _loc2_.userVo.updateHP(-_loc2_.userVo.hpMax * 100,false,true);
                  RoleEntity(_loc2_).setToDie();
               }
            }
         }
      }
   }
}

