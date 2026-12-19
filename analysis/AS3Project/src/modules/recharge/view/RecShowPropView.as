package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import modules.backPack.view.SelectPropBoxView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class RecShowPropView extends SelectPropBoxView
   {
      
      private var devLocal_txtName:TextField;
      
      private var txtTip:TextField;
      
      public function RecShowPropView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "recharge";
         mainPanel = getMovieClip("showPropPanel");
         this.addChild(mainPanel);
         txtTip = this.createTitleText(330,368,311,"只可选择其中一个道具领取",396,"center",18,16748544,true);
         devLocal_txtName = this.createTextField(388,183,180,32,"center",24,16759296);
         devLocal_txtName.filters = Unify.glowFilter();
         light = new MovieClip();
         propMessage = this.createPropBodyMessage(295,264,5,5,22);
         this.createMcNumberBar();
      }
      
      override protected function render() : void
      {
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc4_:RewardVo = null;
         devLocal_txtName.text = param1.vo.name;
         var _loc3_:Array = param1.vo.rewardId.split(";");
         itemIds.length = 0;
         itemNums.length = 0;
         for each(var _loc2_:int in _loc3_)
         {
            _loc4_ = ItemVoManager.getIns().getRewardById(_loc2_);
            itemIds = itemIds.concat(_loc4_.itemIds);
            itemNums = itemNums.concat(_loc4_.nums);
         }
         mcNumberBar.setTotalPageUpdate(itemIds.length,onePageNum);
         mcNumberBar.reset();
         this.updateShow(param1.vo.id);
      }
      
      private function updateShow(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:Object = RechargeManager.getIns().getSelectRewardId(param1);
         var _loc2_:int = int(_loc3_.id);
         if(_loc2_ > 0)
         {
            _loc4_ = ItemVoManager.getIns().getPropName(_loc2_);
            txtTip.text = Unify.tip(399,_loc4_);
         }
         else
         {
            txtTip.text = Unify.tip(396);
         }
      }
      
      override protected function addSelect(param1:PropBody) : void
      {
      }
   }
}

