package modules.unionDecorate.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.unionDecorate.model.UnionDecModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.utils.prop.PropUnDec;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionDecLibView extends BasicView
   {
      
      private var onePageNum:int = 25;
      
      private var numPagebar:McTabBar;
      
      private var txtSm:TextField;
      
      private var array:Array;
      
      private var propMessage:PropMessage;
      
      private var clickPropBody:PropBody;
      
      public function UnionDecLibView()
      {
         super();
         createNumPageBar();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "unionDecorate";
         mainPanel = getMovieClip("lib");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(315,161,onePageNum,5,7,7);
         txtSm = CreateComponent.createTextField(309,124,270,27,"left",20,0,false);
         this.addChild(txtSm);
         txtSm.text = "只能由盟主或副盟主进行装扮";
      }
      
      public function update() : void
      {
         createNumPageBar();
      }
      
      private function createNumPageBar() : void
      {
         var _loc2_:Object = null;
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         array = [];
         for(var _loc1_:String in UnionDecModelManager.getIns().decorationList)
         {
            _loc2_ = UnionDecModelManager.getIns().decorationList[_loc1_];
            array.push({
               "itemId":_loc2_.itemId,
               "type":0
            });
         }
         for(_loc1_ in UnionDecModelManager.getIns().curDecoration)
         {
            _loc2_ = UnionDecModelManager.getIns().curDecoration[_loc1_];
            array.push({
               "itemId":_loc2_.itemId,
               "type":1
            });
         }
         var _loc3_:int = Math.ceil(array.length / onePageNum);
         if(_loc3_ >= 2)
         {
            numPagebar = getNumMcTabBar(470,482,_loc3_);
            numPagebar.tabbarIndex = 0;
         }
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:PropUnDec = null;
         var _loc2_:PropBody = null;
         var _loc3_:int = 0;
         if(numPagebar)
         {
            _loc3_ = numPagebar.tabbarIndex;
         }
         removeProp();
         var _loc6_:Array = UnionDecModelManager.getIns().getCurrentPageArray(array,onePageNum,_loc3_);
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc7_];
            _loc4_ = new PropUnDec(_loc5_.itemId);
            _loc2_ = propMessage.propBodys[_loc7_];
            _loc2_.addProp(_loc4_);
            _loc2_.addEvent();
            _loc2_.newAddEventListener("click",onClick);
            _loc2_.newAddEventListener("mouseOver",onMouseOver);
            if(_loc5_.type == 1)
            {
               _loc2_.setIcon(getMovieClip("up_label"),1,23);
            }
            _loc7_++;
         }
      }
      
      private function removeProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         _loc2_ = 0;
         while(_loc2_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.removeEvent();
            _loc1_.removeIcon();
            _loc1_.newRemoveEventListener("click",onClick);
            _loc1_.newRemoveEventListener("mouseOver",onMouseOver);
            _loc2_++;
         }
         propMessage.removePropAll();
      }
      
      private function onMouseOver(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.icon)
         {
            MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"UNION_DEC_DOWN");
         }
         else
         {
            MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"UNION_DEC_UP");
         }
         MenuManager.getIns().backFunction = menuBackFunction;
      }
      
      private function menuBackFunction(param1:String) : void
      {
         var _loc2_:PropUnDec = clickPropBody.prop as PropUnDec;
         if(int(param1) == 7)
         {
            this.newDispatchEvent("league.leagueHandler.decorateLeague",{"itemId":_loc2_.ID});
         }
         else
         {
            this.newDispatchEvent("league.leagueHandler.unDecorateLeague",{"type":_loc2_.unionDecorateVo.type});
         }
      }
   }
}

