package modules.collect
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.CollectVo;
   import modules.ApplicationFacade;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.collect.model.CollectModelManager;
   import modules.collect.view.CollectItemView;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CollectModule extends ModuleBasic
   {
      
      private var collectVos:Vector.<CollectVo> = new Vector.<CollectVo>();
      
      private var numPagebar:McTabBar;
      
      private var txt_hl:TextField;
      
      private var txt_ts:TextField;
      
      protected var onePageNum:int = 9;
      
      protected var collectItems:Vector.<CollectItemView> = new Vector.<CollectItemView>();
      
      public function CollectModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "collect";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         txt_hl = CreateComponent.createTextField(699,37,75,25,"left",18,16753152,true);
         this.addChild(txt_hl);
         txt_ts = CreateComponent.createTextField(627,532,259,25,"center",18);
         this.addChild(txt_ts);
         txt_ts.text = "每次采集时间为3分钟";
         updatePower();
         collectVos = CollectModelManager.getIns().collectVos;
         createCollectItem();
         createNumPageBar();
         help = new BasicHelp(mainContent);
         help.setHelpTipId(190);
      }
      
      private function createCollectItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:CollectItemView = null;
         var _loc1_:int = 2;
         onePageNum = _loc1_ * 3;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = new CollectItemView();
            _loc2_.x = 74 + Math.floor(_loc3_ % _loc1_) * (_loc2_.width + 10);
            _loc2_.y = 92 + Math.floor(_loc3_ / _loc1_) * _loc2_.height;
            _loc2_.visible = false;
            _loc2_.getBtn("btn_cj").addEventListener("click",onClick);
            mainContent.addChild(_loc2_);
            collectItems.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var str:String;
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         var item:CollectItemView = e.currentTarget.parent.parent as CollectItemView;
         var order:Object = item.data;
         if(order.num == 0)
         {
            CreateComponent.createAutoWarnBar("采集次数不能少于1");
            return;
         }
         if(!item.hasPower)
         {
            var gateway:Object = ApplicationFacade.getInstance().retrieveProxy("LoginSocketProxy");
            if((gateway && gateway.connected) || CommonConfig.collectPointTicket <= 0)
            {
               CreateComponent.createAutoWarnBar("当前体力不足");
               return;
            }
            order.payWithTickets = true;
         }
         str = item.confirmation(order.payWithTickets === true);
         warnBar = CreateComponent.createWarnBar(str);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function():void
            {
               backFunction(order);
            };
         })());
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(collectVos.length / onePageNum);
         if(_loc1_ >= 2)
         {
            numPagebar = getNumMcTabBar(345,530,_loc1_);
            numPagebar.tabbarIndex = 0;
         }
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:CollectItemView = null;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = collectItems[_loc5_];
            _loc3_.visible = false;
            _loc5_++;
         }
         var _loc2_:int = 0;
         if(numPagebar)
         {
            _loc2_ = numPagebar.tabbarIndex;
         }
         var _loc4_:Vector.<CollectVo> = CollectModelManager.getIns().getCurrentPageVector(collectVos,onePageNum,_loc2_);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = collectItems[_loc5_];
            _loc3_.visible = true;
            _loc3_.setData(_loc4_[_loc5_]);
            _loc5_++;
         }
      }
      
      public function updatePower() : void
      {
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().collectPower;
         if(_loc1_ <= 0)
         {
            _loc1_ = 0;
         }
         txt_hl.text = _loc1_ + "/" + CommonConfig.collectPower;
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:CollectItemView = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = collectItems[_loc2_];
            _loc1_.getBtn("btn_cj").removeEventListener("click",onClick);
            _loc1_.removeFromParent(true);
            _loc2_++;
         }
         collectItems.length = 0;
         collectItems = null;
         super.destroy();
      }
   }
}

