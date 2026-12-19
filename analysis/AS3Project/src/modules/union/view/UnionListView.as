package modules.union.view
{
   import flash.display.MovieClip;
   import modules.union.model.UnionModelManager;
   import modules.utils.TipEvent;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionListView extends UnionBasicView
   {
      
      private var listItems:Vector.<ListItem> = new Vector.<ListItem>();
      
      private var copyDatas:Array = [];
      
      private var datas:Array = [];
      
      private var recommendData:Object;
      
      private var unionData:Object;
      
      private var activeData:Object;
      
      private var currentItem:ListItem;
      
      private var unionSeekView:UnionSeekView;
      
      private var tabbar:McTabBar;
      
      private var campBtn:BasicButton;
      
      private var title:MovieClip;
      
      private var tipEvent:TipEvent;
      
      public function UnionListView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ListItem = null;
         super.initialization();
         mainPanel = getMovieClip("union_list");
         title = this.getMc("title");
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new ListItem();
            mainPanel.addChild(_loc1_);
            _loc1_.x = 60;
            _loc1_.y = 88.6 + _loc1_.height * _loc2_;
            _loc1_.newAddEventListener("BTN_SQJL",onClick1);
            _loc1_.newAddEventListener("BTN_CXSQ",onClick1);
            listItems.push(_loc1_);
            _loc2_++;
         }
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3"],mainPanel);
         tabbar.tabbarIndex = 0;
         unionSeekView = new UnionSeekView(mainPanel["ss_mc"],1);
         unionSeekView.backFunction = seekBackFunction;
         unionSeekView.backShowTotalFun = seekBackShowTotalFun;
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("hydIcon",279);
         createCampBtn();
      }
      
      private function createCampBtn() : void
      {
         campBtn = new BasicButton();
         campBtn.label = "阵营";
         campBtn.name = "0";
         campBtn.x = 145;
         campBtn.y = 60;
         campBtn.width = 40;
         campBtn.alpha = 0;
         campBtn.buttonMode = false;
         this.addChild(campBtn);
         campBtn.newAddEventListener("event-up",onCheckCamp);
      }
      
      private function onCheckCamp(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         if(tabbar.tabbarIndex == 0)
         {
            return;
         }
         datas.length = 0;
         var _loc2_:int = int(campBtn.name) + 1;
         if(_loc2_ > 4)
         {
            campBtn.name = "0";
            datas = copyDatas.concat();
         }
         else
         {
            campBtn.name = "" + _loc2_;
            _loc3_ = 0;
            while(_loc3_ < copyDatas.length)
            {
               if(copyDatas[_loc3_].camp == int(campBtn.name))
               {
                  datas.push(copyDatas[_loc3_]);
               }
               _loc3_++;
            }
         }
         showList();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.getMc("ss_mc").visible = tabbar.tabbarIndex == 2;
         this.getMc("hydIcon").visible = tabbar.tabbarIndex == 1;
         if(tabbar.tabbarIndex == 0)
         {
            if(recommendData)
            {
               setData(recommendData);
            }
         }
         else if(tabbar.tabbarIndex == 1)
         {
            if(activeData)
            {
               setData(activeData);
            }
            else
            {
               this.newDispatchEvent("update",tabbar.tabbarIndex);
            }
         }
         else if(unionData)
         {
            setData(unionData);
         }
         else
         {
            this.newDispatchEvent("update",tabbar.tabbarIndex);
         }
         title.gotoAndStop(tabbar.tabbarIndex + 1);
      }
      
      private function seekBackFunction(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_] = copyDatas[param1[_loc2_]];
            _loc2_++;
         }
         datas = param1;
         showList();
      }
      
      private function seekBackShowTotalFun() : void
      {
         datas = copyDatas.concat();
         showList();
      }
      
      override public function setData(param1:Object) : void
      {
         this.datas = param1.list.concat();
         this.copyDatas = datas.concat();
         UnionModelManager.getIns().unionList = copyDatas;
         unionSeekView.setSeekDatas(copyDatas);
         showList();
      }
      
      private function showList() : void
      {
         total = Math.ceil(datas.length / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
            mcPageBar = null;
         }
         if(total > 1)
         {
            mcPageBar = createPageBar(470,505);
         }
         updateNextPage();
      }
      
      override protected function updateNextPage() : void
      {
         var _loc5_:int = 0;
         var _loc1_:ListItem = null;
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         if(mcPageBar)
         {
            _loc4_ = mcPageBar.currentPage - 1;
            super.updateNextPage();
         }
         var _loc3_:Array = UnionModelManager.getIns().getCurrentPageArray(datas,listNum,_loc4_);
         _loc5_ = 0;
         while(_loc5_ < listNum)
         {
            _loc1_ = listItems[_loc5_];
            _loc1_.visible = false;
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_];
            _loc2_.index = _loc5_ + 1 + _loc4_ * listNum;
            _loc1_ = listItems[_loc5_];
            _loc1_.visible = true;
            _loc1_.setData(_loc2_,tabbar.tabbarIndex);
            _loc5_++;
         }
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      private function onClick1(param1:MoonEvent) : void
      {
         currentItem = param1.currentTarget as ListItem;
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setShowBtn(param1:int, param2:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         currentItem.setShowBtn(param1);
         _loc4_ = 0;
         while(_loc4_ < datas.length)
         {
            _loc3_ = datas[_loc4_];
            if(_loc3_.leagueId == param2)
            {
               _loc3_.isApply = param1;
               break;
            }
            _loc4_++;
         }
      }
      
      public function setUnionDataList(param1:Object) : void
      {
         unionData = param1;
      }
      
      public function setRecommendDataList(param1:Object) : void
      {
         recommendData = param1;
      }
      
      public function setActiveDataList(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param1.list.length)
         {
            _loc2_.push(JSON.parse(param1.list[_loc3_]));
            _loc3_++;
         }
         param1.list = _loc2_;
         activeData = param1;
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         tabbar.tabbarIndex = param1;
      }
      
      public function get hasRecommendData() : Boolean
      {
         return recommendData.list.length > 0;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < listItems.length)
         {
            listItems[_loc1_].newRemoveEventListener("BTN_SQJL",onClick1);
            listItems[_loc1_].newRemoveEventListener("BTN_CXSQ",onClick1);
            listItems[_loc1_].removeFromParent(true);
            listItems[_loc1_] = null;
            _loc1_++;
         }
         listItems.length = 0;
         listItems = null;
         copyDatas.length = 0;
         datas.length = 0;
         copyDatas = null;
         datas = null;
         recommendData = null;
         unionData = null;
         unionSeekView.dispose();
         unionSeekView = null;
         if(campBtn)
         {
            campBtn.removeFromParent(true);
            campBtn = null;
         }
         super.dispose();
      }
   }
}

import com.game.utils.StringUtils;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.utils.CreateComponent;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;

class ListItem extends BasicView
{
   
   private var rankTxt:TextField;
   
   private var campTxt:TextField;
   
   private var nameTxt:TextField;
   
   private var levelTxt:TextField;
   
   private var numberTxt:TextField;
   
   private var hostTxt:TextField;
   
   private var expTxt:TextField;
   
   private var data:Object;
   
   private var index:int = 0;
   
   private var inviteNotice:String = "";
   
   private var introduce:MovieClip;
   
   private var tipEvent:TipEvent;
   
   public function ListItem()
   {
      super();
      this.moduleName = "union";
      this.mainPanel = getMovieClip("union_list_item");
      this.addChild(mainPanel);
      mainPanel.btn_cxsq.x = mainPanel.btn_sqjr.x;
      mainPanel.btn_sqjr.addEventListener("click",onClick);
      mainPanel.btn_cxsq.addEventListener("click",onClick);
      mainPanel.btn_lmjs.addEventListener("mouseOver",onMouseMove);
      tipEvent = new TipEvent(this);
   }
   
   override protected function render() : void
   {
      introduce = getMovieClip("show_introduce");
      var _loc1_:TextField = CreateComponent.createTextMultiline(27,65,202,127,"none",18,0,false);
      introduce.addChild(_loc1_);
      introduce.txt = _loc1_;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == mainPanel.btn_sqjr)
      {
         this.newDispatchEvent("BTN_SQJL",{"leagueId":data.leagueId});
      }
      else if(param1.currentTarget == mainPanel.btn_cxsq)
      {
         this.newDispatchEvent("BTN_CXSQ",{"leagueId":data.leagueId});
      }
   }
   
   private function onMouseMove(param1:MouseEvent) : void
   {
      if(param1.type == "mouseOver")
      {
         if(inviteNotice == "" || inviteNotice == null)
         {
            inviteNotice = "联盟介绍";
         }
         introduce.txt.text = inviteNotice;
         TipsManager.getIns().showSimpleCustom(introduce,mainPanel.btn_lmjs);
      }
   }
   
   public function setData(param1:Object, param2:int) : void
   {
      var _y:int;
      var size:int;
      var color:uint;
      var isGlowFilter:Boolean;
      var data:Object = param1;
      var index:int = param2;
      this.data = data;
      _y = 9;
      size = 16;
      color = 0;
      isGlowFilter = false;
      if(data.index <= 3)
      {
         if(data.index == 1)
         {
            color = 16776960;
         }
         else if(data.index == 2)
         {
            color = 16777215;
         }
         else if(data.index == 3)
         {
            color = 15114857;
         }
         isGlowFilter = true;
      }
      if(rankTxt)
      {
         this.removeChild(rankTxt);
         rankTxt = null;
         this.removeChild(nameTxt);
         nameTxt = null;
         this.removeChild(levelTxt);
         levelTxt = null;
         this.removeChild(numberTxt);
         numberTxt = null;
         this.removeChild(hostTxt);
         hostTxt = null;
         this.removeChild(expTxt);
         expTxt = null;
         this.removeChild(campTxt);
         campTxt = null;
      }
      if(data.hasOwnProperty("inviteNotice"))
      {
         inviteNotice = StringUtils.filterChatContent(data.inviteNotice);
      }
      rankTxt = devLocal_createTextField(13,_y,55,30,"center",size,color,isGlowFilter);
      campTxt = devLocal_createTextField(85,_y,48,30,"center",size,color,isGlowFilter);
      nameTxt = devLocal_createTextField(140,_y,118,30,"center",size,color,isGlowFilter);
      levelTxt = devLocal_createTextField(277,_y,55,30,"center",size,color,isGlowFilter);
      numberTxt = devLocal_createTextField(328,_y,95,30,"center",size,color,isGlowFilter);
      hostTxt = devLocal_createTextField(420,_y,190,30,"center",size,color,isGlowFilter);
      expTxt = devLocal_createTextField(610,_y,102,30,"center",size,color,isGlowFilter);
      nameTxt.name = "nameTxt";
      rankTxt.text = nameTxt.text = levelTxt.text = numberTxt.text = hostTxt.text = expTxt.text = "----";
      mainPanel.levelMc.visible = false;
      mainPanel.btn_cxsq.visible = mainPanel.btn_sqjr.visible = false;
      if(UnionModelManager.getIns().unionId == "NONE" || UnionModelManager.getIns().unionId == null)
      {
         if(data.isApply == 1)
         {
            mainPanel.btn_cxsq.visible = true;
         }
         else
         {
            mainPanel.btn_sqjr.visible = true;
         }
         if(data.userNum == data.numMax)
         {
            mainPanel.btn_cxsq.visible = mainPanel.btn_sqjr.visible = false;
         }
      }
      nameTxt.text = StringUtils.filterChatContent(data.name);
      levelTxt.text = data.level;
      hostTxt.text = data.leaderName;
      numberTxt.text = data.userNum + "/" + data.numMax;
      rankTxt.text = data.index;
      expTxt.text = data.exp;
      if(data.camp == null)
      {
         data.camp = 0;
      }
      campTxt.text = UnionModelManager.getIns().getCampName(data.camp);
      if(data.index <= 3)
      {
         mainPanel.levelMc.visible = true;
         mainPanel.levelMc.gotoAndStop(data.index);
         rankTxt.text = "";
      }
      tipEvent.removeAll();
      tipEvent.addDisplayEvent("nameTxt",0,"");
      tipEvent.addClickEvent("nameTxt",(function():*
      {
         var callBack:Function;
         return callBack = function():void
         {
            Unify.copyString(data.leagueId);
         };
      })(),4);
      if(data.hasOwnProperty("vitality"))
      {
         expTxt.text = data.vitality;
      }
      if(data.hasOwnProperty("time"))
      {
         expTxt.text = DateModelManager.getIns().getRemainDayAndTime(data.time);
      }
   }
   
   public function setShowBtn(param1:int) : void
   {
      mainPanel.btn_cxsq.visible = mainPanel.btn_sqjr.visible = false;
      if(param1 == 1)
      {
         mainPanel.btn_cxsq.visible = true;
      }
      else
      {
         mainPanel.btn_sqjr.visible = true;
      }
   }
   
   private function devLocal_createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0) : TextField
   {
      var _loc10_:TextField = CreateComponent.createTextField(param1,param2,param3,param4,"center",param6,param7,param8);
      this.addChild(_loc10_);
      return _loc10_;
   }
   
   override public function dispose() : void
   {
      mainPanel.btn_sqjr.removeEventListener("click",onClick);
      mainPanel.btn_cxsq.removeEventListener("click",onClick);
      mainPanel.btn_lmjs.removeEventListener("mouseOver",onMouseMove);
      if(tipEvent)
      {
         tipEvent.dispose();
         tipEvent = null;
      }
      super.dispose();
   }
}
