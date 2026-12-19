package modules.everyDayActive.view
{
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.everyDayActive.model.EveryDayVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   
   public class EveryDayListView extends BasicView implements IData
   {
      
      private static var container:Sprite;
      
      private static var scrollBar:ScrollBar;
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      public function EveryDayListView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "everyDayActive";
         mainPanel = getMovieClip("list_panel");
         this.addChild(mainPanel);
         createScrollBar();
         createItems();
      }
      
      private function createScrollBar() : void
      {
         container = new Sprite();
         container.graphics.beginFill(0,0);
         container.graphics.drawRect(0,0,551,261);
         scrollBar = CreateComponent.createScroll(container,750,199,container.width,container.height,null);
         this.addChild(container);
         this.addChild(scrollBar);
      }
      
      private function createItems() : void
      {
         var _loc1_:Item = null;
         var _loc3_:int = 0;
         var _loc2_:Array = ItemVoManager.getIns().livenessVos;
         Unify.arraySortByParam(_loc2_,"order");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item();
            _loc1_.y = _loc1_.height * _loc3_;
            _loc1_.vo = _loc2_[_loc3_];
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.newAddEventListener("top",onClick);
            _loc1_.newAddEventListener("bottom",onClick);
            items.push(_loc1_);
            container.addChild(_loc1_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         switch(param1.type)
         {
            case "event-click":
               this.newDispatchEvent("event-click",param1.data);
               break;
            case "top":
               changeSeat(_loc2_,0);
               break;
            case "bottom":
               changeSeat(_loc2_,1);
         }
      }
      
      private function changeSeat(param1:Item, param2:int) : void
      {
         var _loc3_:int = 0;
         items.splice(items.indexOf(param1),1);
         if(param2 == 0)
         {
            items.unshift(param1);
         }
         else
         {
            items.push(param1);
         }
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            param1 = items[_loc3_];
            param1.y = param1.height * _loc3_;
            _loc3_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Object = null;
         var _loc6_:EveryDayVo = param1 as EveryDayVo;
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc3_ = items[_loc5_];
            _loc2_ = _loc6_.tasks[_loc3_.vo.id];
            _loc3_.setData(_loc2_);
            _loc5_++;
         }
         var _loc4_:Vector.<Item> = items.concat();
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            _loc3_.update();
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import flash.text.TextFormat;
import models.vo.module.LivenessVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.utils.CreateComponent;
import modules.utils.IconLoad;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   public static const TOP:String = "top";
   
   public static const BOTTOM:String = "bottom";
   
   public var vo:LivenessVo;
   
   private var data:Object;
   
   private var btnMore:McMoreButton;
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var iconLoad:IconLoad;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "everyDayActive";
      mainPanel = getMovieClip("item");
      this.addChild(mainPanel);
      btnMore = createMcMoreButton("btn_more",mainPanel);
      btnMore.newRemoveEventListener("event-down",onMoonHandler);
      btnMore.newAddEventListener("event-up",onMoonHandler);
      createTxt();
   }
   
   private function createIcon() : void
   {
      iconLoad = new IconLoad();
      iconLoad.type = "everyDayActive";
      iconLoad.load(vo.iconId);
      iconLoad.x = 10;
      iconLoad.y = 10;
      this.addChild(iconLoad);
   }
   
   override protected function render() : void
   {
      txt1.htmlText = TipsManager.line(vo.describe + "\n活跃度：" + vo.activePoint,3);
      createIcon();
   }
   
   private function createTxt() : void
   {
      txt1 = CreateComponent.createTextMultiline(147,9,322,60,"none",18,0,false);
      txt2 = createTextField(255,32,168,25,"left",18,13382400);
      this.addChild(txt1);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      txt2.text = "当前进度：" + param1.progress + "/" + vo.completeNum;
      var _loc2_:TextFormat = new TextFormat();
      _loc2_.color = param1.progress >= vo.completeNum ? 65280 : 16711680;
      txt2.setTextFormat(_loc2_);
      if(hasReward)
      {
         btnMore.setCurrentFame(1);
      }
      else if(param1.isCompleted == 2)
      {
         btnMore.removeEvent();
         btnMore.buttonmc.gotoAndStop(7);
      }
   }
   
   public function update() : void
   {
      trace(vo.id,vo.name,data.isCompleted);
      if(data.isCompleted == 1)
      {
         this.newDispatchEvent("top");
      }
      else if(data.isCompleted == 2)
      {
         this.newDispatchEvent("bottom");
      }
   }
   
   public function get hasReward() : Boolean
   {
      return data.isCompleted == 1;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(hasReward)
      {
         this.newDispatchEvent("event-click",{
            "type":0,
            "id":data.id
         });
      }
      else
      {
         this.newDispatchEvent("event-click",{
            "type":1,
            "module":vo.relatedUI,
            "moduleChild":vo.relatedUIchild,
            "vo":vo
         });
      }
   }
}
