package modules.soul.view
{
   import modules.soul.model.SoulModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McTabBar;
   
   public class SoulHandbookView extends SoulBasicView
   {
      
      private var tabbar:McTabBar;
      
      private var bookItems:Vector.<BookItem> = new Vector.<BookItem>();
      
      protected var mcNPNBar:McNextPrevNumBar;
      
      private var onePageNum:int = 4;
      
      private var handBookData:Array;
      
      public function SoulHandbookView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("handbook_panel");
         this.createNumBar();
      }
      
      protected function createNumBar() : void
      {
         mcNPNBar = new McNextPrevNumBar();
         mainPanel.addChild(mcNPNBar);
         mcNPNBar.newAddEventListener("change",onNumTabBarHandler);
      }
      
      override protected function render() : void
      {
         var _loc1_:BookItem = null;
         var _loc3_:int = 0;
         super.render();
         this.addChild(mainPanel);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = new BookItem();
            _loc1_.x = 215;
            _loc1_.y = 110 + 95 * _loc3_;
            this.addChild(_loc1_);
            bookItems.push(_loc1_);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc3_++;
         }
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_.push("btn_" + _loc3_);
            _loc3_++;
         }
         this.hides(_loc2_);
         this.show("btn_0");
         tabbar = getMcTabBar(_loc2_,mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:BookItem = null;
         removeBookItems();
         var _loc6_:Array = [];
         var _loc4_:int = int(param1.data) - 1;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc2_ < handBookData.length)
            {
               _loc6_.push(handBookData[_loc2_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = bookItems[_loc5_];
            _loc3_.addData(_loc6_[_loc5_]);
            _loc5_++;
         }
      }
      
      private function removeBookItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BookItem = null;
         _loc2_ = 0;
         while(_loc2_ < bookItems.length)
         {
            _loc1_ = bookItems[_loc2_];
            _loc1_.removeData();
            _loc2_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BookItem = null;
         handBookData = SoulModelManager.getIns().handBookData(tabbar.tabbarIndex);
         removeBookItems();
         var _loc4_:Array = SoulModelManager.getIns().handBookData(tabbar.tabbarIndex);
         _loc3_ = 0;
         while(_loc3_ < bookItems.length)
         {
            _loc2_ = bookItems[_loc3_];
            if(_loc3_ < _loc4_.length)
            {
               _loc2_.addData(_loc4_[_loc3_]);
            }
            _loc3_++;
         }
         mcNPNBar.setData(Math.ceil(handBookData.length / onePageNum));
         mcNPNBar.createPageBar(490,490);
      }
      
      override public function clear() : void
      {
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BookItem = null;
         _loc2_ = 0;
         while(_loc2_ < bookItems.length)
         {
            _loc1_ = bookItems[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         bookItems.length = 0;
         bookItems = null;
         if(mcNPNBar)
         {
            mcNPNBar.newRemoveEventListener("change",onNumTabBarHandler);
            mcNPNBar.removeFromParent(true);
            mcNPNBar = null;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.basic.BasicLabel;
import org.moon.event.MoonEvent;

class BookItem extends BasicView
{
   
   private var minItems:Vector.<MinItem> = new Vector.<MinItem>();
   
   private var addArrow:MovieClip;
   
   private var bookId:int;
   
   public function BookItem()
   {
      var _loc1_:MinItem = null;
      var _loc2_:int = 0;
      super();
      this.moduleName = "soul";
      addArrow = getMovieClip("handbook_add_arrow");
      this.addChild(addArrow);
      _loc2_ = 0;
      while(_loc2_ < 5)
      {
         _loc1_ = new MinItem();
         _loc1_.x = 81 * _loc2_;
         if(_loc2_ == 4)
         {
            _loc1_.x = 385;
         }
         this.addChild(_loc1_);
         minItems.push(_loc1_);
         _loc2_++;
      }
      btnHc.addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"bookId":bookId});
   }
   
   public function removeData() : void
   {
      this.visible = false;
   }
   
   public function addData(param1:Object) : void
   {
      var _loc5_:ItemVo = null;
      var _loc7_:int = 0;
      var _loc4_:MinItem = null;
      var _loc2_:Number = NaN;
      this.visible = true;
      bookId = int(param1.id);
      var _loc3_:int = 0;
      _loc7_ = 0;
      while(_loc7_ < minItems.length)
      {
         _loc4_ = minItems[_loc7_];
         _loc4_.visible = false;
         if(_loc7_ == minItems.length - 1)
         {
            _loc5_ = new ItemVo();
            _loc5_.id = bookId;
            _loc5_.count = 1;
            _loc4_.propBody.addPropByItemVo(_loc5_,5,5);
            _loc4_.visible = true;
         }
         else
         {
            _loc2_ = Number(param1.itemIds[_loc7_]);
            if(_loc2_ > 0)
            {
               _loc5_ = new ItemVo();
               _loc5_.id = _loc2_;
               _loc5_.count = int(param1.nums[_loc7_]);
               _loc4_.propBody.addPropByItemVo(_loc5_,5,5);
               _loc4_.visible = true;
               _loc3_++;
            }
         }
         if(_loc4_.propBody.prop)
         {
            _loc4_.label.text = _loc4_.propBody.prop.Name;
         }
         _loc7_++;
      }
      var _loc6_:Array = [];
      _loc7_ = 0;
      while(_loc7_ < minItems.length - 1)
      {
         _loc6_.push(minItems[_loc7_]);
         _loc7_++;
      }
      if(_loc3_ == 2)
      {
         Unify.displayRank(_loc6_,4,15,0,_loc3_ * 60,0);
      }
      else
      {
         Unify.displayRank(_loc6_,4,15,0,90,0);
      }
   }
   
   private function get btnHc() : SimpleButton
   {
      return addArrow["btn_hc"] as SimpleButton;
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:MinItem = null;
      btnHc.removeEventListener("click",onClick);
      _loc2_ = 0;
      while(_loc2_ < minItems.length)
      {
         _loc1_ = minItems[_loc2_];
         _loc1_.dispose();
         _loc1_ = null;
         _loc2_++;
      }
      minItems.length = 0;
      minItems = null;
   }
}

class MinItem extends BasicView
{
   
   public var propBody:PropBody;
   
   public var label:BasicLabel;
   
   public function MinItem()
   {
      super();
      this.moduleName = "soul";
      propBody = new PropBody(getMovieClip("handbook_propbody"));
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseHandler);
      label = new BasicLabel(14);
      this.addChild(propBody);
      this.addChild(label);
      this.label.y = propBody.height + 2;
      this.label.newAddEventListener("change",onChange);
      this.label.text = "这是个材料名";
   }
   
   private function onMouseHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"mall");
      }
   }
   
   private function onChange(param1:MoonEvent) : void
   {
      this.label.x = propBody.width - label.width >> 1;
   }
   
   override public function dispose() : void
   {
      if(propBody)
      {
         propBody.removeEvent();
         propBody.newRemoveEventListener("mouseOver",onMouseHandler);
         propBody.dispose();
         propBody = null;
      }
      if(label)
      {
         label.newRemoveEventListener("change",onChange);
         label.dispose();
         label = null;
      }
   }
}
