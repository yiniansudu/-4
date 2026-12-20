package modules.batch.view
{
   import controllers.SecondPassWordCmd;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.PropVo;
   import modules.basic.BasicView;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class ABasicBatchView extends BasicView
   {
      
      protected var mcNumberBar:McNumberBar;
      
      protected var totalPage:int = 1;
      
      protected var propVo:PropVo;
      
      protected var showView:ShowView;
      
      protected var propMessage:PropMessage;
      public var directUse:Boolean;
      
      public function ABasicBatchView()
      {
         this.moduleName = "batch";
         super();
      }
      
      public function setView(param1:String) : void
      {
         this.mainPanel = this.addMovieClip(param1);
         this.addBtnEventByName("btn_close");
         this.addBtnEventByName("btnMax");
         this.addBtnEventByName("btnStart");
         createMcNumberBar();
         this.showView = new ShowView(this.moduleName);
         this.showView.newAddEventListener("start",onStart);
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         this.newDispatchEvent("start",param1.data);
      }
      
      public function batchShow(param1:Object) : void
      {
         this.showView.batchShow(param1);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.target.name;
         if(_loc2_ == "btnMax")
         {
            mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
         }
         else if(_loc2_ == "btnStart")
         {
            if(!directUse || SecondPassWordCmd.doSecond(null,{},null,openShowView))
            {
               this.openShowView();
            }
         }
         else
         {
            this.newDispatchEvent("event-click",null,_loc2_);
         }
      }
      
      protected function openShowView() : void
      {
         if(!this.stage || this.showView.parent)
         {
            return;
         }
         var player:Object = UserModelManager.getIns().getCurretPlayerInfo();
         var count:int = directUse ? Math.min(mcNumberBar.currentPage,
            player.itemsBag.getItemNumById(propVo.id)) : mcNumberBar.currentPage;
         if(count < 1)
         {
            return;
         }
         this.addChild(this.showView);
         this.showView.setData(propVo,count,directUse,player.pNum);
      }
      
      public function setData(param1:Object) : void
      {
         this.propVo = param1 as PropVo;
         setDataUpdate();
         setPropMessage();
      }
      
      protected function setPropMessage() : void
      {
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
      
      protected function resetTotal() : void
      {
         totalPage = Math.floor(totalPage / 3);
         mcNumberBar.totalPage = totalPage;
      }
      
      public function reset() : void
      {
         setDataUpdate();
      }
      
      private function setDataUpdate() : void
      {
         totalPage = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(propVo.id);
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
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         this.removeBtnEventByName("btnMax");
         this.removeBtnEventByName("btnStart");
         this.showView.dispose();
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.setTimeout;
import models.constants.Const;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.PropVo;
import modules.basic.BasicViewScroll;
import modules.utils.Unify;
import org.moon.TipsManager;

class ShowView extends BasicViewScroll
{
   
   protected var propVo:PropVo;
   
   protected var index:int;
   
   protected var total:int;
   
   protected var txtRemain:TextField;
   private var directUse:Boolean;
   private var playerNum:int;
   private var stopped:Boolean;
   
   public function ShowView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = addMovieClip("showPanel");
      this.addBtnEventByName("btn_close");
      createScroll(680,168,420,270);
      mainPanel.addChild(container);
      mainPanel.addChild(scrollBar);
      scrollBar.isAutoBottom = true;
      txtRemain = this.createTextField(261,460,132,25,"left",18,0,false);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(param1.target.name == "btn_close")
      {
         Unify.sendNotification(Const.CLOSE_MODULE,null,"batch");
      }
   }
   
   public function setData(param1:PropVo, param2:int, direct:Boolean, pNum:int) : void
   {
      this.propVo = param1;
      directUse = direct;
      playerNum = pNum;
      stopped = false;
      this.getMc("bg").gotoAndStop(directUse ? 2 : param1.batch);
      this.total = param2;
      this.index = 0;
      this.removeAll();
      this.start();
      this.updateRemain();
   }
   
   protected function start() : void
   {
      if(this.stage && !stopped)
      {
         this.newDispatchEvent("start",{"propVo":propVo,"pNum":playerNum});
      }
   }
   
   protected function updateRemain() : void
   {
      txtRemain.text = "剩余次数：" + (total - index);
   }
   
   public function batchShow(param1:Object) : void
   {
      var _loc7_:int = 0;
      var _loc5_:Object = null;
      if(!this.stage || stopped)
      {
         return;
      }
      index = Number(index) + 1;
      var _loc6_:TextField = createTextField(0,0,10,10,"left",16,6233605,false);
      _loc6_.multiline = true;
      var _loc2_:Array = param1.items;
      if(directUse)
      {
         stopped = !param1.success;
         _loc6_.text = "第" + index + "次" +
            (stopped ? "未完成，已停止批量使用" : "使用成功" + (param1.reward ? "：" + param1.reward : ""));
         if(_loc6_.text.length > 31)
         {
            _loc6_.htmlText = TipsManager.setBr(_loc6_.text,30);
         }
      }
      else if(param1.isSuccess == 1)
      {
         _loc6_.text = "第" + index + "次合成获得:";
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc7_];
            if(_loc5_.hasOwnProperty("item"))
            {
               _loc5_ = {
                  "id":_loc5_.item.id,
                  "count":_loc5_.item.count
               };
            }
            _loc6_.appendText(ItemVoManager.getIns().getPropName(_loc5_.id) + "X" + _loc5_.count);
            _loc7_++;
         }
      }
      else
      {
         _loc6_.text = Unify.tip(356,index);
      }
      addItem(_loc6_);
      _loc6_.y = _loc6_.height * (index - 1);
      this.updateRemain();
      if(!stopped && index < total)
      {
         setTimeout(start,200);
      }
   }
   
   override public function dispose() : void
   {
      stopped = true;
      this.removeBtnEventByName("btn_close");
      super.dispose();
   }
}
