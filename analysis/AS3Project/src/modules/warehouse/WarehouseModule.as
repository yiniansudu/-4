package modules.warehouse
{
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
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
         getBtn("btn_fl").visible = false;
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
         this.backFunction({type:2,data:param1.data});
      }
      
      public function update() : void
      {
         packItem.update();
         warehouseItem.update(true);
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

import flash.events.Event;
import flash.events.KeyboardEvent;
import flash.events.MouseEvent;
import flash.display.Sprite;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.backPack.model.BackpackModelManager;
import modules.basic.BasicViewNumPage;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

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
      removeMcPageBar();
      itemVos = null;
   }
}

class WarehouseItem extends PackItem
{
   private var search:TextField;
   private var jump:TextField;
   private var pageCount:TextField;
   private var clear:Sprite;
   private var query:String = "";
   private var normalPage:int;

   public function WarehouseItem(px:int, py:int)
   {
      super(px,py);
   }

   override protected function initialization() : void
   {
      moduleName = "warehouse";
      mainPanel = getMovieClip("container2");
      addChild(mainPanel);
      hides(["btn_1","btn_2"]);
      mainPanel["btn_0"].gotoAndStop(3);
      onePageNum = 25;
      pageNum = 5;
      propMessage = createPropBodyMessage(15,80,onePageNum,5,5,5);
      txtNum = label(233,49,94,"");
      search = input(96,48,100,"warehouseSearch");
      search.maxChars = 36;
      search.addEventListener(KeyboardEvent.KEY_DOWN,stopKeys);
      search.addEventListener(Event.CHANGE,onSearch);
      clear = new Sprite();
      clear.name = "warehouseClear";
      clear.buttonMode = true;
      clear.mouseChildren = false;
      clear.addChild(label(196,49,38,"清空"));
      addChild(clear);
      clear.addEventListener(MouseEvent.CLICK,onClear);
      jump = input(15,393,39,"warehousePage");
      jump.restrict = "0-9";
      jump.maxChars = 3;
      jump.addEventListener(KeyboardEvent.KEY_DOWN,onJump);
      jump.addEventListener("focusOut",goToPage);
      pageCount = label(54,394,42,"");
      var hint:TextField = label(96,48,100,"名称或 ID");
      hint.mouseEnabled = false;
      search.addEventListener("focusIn",function(e:Event):void { hint.visible = false; });
      search.addEventListener("focusOut",function(e:Event):void { hint.visible = !search.text; });
      search.addEventListener(Event.CHANGE,function(e:Event):void { hint.visible = !search.text && stage.focus != search; });
   }

   private function label(px:int,py:int,w:int,value:String) : TextField
   {
      var field:TextField = createTextField(px,py,w,24,"center",14,6832411,false);
      field.text = value;
      field.mouseEnabled = true;
      return field;
   }

   private function input(px:int,py:int,w:int,key:String) : TextField
   {
      var field:TextField = label(px,py,w,"");
      field.name = key;
      field.autoSize = "none";
      field.x = px;
      field.width = w;
      field.height = 25;
      var format:flash.text.TextFormat = field.defaultTextFormat;
      format.align = "center";
      field.defaultTextFormat = format;
      field.type = "input";
      field.selectable = true;
      field.background = field.border = true;
      field.backgroundColor = 0xffedc8;
      field.borderColor = 0x905222;
      return field;
   }

   private function stopKeys(event:KeyboardEvent) : void
   {
      event.stopPropagation();
   }

   private function onJump(event:KeyboardEvent) : void
   {
      event.stopPropagation();
      if(event.keyCode == 13) goToPage(event);
   }

   private function goToPage(event:Event) : void
   {
      if(!mcPageBar) return;
      var page:int = Math.max(1,Math.min(total,int(jump.text)));
      mcPageBar.setCurrentPaget(page);
   }

   private function onClear(event:MouseEvent) : void
   {
      search.text = "";
      search.dispatchEvent(new Event(Event.CHANGE));
   }

   private function onSearch(event:Event) : void
   {
      if(!query) normalPage = recordPage;
      query = search.text.replace(/^\s+|\s+$/g,"").toLowerCase();
      recordPage = query ? 0 : normalPage;
      update(true);
   }

   override public function setData() : void
   {
      update(true);
   }

   override public function update(refresh:Boolean = false) : void
   {
      if(refresh)
      {
         var store:Object = UserModelManager.getIns().getCurretPlayerInfo().warehouseBag;
         itemVos = store.itemVos;
         if(query)
         {
            itemVos = new Vector.<ItemVo>();
            var manager:ItemVoManager = ItemVoManager.getIns();
            for each(var item:ItemVo in store.itemVos)
               if(String(item.id).indexOf(query) >= 0 || manager.getPropName(item.id).toLowerCase().indexOf(query) >= 0)
                  itemVos.push(item);
         }
         txtNum.text = query ? (itemVos.length ? "找到 " + itemVos.length : "无结果") :
                       itemVos.length + "/" + store.itemCount;
         total = Math.max(1,Math.ceil((query ? itemVos.length : Math.max(itemVos.length,store.itemCount)) / onePageNum));
         recordPage = Math.min(recordPage,total - 1);
         removeMcPageBar();
         createPageBar(0,0,total);
         mcPageBar.x = 215;
         mcPageBar.y = 391;
         mcPageBar.scaleX = mcPageBar.scaleY = 0.87;
         mcPageBar.setCurrentPaget(recordPage + 1);
         mcPageBar.newAddEventListener("change",onPageChange);
         addChild(mcPageBar);
         pageCount.text = "/" + total;
      }
      jump.text = String(recordPage + 1);
      super.update();
   }

   override public function dispose() : void
   {
      search.removeEventListener(KeyboardEvent.KEY_DOWN,stopKeys);
      search.removeEventListener(Event.CHANGE,onSearch);
      clear.removeEventListener(MouseEvent.CLICK,onClear);
      jump.removeEventListener(KeyboardEvent.KEY_DOWN,onJump);
      jump.removeEventListener("focusOut",goToPage);
      super.dispose();
   }
}
