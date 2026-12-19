package modules.unionRedpacket.view
{
   import flash.events.Event;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import modules.basic.BasicView;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnRedSetView extends BasicView
   {
      
      private var numTxt:TextField;
      
      private var gemTxt:TextField;
      
      private var myGemTxt:TextField;
      
      private var warnTxt:TextField;
      
      private var tabbar:McTabBar;
      
      public function UnRedSetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "unionRedpacet";
         mainPanel = getMovieClip("set_panel");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         numTxt = CreateComponent.createInputTextField(463,167,114,26,"none",18,16777113,false);
         gemTxt = CreateComponent.createInputTextField(463,217,114,26,"none",18,16777113,false);
         myGemTxt = CreateComponent.createTextField(336,467,120,27,"left",20,16777113,false);
         warnTxt = CreateComponent.createTextField(312,253,320,25,"center",16);
         this.addChild(numTxt);
         this.addChild(gemTxt);
         this.addChild(myGemTxt);
         this.addChild(warnTxt);
         numTxt.maxChars = 8;
         gemTxt.maxChars = 8;
         numTxt.restrict = "0-9";
         gemTxt.restrict = "0-9";
         numTxt.addEventListener("change",onText);
         gemTxt.addEventListener("change",onText);
         tabbar = getMcTabBar(["btn1","btn2"],mainPanel);
         tabbar.tabbarIndex = 0;
         btnIsMouseEnabled(getBtn("btn_sure"),false);
         updateMyGem();
      }
      
      protected function onText(param1:Event) : void
      {
         changeBtn();
      }
      
      private function changeBtn() : void
      {
         var _loc2_:Array = null;
         if(tabbar.tabbarIndex == 0)
         {
            _loc2_ = CommonConfig.luckRedPacketMoneyInterval.split(";");
         }
         else
         {
            _loc2_ = CommonConfig.redPacketMoneyInterval.split(";");
         }
         var _loc5_:int = int(numTxt.text);
         var _loc4_:int = int(gemTxt.text);
         var _loc3_:Boolean = false;
         var _loc1_:int = UnionModelManager.getIns().unionData.numMax;
         if(_loc5_ >= CommonConfig.redPacketNumMin && _loc5_ <= _loc1_)
         {
            if(_loc4_ >= _loc2_[0] && _loc4_ <= _loc2_[1])
            {
               if(_loc4_ / _loc5_ >= 1)
               {
                  _loc3_ = true;
               }
            }
         }
         if(_loc3_)
         {
            warnTxt.text = "";
         }
         else if(_loc5_ != 0 && _loc4_ != 0)
         {
            if(_loc5_ < CommonConfig.redPacketNumMin)
            {
               warnTxt.text = "红包个数不能小于" + CommonConfig.redPacketNumMin + "个";
            }
            else if(_loc5_ > _loc1_)
            {
               warnTxt.text = "红包个数不能大于" + _loc1_ + "个";
            }
            else if(_loc4_ < _loc2_[0])
            {
               warnTxt.text = "点券金额不能小于" + _loc2_[0] + "点券";
            }
            else if(_loc4_ > _loc2_[1])
            {
               warnTxt.text = "点券金额不能大于 " + _loc2_[1] + "点券";
            }
         }
         btnIsMouseEnabled(getBtn("btn_sure"),_loc3_);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         mainPanel.mcMoney.gotoAndStop(tabbar.tabbarIndex + 1);
         warnTxt.text = numTxt.text = gemTxt.text = "";
         changeBtn();
      }
      
      public function updateMyGem() : void
      {
         myGemTxt.text = "" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
      }
      
      public function get param() : Object
      {
         var _loc3_:int = tabbar.tabbarIndex + 1;
         var _loc2_:int = int(gemTxt.text);
         var _loc1_:Object = {
            "type":int(tabbar.tabbarIndex + 1),
            "sendNum":int(numTxt.text)
         };
         if(_loc3_ == 1)
         {
            _loc1_.sendGemNum = _loc2_;
         }
         else
         {
            _loc1_.singleGemNum = _loc2_;
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

