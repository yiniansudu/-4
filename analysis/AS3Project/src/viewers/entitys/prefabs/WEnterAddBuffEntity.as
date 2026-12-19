package viewers.entitys.prefabs
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.BodyUserData;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class WEnterAddBuffEntity extends WTrigger
   {
      
      private var buffid:int;
      
      private var time:int;
      
      private var _ins:Array = [];
      
      private var buffids:Array;
      
      private var _delayTrigger:DelayedCall;
      
      private var entity:Entity;
      
      public function WEnterAddBuffEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(true,512,1 | 2 | 0x80);
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         var _loc2_:ManEntity = param1.entity as ManEntity;
         if(this.objvo.properties.hasOwnProperty("delayTrigger"))
         {
            _delayTrigger = GameFrame.juggler.delayCall(delayTrigger,this.objvo.properties.delayTrigger,param1);
         }
         else
         {
            buffids = String(this.objvo.properties.buffids).split(",");
            BuffModelManager.getIns().createBuff(buffids,null,1,_loc2_.userVo);
            if(this.objvo.properties.hasOwnProperty("stayTrigger"))
            {
               _delayTrigger = GameFrame.juggler.delayCall(delayTrigger,this.objvo.properties.stayTrigger,param1);
            }
         }
      }
      
      private function delayTrigger(param1:*) : void
      {
         var _loc3_:ManEntity = param1.entity as ManEntity;
         var _loc2_:int = this._enters.indexOf(param1);
         if(_loc2_ > -1)
         {
            stayTrigger(param1);
         }
      }
      
      private function stayTrigger(param1:*) : void
      {
         var _loc3_:ManEntity = param1.entity as ManEntity;
         var _loc2_:int = this._enters.indexOf(param1);
         if(_loc2_ > -1)
         {
            BuffModelManager.getIns().createBuff(buffids,null,1,_loc3_.userVo);
            if(this.objvo.properties.hasOwnProperty("stayTrigger"))
            {
               _delayTrigger = GameFrame.juggler.delayCall(delayTrigger,this.objvo.properties.stayTrigger,param1);
            }
         }
      }
      
      override protected function onExitByMan(param1:ManEntity) : void
      {
         var _loc2_:int = 0;
         super.onExitByMan(param1);
         if(this.objvo.properties.exitRemove)
         {
            if(buffids && buffids.length > 0)
            {
               _loc2_ = 0;
               while(_loc2_ < buffids.length)
               {
                  BuffModelManager.getIns().delByconfigId(param1.userVo.entitieId,buffids[_loc2_]);
                  _loc2_++;
               }
            }
         }
      }
      
      private function addDelayBuff(param1:Array, param2:UserVO) : void
      {
         BuffModelManager.getIns().createBuff(param1,null,1,param2);
      }
      
      private function changeVel(param1:Array) : void
      {
         var _loc2_:Vector2D = new Vector2D(param1[0],param1[1]);
         if(entity is RoleEntity)
         {
            RoleEntity(entity).notNormalVel = true;
            RoleEntity(entity).setOtherVelocity(0.1,Math.abs(_loc2_.y));
            RoleEntity(entity).additionalWinVelocity.setxy(_loc2_.x,_loc2_.y);
         }
      }
   }
}

