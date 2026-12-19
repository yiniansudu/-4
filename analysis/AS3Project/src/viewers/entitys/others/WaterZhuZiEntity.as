package viewers.entitys.others
{
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import viewers.component.AnimationMovieclip;
   
   public class WaterZhuZiEntity extends BattleItemEntity
   {
      
      public function WaterZhuZiEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
      }
      
      override protected function onDie() : void
      {
         var _loc2_:Class = _at.loaderInfo.applicationDomain.getDefinition("eff") as Class;
         var _loc3_:AnimationMovieclip = new AnimationMovieclip(_loc2_,false);
         _loc2_ = _at.loaderInfo.applicationDomain.getDefinition("ball") as Class;
         var _loc1_:ZhuziQiu = new ZhuziQiu(_loc2_,true);
         _loc1_.x = this.position.x;
         _loc1_.y = this.position.y;
         display.parent.addChild(_loc1_);
         display.addChild(_loc3_);
         _loc1_.addEventListener("complete",onBallComplete);
         reSetHurtNum();
      }
      
      protected function onBallComplete(param1:Event) : void
      {
         var _loc5_:int = 0;
         var _loc4_:* = undefined;
         param1.currentTarget.addEventListener("complete",onBallComplete);
         var _loc2_:Number = Number(properties.properties.reItemIdHp);
         var _loc3_:Vector.<BattleItemEntity> = BattleModelManager.getIns().getItemsrByItemId(_loc2_);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc4_.reHp();
            _loc5_++;
         }
      }
   }
}

