package viewers.entitys.others
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import nape.phys.Body;
   import viewers.component.Trigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class TransferEntity extends Trigger
   {
      
      private var _velocity:Vector2D;
      
      public function TransferEntity()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         param1;
         this.transfer(param1 as ManEntity);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
      }
      
      private function transfer(param1:ManEntity) : void
      {
         var _loc11_:Array = null;
         var _loc10_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc7_:Array = null;
         var _loc6_:Vector2D = null;
         var _loc5_:PlayerEntity = null;
         var _loc3_:PlayerEntity = null;
         if(param1)
         {
            if(this.properties.properties.hasOwnProperty("pos"))
            {
               _loc11_ = this.properties.properties.pos.split(",");
            }
            if(this.properties.properties.hasOwnProperty("poss"))
            {
               _loc10_ = this.properties.properties.pos.split("|");
               _loc9_ = int(_loc10_.length);
               _loc8_ = BattleModelManager.getIns().getRandom() * _loc9_;
               _loc4_ = 0;
               while(_loc4_ < _loc9_)
               {
                  _loc2_ = _loc10_[_loc4_];
                  if(_loc4_ == _loc8_)
                  {
                     _loc11_ = _loc7_ = _loc2_.split(",");
                  }
                  _loc4_++;
               }
            }
            if(!_loc11_)
            {
               return;
            }
            _loc6_ = new Vector2D(_loc11_[0],_loc11_[1]);
            if(param1.body)
            {
               param1.body.position.setxy(_loc6_.x,_loc6_.y);
            }
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc5_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
               if(_loc5_ && _loc3_ && _loc5_.isDie == false && _loc3_.isDie == false)
               {
                  if(param1 == _loc5_ && _loc3_.body)
                  {
                     _loc3_.body.position.setxy(_loc6_.x,_loc6_.y);
                  }
                  else if(param1 == _loc3_ && _loc5_.body)
                  {
                     _loc5_.body.position.setxy(_loc6_.x,_loc6_.y);
                  }
               }
            }
         }
      }
   }
}

