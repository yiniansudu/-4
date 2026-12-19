package modules.antiAddiction.view
{
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class HomePanel extends AABasic
   {
      
      public function HomePanel()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         propMessage = this.createPropBodyMessage(320,268,5,5,25);
         var _loc3_:ActivityVo = ItemVoManager.getIns().getActivityById(586);
         var _loc1_:RewardVo = ItemVoManager.getIns().getRewardById(_loc3_.rewardId);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.itemIds.length)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(_loc1_.itemIds[_loc2_],_loc1_.nums[_loc2_]));
            _loc2_++;
         }
         this.addPropBodyEvent(propMessage);
         this.createTip();
      }
      
      protected function createTip() : void
      {
         var _loc2_:TextField = TextManager.createTextMultiline(275,391,454,80,15,15553536);
         var _loc1_:String = Unify.tip(511);
         this.addChild(_loc2_);
         _loc2_.htmlText = TipsManager.align(_loc1_);
      }
   }
}

