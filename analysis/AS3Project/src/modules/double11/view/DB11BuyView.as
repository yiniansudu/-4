package modules.double11.view
{
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.double11.model.Double11Manager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class DB11BuyView extends BasicView
   {
      
      private var propMessage:PropMessage;
      
      public function DB11BuyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClipAt("buyPanel");
         super.render();
         propMessage = this.createPropBodyMessage(417,342,2,2,20);
         var _loc2_:RewardVo = ItemVoManager.getIns().getRewardById(Double11Manager.getIns().helpVo.rewardId);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.itemIds.length)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addPropByItemVo(new ItemVo(_loc2_.itemIds[_loc3_],_loc2_.nums[_loc3_]));
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
   }
}

