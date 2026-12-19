package modules.lockCloud.view
{
   import flash.display.Bitmap;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.utils.prop.PropMessage;
   
   public class ItemBattle extends ItemBasic
   {
      
      protected var propMessage:PropMessage;
      
      public function ItemBattle()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "lockCloud";
         mainPanel = getMovieClip("itemBattle");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(23,167,6,3,5,5);
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         createProp();
         update();
      }
      
      private function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:RewardVo = ItemVoManager.getIns().getRewardById(vo.rewardId);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.itemIds.length)
         {
            _loc2_ = new ItemVo();
            _loc2_.setItemIdNum(_loc1_.itemIds[_loc3_],_loc1_.nums[_loc3_]);
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Bitmap = null;
         var _loc2_:Array = UserModelManager.getIns().getCurretPlayerInfo().giftList;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == vo.activityId)
            {
               mainPanel["btn_reward"].visible = false;
               _loc1_ = getBitmap("icon");
               this.addChild(_loc1_);
               _loc1_.x = 17;
               _loc1_.y = 265;
               break;
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
      }
   }
}

