package modules.dailyTask.view
{
   import flash.text.TextField;
   import models.vo.module.DailyTaskRewardVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   
   public class DTRewardView extends BasicView
   {
      
      private var txtTip:TextField;
      
      private var vo:DailyTaskRewardVo;
      
      protected var propMessage:PropMessage;
      
      public function DTRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.createTitleText(347,199,244,"可选择其中一项奖励进行领取");
         this.txtTip = this.createTextField(355,432,229,25,"center",18);
         this.propMessage = this.createPropBodyMessage(299,266,3,3,85);
         tipType = "mall";
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc11_:int = 0;
         var _loc2_:String = null;
         var _loc10_:RewardVo = null;
         var _loc7_:ItemVo = null;
         vo = param1 as DailyTaskRewardVo;
         var _loc9_:Array = vo.rewardId.split(";");
         var _loc4_:Array = [];
         var _loc8_:Array = [];
         _loc11_ = 0;
         while(_loc11_ < _loc9_.length)
         {
            _loc2_ = _loc9_[_loc11_];
            if(_loc2_.split(",").length > 3)
            {
               _loc2_ = DailyTaskManager.getIns().getRewardId(_loc2_.split(","));
            }
            _loc10_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"Reward.xml") as RewardVo;
            if(_loc10_.itemIds.length > 0)
            {
               _loc4_ = _loc4_.concat(_loc10_.itemIds);
               _loc8_ = _loc8_.concat(_loc10_.nums);
            }
            _loc11_++;
         }
         this.removePropBodyAll(propMessage);
         _loc11_ = 0;
         while(_loc11_ < _loc4_.length)
         {
            _loc7_ = new ItemVo(_loc4_[_loc11_],_loc8_[_loc11_]);
            this.propMessage.propBodys[_loc11_].addPropByItemVo(_loc7_);
            _loc11_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc3_:int = DailyTaskManager.getIns().exp;
         var _loc5_:String = _loc3_ >= vo.id ? "已完成" : "未完成";
         var _loc6_:String = _loc3_ >= vo.id ? "#009900" : "#FF0000";
         this.txtTip.htmlText = "进度达到" + vo.id + "（" + TipsManager.selectColor(_loc5_,_loc6_) + "）";
      }
      
      public function get id() : int
      {
         return vo.id;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

