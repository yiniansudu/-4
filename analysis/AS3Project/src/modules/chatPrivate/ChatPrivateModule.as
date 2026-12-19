package modules.chatPrivate
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.vo.module.FriendVo;
   import modules.ModuleBasic;
   import modules.chatPrivate.mvc.view.ChatPrivateBuilder;
   import modules.chatPrivate.mvc.view.ChatPrivateItem;
   import modules.chatPrivate.mvc.view.ChatPrivateProduct;
   import modules.utils.CreateComponent;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   
   public class ChatPrivateModule extends ModuleBasic
   {
      
      private var product:ChatPrivateProduct;
      
      private var items:Vector.<ChatPrivateItem>;
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      private var index:int = 0;
      
      private var itemHeight:int = 41;
      
      public function ChatPrivateModule()
      {
         super(false);
      }
      
      override public function initialization() : void
      {
         this.moduleName = "chatPrivate";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         items = new Vector.<ChatPrivateItem>();
         createScroll();
      }
      
      override protected function init() : void
      {
         mainContent.stage.addEventListener("keyDown",onKeyDown);
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = int(param1.keyCode);
         if(_loc2_ == 13)
         {
            this.backFunction({
               "type":1,
               "data":product.inputData
            });
         }
      }
      
      protected function createScroll() : void
      {
         container = new Sprite();
         container.graphics.drawRect(0,0,168,300);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,335,160,168,300,null,false);
         scrollBar.isAutoBottom = true;
         this.addChild(scrollBar);
      }
      
      public function setListData(param1:Array) : void
      {
         var _loc5_:ChatPrivateProduct = null;
         var _loc3_:Number = NaN;
         var _loc8_:int = 0;
         var _loc7_:Object = null;
         var _loc2_:Object = null;
         var _loc6_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc7_ = param1[_loc8_];
            if(_loc7_ is FriendVo)
            {
               _loc3_ = Number(_loc7_.uid);
            }
            _loc5_ = ChatPrivateBuilder.getIns().getProduct(_loc7_.uid);
            if(_loc5_ == null)
            {
               _loc5_ = ChatPrivateBuilder.getIns().createProduct(_loc7_.uid);
               _loc5_.setData(_loc7_);
            }
            _loc8_++;
         }
         _loc8_ = 0;
         for(var _loc4_:String in ChatPrivateBuilder.getIns().list)
         {
            _loc5_ = ChatPrivateBuilder.getIns().list[_loc4_];
            _loc5_.sendBtn.addEventListener("click",onClick);
            _loc5_.item.newAddEventListener("event-click",onClickItem);
            _loc5_.item.newAddEventListener("change",onClickItem);
            if(_loc5_.friendVo.uid == _loc3_)
            {
               index = _loc8_;
            }
            _loc6_ = 0;
            while(_loc6_ < param1.length)
            {
               _loc7_ = param1[_loc6_];
               if(_loc7_.uid == _loc5_.friendVo.uid)
               {
                  if(_loc7_.hasOwnProperty("content"))
                  {
                     _loc2_ = _loc7_.content;
                     addItem(_loc8_,_loc2_,_loc5_);
                  }
               }
               _loc6_++;
            }
            _loc2_ = null;
            addItem(_loc8_++,_loc2_,_loc5_);
         }
         showMessage();
      }
      
      private function addNewItem(param1:Object) : void
      {
         var _loc3_:ChatPrivateProduct = null;
         var _loc2_:Object = null;
         if(param1.uid != GameData.uid)
         {
            _loc3_ = ChatPrivateBuilder.getIns().createProduct(param1.uid);
            _loc3_.setData(param1);
            _loc3_.sendBtn.addEventListener("click",onClick);
            _loc3_.item.newAddEventListener("event-click",onClickItem);
            _loc3_.item.newAddEventListener("change",onClickItem);
            if(param1.hasOwnProperty("content"))
            {
               _loc2_ = param1.content;
            }
            addItem(items.length,_loc2_,_loc3_);
         }
      }
      
      private function addItem(param1:int, param2:Object, param3:ChatPrivateProduct) : void
      {
         container.addChild(param3.item);
         if(param3.item.index != param1)
         {
            param3.item.y = items.length * itemHeight;
         }
         param3.item.index = param1;
         if(param2 != null)
         {
            param3.item.push(param2);
         }
         if(items.indexOf(param3.item) == -1)
         {
            items.push(param3.item);
         }
      }
      
      private function onClickItem(param1:MoonEvent) : void
      {
         var _loc2_:* = 0;
         var _loc4_:* = 0;
         var _loc3_:ChatPrivateItem = param1.data as ChatPrivateItem;
         index = _loc3_.index;
         if(param1.type != "event-click")
         {
            if(items.length == 1)
            {
               return;
            }
            _loc3_.p.removeToView(this);
            ChatPrivateBuilder.getIns().removeProduct(String(_loc3_.p.friendVo.uid));
            _loc2_ = 0;
            _loc4_ = 0;
            while(_loc4_ < items.length)
            {
               if(items[_loc4_].index == index)
               {
                  _loc2_ = _loc4_;
                  items.splice(_loc4_,1);
                  break;
               }
               _loc4_++;
            }
            _loc4_ = _loc2_;
            while(_loc4_ < items.length)
            {
               items[_loc4_].y -= itemHeight;
               _loc4_++;
            }
            if(_loc2_ == items.length)
            {
               index = _loc2_ - 1;
            }
            else
            {
               index = _loc2_;
            }
         }
         showMessage();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_send" === _loc3_)
         {
            this.backFunction({
               "type":1,
               "data":product.inputData
            });
         }
      }
      
      private function showMessage() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].index = _loc1_;
            items[_loc1_].p.removeToView(this);
            if(index == _loc1_)
            {
               product = items[_loc1_].p;
            }
            _loc1_++;
         }
         product && product.addToView(this);
      }
      
      public function getBtn(param1:*) : SimpleButton
      {
         return mainContent[param1] as SimpleButton;
      }
      
      public function setOutPutData(param1:Object) : void
      {
         var _loc2_:ChatPrivateProduct = null;
         if(product.friendVo.name == param1.name || param1.uid == GameData.uid)
         {
            product.setOutPutData(param1);
         }
         else
         {
            _loc2_ = ChatPrivateBuilder.getIns().getProduct(param1.name);
            if(_loc2_)
            {
               _loc2_.item.push(param1.content);
            }
            else
            {
               addNewItem(param1);
            }
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:ChatPrivateProduct = null;
         mainContent.stage.removeEventListener("keyDown",onKeyDown);
         scrollBar.removeFromParent(true);
         scrollBar = null;
         for(var _loc2_:String in ChatPrivateBuilder.getIns().list)
         {
            _loc1_ = ChatPrivateBuilder.getIns().list[_loc2_];
            _loc1_.sendBtn.removeEventListener("click",onClick);
            _loc1_.item.newRemoveEventListener("event-click",onClickItem);
            _loc1_.item.newRemoveEventListener("change",onClickItem);
         }
         container = null;
         super.destroy();
      }
   }
}

