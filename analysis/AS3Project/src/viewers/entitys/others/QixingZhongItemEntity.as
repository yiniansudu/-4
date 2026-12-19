package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   
   public class QixingZhongItemEntity extends BattleItemEntity
   {
      
      private var _rights:Vector.<int> = new Vector.<int>();
      
      public function QixingZhongItemEntity()
      {
         super();
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         if(_rights.indexOf(param1.Id) != -1)
         {
            _rights.splice(_rights.indexOf(param1.Id),1);
         }
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:QixingJZItemEntity = null;
         var _loc2_:QixingJZItemEntity = null;
         if(this._rights.length == this.properties.properties.rayNeedNum)
         {
            _loc3_ = false;
            for each(var _loc5_:int in _rights)
            {
               _loc4_ = BattleModelManager.getIns().getItemrByEId(_loc5_) as QixingJZItemEntity;
               if(_loc4_ && _loc4_.arrow && _loc4_.arrow.currentFrame > 140)
               {
                  _loc3_ = true;
                  break;
               }
            }
            if(_loc3_ == false)
            {
               return;
            }
            for each(var _loc6_:int in _rights)
            {
               _loc2_ = BattleModelManager.getIns().getItemrByEId(_loc6_) as QixingJZItemEntity;
               if(_loc2_)
               {
                  _loc2_.correct();
               }
            }
            if(properties.properties.hasOwnProperty("triggerCommand"))
            {
               "CMD_CREATE_TENWATER";
               ApplicationFacade.getInstance().sendNotification(properties.properties.triggerCommand);
               for each(var _loc7_:int in _rights)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc7_,false);
               }
               _rights.length = 0;
               Todie();
               GameFrame.juggler.remove(this);
               return;
            }
         }
      }
      
      override public function draw() : void
      {
         super.draw();
         GameFrame.juggler.add(this);
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         if(_rights.indexOf(param1.Id) == -1)
         {
            _rights.push(param1.Id);
         }
      }
   }
}

