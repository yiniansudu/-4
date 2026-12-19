package viewers.entitys.prefabs
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class WTransfer extends WTrigger
   {
      
      protected var cd:int;
      
      protected var currCd:int;
      
      public function WTransfer(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(true,512,1 | 2 | 0x80);
         cd = this.objvo.properties.cd || 0;
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         if(param1.entity)
         {
            this.transfer(param1.entity as ManEntity);
         }
      }
      
      protected function transfer(param1:ManEntity) : void
      {
         var _loc12_:Array = null;
         var _loc11_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc8_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Vector2D = null;
         var _loc5_:PlayerEntity = null;
         var _loc3_:PlayerEntity = null;
         if(GameFrame.time - this.currCd < cd)
         {
            return;
         }
         if(param1)
         {
            this.currCd = GameFrame.time;
            if(this.objvo.properties.hasOwnProperty("pos"))
            {
               _loc12_ = this.objvo.properties.pos.split(",");
            }
            if(this.objvo.properties.hasOwnProperty("poss"))
            {
               _loc11_ = this.objvo.properties.pos.split("|");
               _loc10_ = int(_loc11_.length);
               _loc9_ = BattleModelManager.getIns().getRandom() * _loc10_;
               _loc4_ = 0;
               while(_loc4_ < _loc10_)
               {
                  _loc2_ = _loc11_[_loc4_];
                  if(_loc4_ == _loc9_)
                  {
                     _loc12_ = _loc8_ = _loc2_.split(",");
                  }
                  _loc4_++;
               }
            }
            if(this.objvo.properties.hasOwnProperty("resurrectionPlace"))
            {
               _loc6_ = BattleModelManager.getIns().nowScreen;
               _loc12_ = [];
               _loc12_[0] = BattleModelManager.getIns().levelInfo.resurrectionPlace[_loc6_ - 1].x;
               _loc12_[1] = BattleModelManager.getIns().levelInfo.resurrectionPlace[_loc6_ - 1].y;
               if(_loc12_[0] >= BattleModelManager.getIns().viewPort.x + 940 - 50)
               {
                  _loc12_[0] = BattleModelManager.getIns().viewPort.x + 940 - 50;
                  param1.transferChildren(_loc12_[0],_loc12_[1]);
               }
               else if(_loc12_[0] < BattleModelManager.getIns().viewPort.x + 50)
               {
                  _loc12_[0] = BattleModelManager.getIns().viewPort.x + 50;
                  param1.transferChildren(_loc12_[0],_loc12_[1]);
               }
            }
            if(!_loc12_)
            {
               return;
            }
            _loc7_ = new Vector2D(_loc12_[0],_loc12_[1]);
            if(param1.body)
            {
               param1.body.position.setxy(_loc7_.x,_loc7_.y);
            }
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc5_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
               if(_loc5_ && _loc3_ && _loc5_.isDie == false && _loc3_.isDie == false)
               {
                  if(param1 == _loc5_ && _loc3_.body)
                  {
                     _loc3_.body.position.setxy(_loc7_.x,_loc7_.y);
                     this.onTransferComplete(_loc3_,_loc7_);
                  }
                  else if(param1 == _loc3_ && _loc5_.body)
                  {
                     _loc5_.body.position.setxy(_loc7_.x,_loc7_.y);
                     this.onTransferComplete(_loc5_,_loc7_);
                  }
               }
            }
            this.onTransferComplete(param1,_loc7_);
         }
      }
      
      protected function onTransferComplete(param1:ManEntity, param2:Vector2D) : void
      {
      }
   }
}

