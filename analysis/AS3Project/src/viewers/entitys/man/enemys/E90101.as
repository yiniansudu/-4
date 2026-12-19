package viewers.entitys.man.enemys
{
   import models.managers.BuffModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E90101 extends MonsterEntity
   {
      
      private var url:String;
      
      private var _nowDir:int;
      
      private var _hasTrans:Boolean;
      
      private var _isInSkill2:Boolean;
      
      public function E90101()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Entity = null;
         if(Enabled == false)
         {
            return;
         }
         if(deleted || isDie)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         super.toAttack(param1);
         if(param1 == 72)
         {
            this._isInSkill2 = true;
         }
         else if(param1 == 73)
         {
            if(this.body)
            {
               this.body.position.setxy(this.body.position.x,485);
            }
         }
         else if(param1 == 74)
         {
            if(this.body)
            {
               _loc3_ = this.bodyPosition.x;
               _loc2_ = this.getPlayer();
               if(!_loc2_)
               {
                  _loc2_ = this.getHatredEntity();
               }
               if(_loc2_)
               {
                  _loc3_ = _loc2_.position.x;
               }
               if(_loc3_ < 100)
               {
                  _loc3_ = 100;
               }
               else if(_loc3_ + 100 > this.screenRange.x + this.screenRange.width)
               {
                  _loc3_ = this.screenRange.x + this.screenRange.width - 100;
               }
               this.body.position.setxy(_loc3_,485);
            }
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(!isDie && this._isInSkill2 && currentActionState != 72)
         {
            this._isInSkill2 = false;
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,15001501);
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,46000101);
         }
      }
      
      override public function get isHurting() : Boolean
      {
         return false;
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 100)
         {
            this.destory();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function onDieAfterVel() : void
      {
      }
   }
}

