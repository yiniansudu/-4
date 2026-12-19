package modules.warehouse
{
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
   import modules.warehouse.utils.WarehouseConst;
   import org.moon.event.MoonEvent;
   
   public class WarehouseModule extends ModuleBasic
   {
      
      private var packItem:PackItem;
      
      private var warehouseItem:WarehouseItem;
      
      public function WarehouseModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "warehouse";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      public function initData() : void
      {
         packItem = new PackItem(136,102);
         packItem.setData();
         packItem.newAddEventListener("event-click",onClickBack);
         this.addChild(packItem);
         warehouseItem = new WarehouseItem(474,102);
         warehouseItem.setData();
         warehouseItem.newAddEventListener("event-click",onClickWarehouse);
         this.addChild(warehouseItem);
         checkBtn();
      }
      
      protected function onClickBack(param1:MoonEvent) : void
      {
         this.backFunction({
            "type":1,
            "data":param1.data
         });
      }
      
      protected function onClickWarehouse(param1:MoonEvent) : void
      {
         if(param1.data.hasOwnProperty("packType"))
         {
            this.backFunction({
               "type":3,
               "data":param1.data
            });
         }
         else
         {
            this.backFunction({
               "type":2,
               "data":param1.data
            });
         }
      }
      
      public function update() : void
      {
         packItem.update();
         warehouseItem.update(true);
         checkBtn();
      }
      
      private function checkBtn() : void
      {
         this.getBtn("btn_fl").visible = WarehouseConst.rewardStatus == 1;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         packItem.newRemoveEventListener("event-click",onClickBack);
         packItem.removeFromParent(true);
         packItem = null;
         warehouseItem.newRemoveEventListener("event-click",onClickWarehouse);
         warehouseItem.removeFromParent(true);
         warehouseItem = null;
         super.destroy();
      }
   }
}

import flash.display.Bitmap;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.PropVo;
import models.vo.players.ItemVo;
import modules.backPack.model.BackpackModelManager;
import modules.basic.BasicViewNumPage;
import modules.utils.MaterialManager;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class PackItem extends BasicViewNumPage
{
   
   protected var propMessage:PropMessage;
   
   protected var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
   
   protected var itemCount:int = 0;
   
   protected var txtNum:TextField;
   
   public function PackItem(param1:int, param2:int)
   {
      super();
      this.x = param1;
      this.y = param2;
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "warehouse";
      mainPanel = getMovieClip("container");
      this.addChild(mainPanel);
      mainPanel["btn_zb"].visible = false;
      mainPanel["btn_sz"].visible = false;
      mainPanel["btn_dj"].gotoAndStop(3);
      mainPanel["btn_dj"].x = mainPanel["btn_zb"].x;
      onePageNum = 25;
      propMessage = createPropBodyMessage(15,80,onePageNum,5,5,5);
   }
   
   public function setData() : void
   {
      itemVos = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
      itemCount = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemCount;
      total = itemCount;
      createNextPrevNumPage(190,388);
   }
   
   override protected function onNumTabBarHandler(param1:MoonEvent) : void
   {
      recordPage = 0;
      if(numPagebar)
      {
         recordPage = numPagebar.tabbarIndex;
      }
      update();
   }
   
   protected function removePropAll() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage.removePropAll();
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      super.onMousePropHandler(param1);
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(param1.type == "click")
      {
         this.newDispatchEvent("event-click",_loc2_.prop.itemVo);
         TipsManager.getIns().removeTips();
      }
   }
   
   override protected function updateViewer(param1:int) : void
   {
      this.recordPage = param1;
      update();
   }
   
   public function update(param1:Boolean = false) : void
   {
      var _loc3_:int = 0;
      var _loc2_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,recordPage);
      removePropAll();
      _loc3_ = 0;
      while(_loc3_ < _loc2_.length)
      {
         propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_[_loc3_]);
         _loc3_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   override public function dispose() : void
   {
      removePropAll();
      if(propMessage)
      {
         propMessage.removeFromParent(true);
         propMessage = null;
      }
      if(numPagebar)
      {
         numPagebar.removeFromParent(true);
         numPagebar = null;
      }
      itemVos = null;
   }
}

class WarehouseItem extends PackItem
{
   
   private var ownCount:int;
   
   private var packType:int = 1;
   
   private var isUpdateNumPageBar:Boolean;
   
   private var tabbar:McTabBar;
   
   public function WarehouseItem(param1:int, param2:int)
   {
      super(param1,param2);
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "warehouse";
      mainPanel = getMovieClip("container2");
      this.addChild(mainPanel);
      tabbar = this.getMcTabBar(["btn_0","btn_1","btn_2"],mainPanel);
      tabbar.tabbarIndex = 0;
      this.hides(["btn_1","btn_2"]);
      onePageNum = 25;
      propMessage = createPropBodyMessage(15,80,onePageNum,5,5,5);
      txtNum = this.createTextField(260,50,64,23,"center",16,6832411,false);
      this.addItem(txtNum);
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc5_:int = 0;
      var _loc4_:Object = null;
      var _loc2_:PropVo = null;
      var _loc3_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemVos;
      if(propMessage)
      {
         if(tabbar.tabbarIndex == 0)
         {
            itemVos = _loc3_.concat();
         }
         else
         {
            itemVos.length = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               _loc2_ = ItemVoManager.getIns().getPropVoById(_loc4_.id);
               if(_loc2_.openPackType == tabbar.tabbarIndex)
               {
                  itemVos.push(_loc4_);
               }
               _loc5_++;
            }
         }
         initCount();
         recreateNumPageBar();
      }
   }
   
   override public function setData() : void
   {
      pageNum = 7;
      onTabbarChange(null);
   }
   
   private function recreateNumPageBar() : void
   {
      var _loc1_:int = CommonConfig.openWarehouseItemTotal;
      if(_loc1_ > itemCount)
      {
         if(itemCount % 25 == 0)
         {
            itemCount += 25;
            total = itemCount;
         }
      }
      createNextPrevNumPage(190,388);
   }
   
   private function initCount() : void
   {
      itemCount = UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemCount;
      total = itemCount;
      ownCount = itemCount;
      if(isUpdateNumPageBar && (itemCount == 50 || itemCount == 75))
      {
         recreateNumPageBar();
      }
      txtNum.text = itemCount + "/" + CommonConfig.openWarehouseItemTotal;
   }
   
   override public function update(param1:Boolean = false) : void
   {
      var _loc3_:int = 0;
      var _loc9_:int = 0;
      var _loc2_:Bitmap = null;
      var _loc4_:PropBody = null;
      if(param1)
      {
         _loc3_ = int(recordPage);
         onTabbarChange(null);
         if(mcPageBar)
         {
            mcPageBar.setCurrentPaget(_loc3_ + 1);
         }
      }
      isUpdateNumPageBar = param1;
      initCount();
      removePropAll();
      var _loc7_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,recordPage);
      _loc9_ = 0;
      while(_loc9_ < _loc7_.length)
      {
         propMessage.propBodys[_loc9_].addPropByItemVo(_loc7_[_loc9_]);
         _loc9_++;
      }
      itemCount = UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemCount;
      var _loc6_:int = itemCount - recordPage * onePageNum;
      var _loc8_:int = int(onePageNum);
      var _loc5_:int = itemCount + 1;
      _loc9_ = _loc6_;
      while(_loc9_ < _loc8_)
      {
         _loc2_ = MaterialManager.getIns().getBitmap("min_lock");
         _loc4_ = propMessage.propBodys[_loc9_];
         _loc4_.data.pos = _loc5_;
         _loc4_.data.type = 1;
         _loc4_.data.packType = packType;
         _loc4_.setIcon(_loc2_);
         _loc9_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   override protected function addPropBodyEvent(param1:PropMessage) : void
   {
      var _loc3_:int = 0;
      super.addPropBodyEvent(param1);
      var _loc2_:int = int(param1.propBodys.length);
      _loc3_ = 0;
      while(_loc3_ < _loc2_)
      {
         if(param1.propBodys[_loc3_].icon)
         {
            param1.propBodys[_loc3_].addEvent();
            param1.propBodys[_loc3_].newAddEventListener("click",onMouseIcon);
         }
         _loc3_++;
      }
   }
   
   override protected function removePropAll() : void
   {
      var _loc1_:int = 0;
      var _loc2_:int = 0;
      if(propMessage)
      {
         _loc1_ = int(propMessage.propBodys.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            if(propMessage.propBodys[_loc2_].icon)
            {
               propMessage.propBodys[_loc2_].removeEvent();
               propMessage.propBodys[_loc2_].removeIcon();
               propMessage.propBodys[_loc2_].newRemoveEventListener("click",onMouseIcon);
            }
            _loc2_++;
         }
      }
      super.removePropAll();
   }
   
   private function onMouseIcon(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      this.newDispatchEvent("event-click",_loc2_.data);
   }
}
