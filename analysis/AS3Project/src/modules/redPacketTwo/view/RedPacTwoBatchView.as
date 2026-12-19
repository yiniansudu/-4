package modules.redPacketTwo.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.redPacket.model.RedPacketManager;
   
   public class RedPacTwoBatchView extends BasicView
   {
      
      private var prev:ItemPrev;
      
      private var next:ItemNext;
      
      private var param:Object;
      
      private var isMake:Boolean;
      
      public function RedPacTwoBatchView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("batchPanel");
         super.render();
         prev = new ItemPrev(mainPanel["prev"]);
         next = new ItemNext(mainPanel["next"]);
         prev.getBtn("btnStart").addEventListener("click",onClick);
         initData();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "btnStart":
               if(prev.hasCan)
               {
                  prev.getMainPanel().visible = false;
                  next.getMainPanel().visible = true;
                  isMake = true;
                  next.totalPage = prev.getTotalPage();
                  this.start();
               }
               else
               {
                  alert(0,"道具不足");
               }
               break;
            case "btnStop":
               isMake = false;
               next.stopHandler();
               break;
            case "btnReturn":
               prev.getMainPanel().visible = true;
               next.getMainPanel().visible = false;
               next.removeData();
               prev.reset();
               break;
            case "btnContinue":
               next.continueHandler();
               isMake = true;
               this.start();
         }
      }
      
      private function start() : void
      {
         this.newDispatchEvent("event-click");
         next.continueHandler();
      }
      
      public function setData(param1:Object) : void
      {
         prev.getMainPanel().visible = true;
         next.getMainPanel().visible = false;
         param = param1;
         initData();
      }
      
      public function updateData(param1:Object) : void
      {
         if(next)
         {
            next.updateData(param1);
         }
      }
      
      private function initData() : void
      {
         if(prev && param)
         {
            prev.setData(param);
            next.removeData();
         }
      }
      
      public function get isContinue() : Boolean
      {
         return isMake && next.remain > 0;
      }
      
      public function get data() : Object
      {
         var _loc1_:int = 0;
         if(RedPacketManager.getIns().recNum > 0)
         {
            _loc1_ = 1;
         }
         else if(RedPacketManager.getIns().conNum > 0)
         {
            _loc1_ = 2;
         }
         if(this.param.idType == 3)
         {
            _loc1_ = 3;
         }
         return {
            "id":param.id,
            "type":_loc1_
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.basic.BasicViewScroll;
import modules.redPacket.model.RedPacketManager;
import org.moon.TextManager;
import org.moon.sun.McNumberBar;

class ItemPrev extends BasicView
{
   
   private var mcNumberBar:McNumberBar;
   
   private var totalPage:int = 1;
   
   private var data:Object;
   
   public function ItemPrev(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      getBtn("btnMax").addEventListener("click",onClick);
      createMcNumberBar();
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      setDataUpdate();
   }
   
   private function createMcNumberBar() : void
   {
      mcNumberBar = new McNumberBar();
      var _loc2_:TextField = TextManager.createInputTextField(120,1,44,23,"none",16,16777215);
      var _loc1_:MovieClip = mainPanel["numMc"];
      _loc1_.addChild(_loc2_);
      _loc2_.text = "1";
      mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
      mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
      mcNumberBar.addTextItem(_loc2_);
      mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
   }
   
   public function reset() : void
   {
      setDataUpdate();
   }
   
   private function setDataUpdate() : void
   {
      if(this.data.idType == 2)
      {
         totalPage = RedPacketManager.getIns().maxNum;
      }
      else
      {
         totalPage = RedPacketManager.getIns().maxNum3;
      }
      mcNumberBar.totalPage = totalPage;
      mcNumberBar.setCurrentPageAndUpdatePage(1);
   }
   
   public function getTotalPage() : int
   {
      return mcNumberBar.currentPage;
   }
   
   public function get hasCan() : Boolean
   {
      return true;
   }
}

class ItemNext extends BasicViewScroll
{
   
   private var index:int = 1;
   
   public var totalPage:int = 1;
   
   public var remain:int = 1;
   
   private var txtNum:TextField;
   
   public function ItemNext(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      continueHandler();
      createScroll(365,5,357,265);
      mainPanel.addChild(container);
      mainPanel.addChild(scrollBar);
      scrollBar.isAutoBottom = true;
      txtNum = createTextField(4,288,187,25,"left",16,6233605,false);
      mainPanel.addChild(txtNum);
   }
   
   public function removeData() : void
   {
      index = 1;
      remain = 1;
      container.removeChildren();
   }
   
   public function updateData(param1:Object) : void
   {
      var _loc2_:Array = null;
      var _loc4_:TextField = null;
      var _loc5_:int = 0;
      var _loc3_:Object = null;
      if(param1.hasOwnProperty("items"))
      {
         _loc2_ = param1.items;
         _loc4_ = createTextField(0,0,10,10,"left",16,6233605,false);
         _loc4_.text = "第" + index + "次开启获得:";
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc4_.appendText(ItemVoManager.getIns().getPropName(_loc3_.id) + "X" + _loc3_.count);
            _loc5_++;
         }
         if(_loc2_.length == 0)
         {
            _loc4_.text = "第" + index + "次开启失败:";
         }
         addItem(_loc4_);
         _loc4_.y = _loc4_.height * (index - 1);
      }
      remain = int(totalPage - index);
      txtNum.text = "剩余开启次数：" + remain;
      index = Number(index) + 1;
      if(remain == 0)
      {
         overHandler();
      }
   }
   
   public function overHandler() : void
   {
   }
   
   public function stopHandler() : void
   {
   }
   
   public function continueHandler() : void
   {
   }
}
