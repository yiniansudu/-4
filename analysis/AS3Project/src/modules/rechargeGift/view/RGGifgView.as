package modules.rechargeGift.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   
   public class RGGifgView extends BasicView
   {
      
      protected var txtTitle:TextField;
      
      protected var txtNum:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var array:Array;
      
      public function RGGifgView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("gift_panel");
         super.render();
         txtTitle = this.createtTitleTextMultiline(200,153,550,150,"",0,18,4988931);
         txtNum = this.createTextField(495,410,291,25,"center",18);
         propMessage = this.createPropBodyMessage(538,308,3,3,17,17);
         array = RechargeManager.getIns().getRechargeActivitysByType();
         this.setReward();
         this.update();
      }
      
      protected function setReward() : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:Object = JSON.parse(CommonConfig.rechargeActivityShow);
         var _loc5_:RewardVo = Unify.vo(_loc2_.rewardId,"Reward.xml");
         this.removePropBodyAll(propMessage);
         var _loc1_:Array = _loc2_.itemIds;
         var _loc4_:Array = _loc2_.nums;
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc3_.addPropByItemVo(new ItemVo(_loc1_[_loc6_],_loc4_[_loc6_]));
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function update() : void
      {
         var _loc1_:Array = RechargeManager.getIns().showTip1();
         txtTitle.htmlText = TipsManager.align(_loc1_[0]);
         txtNum.text = _loc1_[1];
      }
   }
}

