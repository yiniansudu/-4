package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.HorseVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.prefabs.WTransfer;
   
   public class WanshengluTransfer extends WTransfer
   {
      
      public function WanshengluTransfer(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(this._isEnter && this._enters.length > 0)
         {
            if(GameFrame.time - this.currCd >= cd)
            {
               _loc2_ = 0;
               while(_loc2_ < this._enters.length)
               {
                  this.transfer(this._enters[_loc2_].entity);
                  _loc2_++;
               }
            }
         }
      }
      
      override protected function onTransferComplete(param1:ManEntity, param2:Vector2D) : void
      {
         var _loc3_:PlayerEntity = null;
         super.onTransferComplete(param1,param2);
         var _loc5_:UserVO = param1.userVo;
         if(param1.userVo is HorseVO)
         {
            _loc5_ = HorseVO(param1.userVo).parent;
         }
         var _loc4_:PetUserVO = _loc5_.currentPet as PetUserVO;
         if(_loc4_)
         {
            _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(_loc4_.entitieId) as PlayerEntity;
            if(_loc3_ && _loc3_.body)
            {
               _loc3_.body.position.setxy(param2.x,param2.y);
            }
         }
      }
   }
}

