package modules.wing.view
{
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class WingBagView extends BasicViewNumPage
   {
      
      protected var propMessage:PropMessage;
      
      private var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      private var clickPropBody:PropBody;
      
      private var playVo:PlayerInfoVO;
      
      public function WingBagView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "wing";
         mainPanel = getMovieClip("bag_panel");
         this.addChild(mainPanel);
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
         itemVos = playVo.featherBag.itemVos;
         onePageNum = 15;
         propMessage = createPropBodyMessage(581,150,onePageNum,3,5,5);
         pageNum = 3;
         update();
      }
      
      override protected function updateViewer(param1:int) : void
      {
         this.recordPage = param1;
         update();
      }
      
      private function removePropAll() : void
      {
         var _loc1_:int = 0;
         if(propMessage)
         {
            _loc1_ = 0;
            while(_loc1_ < onePageNum)
            {
               propMessage.propBodys[_loc1_].removeEvent();
               propMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
               propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
               _loc1_++;
            }
            propMessage.removePropAll();
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"feather");
            MenuManager.getIns().backFunction = menuBackFunction;
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"backpack");
         }
      }
      
      private function menuBackFunction(param1:String) : void
      {
         var data:Object;
         var name:String;
         var str:String;
         var warnBar:WarnBar;
         var my:WingBagView;
         var type:String = param1;
         var prop:Prop = clickPropBody.prop;
         if(type == "1")
         {
            this.newDispatchEvent("INLAY_FEATHER",prop.itemVo.entityId);
         }
         else if(type == "6")
         {
            if(prop.featherVo.resolveNum <= 0)
            {
               CreateComponent.createAutoWarnBar("该羽毛不可分解");
               return;
            }
            data = {
               "eId":prop.itemVo.entityId,
               "quality":prop.featherVo.quality
            };
            if(prop.featherVo.quality < 2)
            {
               this.newDispatchEvent("RESOLVE",data);
            }
            else
            {
               name = ItemVoManager.getIns().getPropName(prop.featherVo.washItemId);
               str = "是否把羽毛分解成" + name + "x" + prop.featherVo.resolveNum;
               warnBar = CreateComponent.createWarnBar(str);
               my = this;
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function(param1:MoonEvent):void
                  {
                     my.newDispatchEvent("RESOLVE",data);
                  };
               })());
            }
         }
      }
      
      public function update() : void
      {
         var pages:int = Math.max(1,Math.ceil(itemVos.length / onePageNum));
         if(total != pages)
         {
            total = pages;
            recordPage = Math.min(recordPage,pages - 1);
            removeMcPageBar();
            createPageBar(0,0,pages);
            mcPageBar.scaleX = mcPageBar.scaleY = 0.85;
            mcPageBar.x = 677;
            mcPageBar.y = 452;
            mcPageBar.setCurrentPaget(recordPage + 1);
            mcPageBar.newAddEventListener("change",onPageChange);
            addChild(mcPageBar);
         }
         var _loc2_:int = 0;
         var _loc1_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,recordPage);
         removePropAll();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(_loc1_[_loc2_]);
            propMessage.propBodys[_loc2_].addEvent();
            propMessage.propBodys[_loc2_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc2_].newAddEventListener("mouseOver",onMouseHandler);
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         removePropAll();
         propMessage.removeFromParent(true);
         propMessage = null;
         clickPropBody = null;
         removeMcPageBar();
         playVo = null;
         super.dispose();
      }
   }
}

