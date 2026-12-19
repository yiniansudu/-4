package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import dragonBones.events.AnimationEvent;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import viewers.entitys.man.CatchRoleEntity;
   import viewers.entitys.prefabs.WTrigger;
   
   public class SpriteEntity extends WTrigger
   {
      
      private var incomeTime:Number;
      
      private var stay:Number;
      
      private var currstay:Number;
      
      private var _stop:Boolean;
      
      public function SpriteEntity(param1:ObjectVO)
      {
         super(param1);
         this.rigid.Velocity = param1.properties.speed;
         this.incomeTime = param1.properties.incomeTime;
         this.stay = param1.properties.stayTime;
         this.rigid.setSensor(true,1,-1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Vector2D = null;
         super.advanceTime(param1);
         if(_stop || deleted)
         {
            return;
         }
         if(this.rigid && this.display)
         {
            this.display.x = this.rigid.position.x;
            this.display.y = this.rigid.position.y + this.objvo.height / 2;
         }
         if(this.incomeTime > 0)
         {
            incomeTime -= param1;
            if(incomeTime <= 0)
            {
               this.rigid.Velocity = new Vector2D();
               this.currstay = this.stay;
            }
         }
         if(this.currstay > 0)
         {
            currstay -= param1;
            if(currstay <= 0)
            {
               _loc3_ = 180 + BattleModelManager.getIns().getRandom() * 180;
               _loc2_ = objvo.properties.speed;
               _loc2_.angle = _loc3_ / 180 * 3.141592653589793;
               this.rigid.Velocity = _loc2_;
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.display && this.display.parent && this.display.parent.contains(this.display))
         {
            this.display.parent.removeChild(this.display);
         }
      }
      
      protected function onC(param1:AnimationEvent) : void
      {
         this.destroy();
      }
      
      override public function OnSensorEnter(param1:BodyUserData) : void
      {
         super.OnSensorEnter(param1);
         var _loc2_:CatchRoleEntity = param1.gameObject as CatchRoleEntity;
         if(_loc2_)
         {
            _loc2_.ToCatch(this.objvo.properties.color,this,this.objvo.properties.collisionSuccessCd,this.objvo.properties.collisionFailCd);
            if(this._armature)
            {
               this._armature.addEventListener("complete",this.onC);
               this._stop = true;
               if(this.rigid)
               {
                  this.rigid.Velocity = Vector2D.zero;
               }
            }
            if(this.rigid)
            {
               this.rigid.Destroy();
               this.rigid = null;
            }
         }
      }
      
      override public function OnSensorExit(param1:Object) : void
      {
         super.OnSensorExit(param1);
         var _loc2_:CatchSpriteOutTrigger = param1.gameObject as CatchSpriteOutTrigger;
         if(_loc2_)
         {
            this.destroy();
         }
      }
   }
}

