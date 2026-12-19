package modules.recharge.view
{
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class RechargeFirstView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      public function RechargeFirstView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         this.moduleName = "recharge";
         mainPanel = getMovieClip("recharge_first");
         this.addChild(mainPanel);
         var _loc2_:RewardVo = ItemVoManager.getIns().getRewardById(CommonConfig.rechargeRewardId);
         var _loc1_:int = int(_loc2_.itemIds.length);
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),_loc1_,_loc1_,10,1);
         this.addChild(propMessage);
         propMessage.x = 225;
         propMessage.y = 299;
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc3_ = new ItemVo();
            _loc3_.id = _loc2_.itemIds[_loc4_];
            _loc3_.count = _loc2_.nums[_loc4_];
            propMessage.propBodys[_loc4_].addPropByItemVo(_loc3_);
            propMessage.propBodys[_loc4_].addEvent();
            propMessage.propBodys[_loc4_].newAddEventListener("mouseOver",onMouseHandler);
            _loc4_++;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().rechargeOrder != CommonConfig.rechargeOrder)
         {
            getBtn("btn_lqjl").mouseEnabled = false;
            imageIsGray(getBtn("btn_lqjl"),true);
         }
         Unify.doSafeLev1(mainPanel);
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(propMessage.propBodys.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            propMessage.propBodys[_loc2_].removeEvent();
            propMessage.propBodys[_loc2_].newRemoveEventListener("mouseOver",onMouseHandler);
            _loc2_++;
         }
         propMessage.dispose();
         propMessage = null;
         super.dispose();
      }
   }
}

