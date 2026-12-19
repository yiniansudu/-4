package modules.union.view
{
   import com.game.utils.StringUtils;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.proxys.RequestProxy;
   import modules.union.model.UnionDataVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class MyUnionView extends UnionBasicView
   {
      
      private var tabbar:McTabBar;
      
      private var myUnion:MovieClip;
      
      private var unionTransfer:UnionTransfer;
      
      private var renameView:RenameView;
      
      private var btnContribute:McButton = new McButton();
      
      private var btnGet:McButton = new McButton();
      
      private var btnShop:McButton = new McButton();
      
      private var btnBoss:McButton = new McButton();
      
      private var btnCamp:McButton = new McButton();
      
      private var btnPark:McButton = new McButton();
      
      private var btnTeam:McButton = new McButton();
      
      protected var nameTxt:TextField;
      
      protected var campTxt:TextField;
      
      protected var hostTxt:TextField;
      
      protected var rankTxt:TextField;
      
      protected var levelTxt:TextField;
      
      protected var expTxt:TextField;
      
      protected var consumeTxt:TextField;
      
      protected var numberTxt:TextField;
      
      protected var noticeTxt:TextField;
      
      protected var testText:TextField;
      
      protected var warnText:TextField;
      
      protected var scrollBar:ScrollBar;
      
      protected var tipEvent:TipEvent;
      
      public function MyUnionView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc1_:UnionDataVo = null;
         super.initialization();
         if(UnionModelManager.getIns().unionData)
         {
            _loc1_ = UnionModelManager.getIns().unionData;
         }
         else
         {
            _loc1_ = new UnionDataVo();
         }
         mainPanel = getMovieClip("my_union");
         this.addChild(mainPanel);
         myUnion = mainPanel.my_union_child;
         tabbar = getMcTabBar(["btn_lmgk","btn_lmcy","btn_lmrz"],mainPanel);
         tabbar.tabbarIndex = 0;
         myUnion.btn_gm.y = myUnion.btn_tc.y;
         myUnion.btn_gm.visible = false;
         myUnion.btn_tc.addEventListener("click",onClick);
         myUnion.btn_gm.addEventListener("click",onClick);
         myUnion.btn_zr.addEventListener("click",onClick);
         myUnion.btn_js.addEventListener("click",onClick);
         myUnion.btn_jd.addEventListener("click",onClick);
         myUnion.btn_xggg.addEventListener("click",onClick);
         myUnion.btn_stj.addEventListener("click",onClick);
         myUnion.btn_jubao.addEventListener("click",onClick);
         myUnion.btn_lmjs.addEventListener("click",onClick);
         mainPanel.btn_jrlmjhs.addEventListener("click",onClick);
         myUnion.btn_jubao.x = myUnion.btn_xggg.x;
         btnContribute = createMcButton("btn_lmgx",myUnion);
         btnGet = createMcButton("btn_fllq",myUnion);
         btnShop = createMcButton("btn_lmsd",myUnion);
         btnBoss = createMcButton("btn_lmbs",myUnion);
         btnCamp = createMcButton("btn_xzzy",myUnion);
         btnPark = createMcButton("btn_lmyy",myUnion);
         btnTeam = createMcButton("btn_zdtz",myUnion);
         btnTeam.buttonmc.visible = false;
         nameTxt = createTextField(166.25,142.4,154.95,27.45,"left",20,0,false);
         hostTxt = createTextField(166.25,179.4,154.95,27.45,"left",20,0,false);
         rankTxt = createTextField(166.25,250.4,154.95,27.45,"left",20,0,false);
         levelTxt = createTextField(166.25,286.4,154.95,27.45,"left",20,0,false);
         expTxt = createTextField(166.25,322.4,154.95,27.45,"left",20,0,false);
         consumeTxt = createTextField(166.25,357.4,154.95,27.45,"left",20,0,false);
         numberTxt = createTextField(166.25,393.35,154.95,27.45,"left",20,0,false);
         campTxt = createTextField(166.25,214.4,154.95,27.45,"left",20,0,false);
         nameTxt.name = "nameTxt";
         nameTxt.mouseEnabled = true;
         warnText = createTextField(50,550,400,27,"left",18,16772749);
         noticeTxt = createTextField(384,135,460,99,"none",16,0,false);
         noticeTxt.selectable = true;
         noticeTxt.mouseEnabled = true;
         noticeTxt.wordWrap = true;
         scrollBar = CreateComponent.createScroll(null,noticeTxt.x,noticeTxt.y,noticeTxt.width,noticeTxt.height,noticeTxt);
         myUnion.addChild(scrollBar);
         scrollBar.x = 832;
         if(UnionModelManager.getIns().unionPost != 0)
         {
            noticeTxt.type = "input";
            noticeTxt.maxChars = 300;
         }
         noticeTxt.text = nameTxt.text = hostTxt.text = rankTxt.text = levelTxt.text = expTxt.text = consumeTxt.text = numberTxt.text = "联盟人数";
         warnText.text = "联盟每天会消耗一定资金，若资金连续两天为0，联盟将被冻结。";
         unionTransfer = new UnionTransfer();
         unionTransfer.newAddEventListener("BTN_ZHUANRANG",onZhuanrangGaiming);
         mainPanel.addChild(unionTransfer);
         renameView = new RenameView();
         renameView.newAddEventListener("BTN_GAIMING",onZhuanrangGaiming);
         mainPanel.addChild(renameView);
      }
      
      override protected function render() : void
      {
         var unionData:Object;
         var proxy:RequestProxy;
         super.render();
         unionData = UnionModelManager.getIns().unionData;
         tipEvent = new TipEvent(myUnion);
         tipEvent.addDisplayEvent(nameTxt.name,0,"联盟ID：" + unionData.leagueId + "\n单击可复制");
         tipEvent.addClickEvent(nameTxt.name,function():void
         {
            Unify.copyString(String(unionData.leagueId));
         });
         proxy = new RequestProxy();
         proxy.sendMessage("scene.leagueHandler.getLeagueList",backMyUnionRank,{"type":1});
      }
      
      private function backMyUnionRank(param1:Object) : void
      {
         UnionModelManager.getIns().myUnionRank = param1.num;
         rankTxt.text = UnionModelManager.getIns().myUnionRank;
      }
      
      public function updateName() : void
      {
         nameTxt.text = UnionModelManager.getIns().unionData.name;
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         setNotice(param1.announcement);
         nameTxt.text = param1.name;
         numberTxt.text = param1.userNum;
         hostTxt.text = param1.leaderName;
         if(param1.leaderName.length > 7)
         {
            hostTxt.parent.removeChild(hostTxt);
            hostTxt = null;
            _loc2_ = 163;
            _loc3_ = 40;
            hostTxt = createTextField(_loc2_,141 + _loc3_ * 1,155,27,"left",15,0,false);
            hostTxt.text = param1.leaderName;
         }
         rankTxt.text = UnionModelManager.getIns().myUnionRank;
         update();
         if(UnionModelManager.getIns().unionPost == 2)
         {
            myUnion.btn_tc.visible = false;
            myUnion.btn_gm.visible = true;
         }
         else
         {
            myUnion.btn_zr.visible = false;
            myUnion.btn_js.visible = false;
            myUnion.btn_jd.visible = false;
         }
         if(UnionModelManager.getIns().unionPower == false)
         {
            myUnion.btn_xggg.visible = false;
            myUnion.btn_stj.visible = false;
            myUnion.btn_lmjs.visible = false;
         }
         myUnion.btn_jubao.visible = !myUnion.btn_xggg.visible;
         this.updateRecommend();
      }
      
      public function updateRecommend() : void
      {
         var _loc2_:String = null;
         var _loc3_:String = "recommendIcon";
         var _loc1_:MovieClip = myUnion[_loc3_];
         _loc1_.visible = UnionModelManager.getIns().unionData.recommendNum > GameData.time;
         if(_loc1_.visible)
         {
            if(tipEvent)
            {
               tipEvent.removeEvent(_loc3_);
               _loc2_ = "截止时间：" + DateModelManager.getIns().getRemainDayAndTime(UnionModelManager.getIns().unionData.recommendNum);
               tipEvent.addDisplayEvent(_loc3_,0,_loc2_);
            }
         }
      }
      
      public function updateCamp() : void
      {
         campTxt.text = UnionModelManager.getIns().unionData.campName;
      }
      
      public function update() : void
      {
         var _loc4_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         updateCamp();
         levelTxt.text = "" + UnionModelManager.getIns().unionData.level;
         expTxt.text = "" + UnionModelManager.getIns().unionData.exp + "/" + UnionModelManager.getIns().currentUnionVo.exp;
         numberTxt.text = UnionModelManager.getIns().unionData.userNum + "/" + UnionModelManager.getIns().unionData.numMax;
         consumeTxt.text = "" + UnionModelManager.getIns().currentUnionVo.consumeUnionDevote;
         if(UnionModelManager.getIns().unionData.level < 2)
         {
            testText && (testText.text = "");
            btnTeam.buttonmc.visible = false;
         }
         myUnion.jd_icon.txt_time.text = "";
         myUnion.jd_icon.gotoAndStop(1);
         if(UnionModelManager.getIns().unionData.leagueStatus == 1)
         {
            noticeTxt.visible = true;
            mainPanel.btn_lmcy.visible = true;
            mainPanel.btn_lmrz.visible = true;
            mainPanel.btn_jrlmjhs.visible = true;
            myUnion.btn_stj.visible = true;
            myUnion.btn_lmjs.visible = true;
            myUnion.jd_icon.visible = false;
            myUnion.btn_jd.visible = false;
            myUnion.btn_js.visible = false;
         }
         else
         {
            noticeTxt.visible = false;
            mainPanel.btn_lmcy.visible = false;
            mainPanel.btn_lmrz.visible = false;
            mainPanel.btn_jrlmjhs.visible = false;
            myUnion.btn_stj.visible = false;
            myUnion.btn_lmjs.visible = false;
            myUnion.jd_icon.visible = true;
            myUnion.btn_jd.visible = true;
            myUnion.btn_js.visible = true;
            myUnion.btn_jd.x = myUnion.btn_zr.x;
            myUnion.btn_jd.y = myUnion.btn_zr.y;
            myUnion.setChildIndex(myUnion.jd_icon,myUnion.numChildren - 1);
            _loc4_ = UnionModelManager.getIns().unionData.dissolve;
            Unify.log("联盟冻结天数" + _loc4_);
            if(_loc4_ >= 365)
            {
               _loc1_ = 1663171199000;
               _loc2_ = _loc1_ - GameData.time;
               _loc3_ = _loc2_ / 86400000;
               myUnion.jd_icon.gotoAndStop(2);
               myUnion.jd_icon.txt_time.text = String(_loc3_);
            }
         }
         if(UnionModelManager.getIns().unionPower == false)
         {
            myUnion.btn_xggg.visible = false;
            myUnion.btn_stj.visible = false;
            myUnion.btn_lmjs.visible = false;
         }
         myUnion.btn_xzzy.visible = UnionModelManager.getIns().isOwner;
         myUnion.btn_zr.visible = false;
      }
      
      protected function onZhuanrangGaiming(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = CreateComponent.createTextField(param1,param2,param3,param4,param5,param6,param7,param8);
         myUnion.addChild(_loc11_);
         return _loc11_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var self:MyUnionView;
         var warnBar:WarnBar;
         var u:UnionDataVo;
         var message:String;
         var report:Object;
         var proxy:RequestProxy;
         var e:MouseEvent = param1;
         super.onClick(e);
         self = this;
         if(e.currentTarget == myUnion.btn_tc)
         {
            this.newDispatchEvent("BTN_TUICHU");
         }
         else if(e.currentTarget == myUnion.btn_gm)
         {
            addRenameView();
         }
         else
         {
            if(e.currentTarget == myUnion.btn_zr)
            {
               CreateComponent.createAutoWarnBar("功能暂未开放");
               return;
            }
            if(e.currentTarget == myUnion.btn_js)
            {
               warnBar = CreateComponent.createWarnBar("你确定要解散你的联盟吗？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var delay:Function;
                  return delay = function():void
                  {
                     self.newDispatchEvent("BTN_JIESAN");
                  };
               })());
            }
            else if(e.currentTarget == myUnion.btn_xggg)
            {
               this.newDispatchEvent("BTN_XIUGAIGONGGAO",noticeTxt.text);
            }
            else if(mainPanel && e.currentTarget == mainPanel.btn_jrlmjhs)
            {
               this.newDispatchEvent("BTN_TOGETHER");
            }
            else if(e.currentTarget == myUnion.btn_jd)
            {
               if(Unify.checkGem(CommonConfig.unionThaw))
               {
                  warnBar = CreateComponent.createWarnBar("你确定要花费" + CommonConfig.unionThaw + "点券解冻联盟吗？");
                  warnBar.newAddEventListener("sure",(function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        self.newDispatchEvent("BTN_JIEDONG");
                     };
                  })());
               }
            }
            else if(e.currentTarget == myUnion.btn_stj)
            {
               self.newDispatchEvent("BTN_STJ");
            }
            else if(e.currentTarget == myUnion.btn_lmjs)
            {
               self.newDispatchEvent("BTN_LMJS");
            }
            else if(e.currentTarget == myUnion.btn_jubao)
            {
               u = UnionModelManager.getIns().unionData;
               message = u.leagueId + "\n" + "联盟公告" + "\n" + u.name + "\n" + u.announcement;
               report = {"message":message};
               proxy = new RequestProxy();
               proxy.openModule("reportMessage",{
                  "type":2,
                  "data":report
               });
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(_loc2_.buttonmc == myUnion.btn_lmgx)
         {
            this.newDispatchEvent("BTN_CONTRIBUTE");
         }
         else if(_loc2_.buttonmc == myUnion.btn_fllq)
         {
            this.newDispatchEvent("BTN_GET");
         }
         else if(_loc2_.buttonmc == myUnion.btn_lmsd)
         {
            this.newDispatchEvent("BTN_SHOP");
         }
         else if(_loc2_.buttonmc == myUnion.btn_lmbs)
         {
            this.newDispatchEvent("BTN_BOSS");
         }
         else if(_loc2_.buttonmc == myUnion.btn_xzzy)
         {
            this.newDispatchEvent("BTN_CAMP");
         }
         else if(_loc2_.buttonmc == myUnion.btn_lmyy)
         {
            this.newDispatchEvent("BTN_PARK");
         }
         else if(_loc2_.buttonmc == myUnion.btn_zdtz)
         {
            this.newDispatchEvent("BTN_TEAM");
         }
      }
      
      public function removeView() : void
      {
         myUnion.visible = false;
      }
      
      public function addView() : void
      {
         myUnion.visible = true;
      }
      
      public function addRenameView() : void
      {
         renameView.setData();
      }
      
      public function setNotice(param1:String) : void
      {
         param1 = StringUtils.filterChatContent(param1);
         noticeTxt.text = param1;
      }
      
      override public function dispose() : void
      {
         if(myUnion)
         {
            myUnion.btn_tc.removeEventListener("click",onClick);
            myUnion.btn_zr.removeEventListener("click",onClick);
            myUnion.btn_js.removeEventListener("click",onClick);
            mainPanel.btn_jrlmjhs.removeEventListener("click",onClick);
            tabbar.newRemoveEventListener("change",onTabbarChange);
            tabbar.dispose();
            tabbar = null;
            if(tipEvent)
            {
               tipEvent.dispose();
               tipEvent = null;
            }
            super.dispose();
         }
      }
   }
}

import com.game.utils.StringUtils;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.utils.CreateComponent;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McTabBar;

class UnionTransfer extends BasicView
{
   
   private var tabbar:McTabBar;
   
   private var uid:Number = 0;
   
   public function UnionTransfer()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      super.initialization();
      this.moduleName = "union";
      mainPanel = getMovieClip("union_transfer");
      mainPanel.btn_qd.addEventListener("click",onClick);
      mainPanel.btn_qx.addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == mainPanel.btn_qd)
      {
         this.newDispatchEvent("BTN_ZHUANRANG",{"uid":uid});
      }
      else
      {
         this.removeChild(mainPanel);
      }
   }
   
   public function setData() : void
   {
      var _loc7_:int = 0;
      var _loc2_:McButton = null;
      var _loc6_:TextField = null;
      var _loc3_:int = 0;
      this.addChild(mainPanel);
      if(tabbar)
      {
         tabbar.newRemoveEventListener("change",onTabbarChange);
         tabbar.removeFromParent(true);
         tabbar = null;
      }
      tabbar = new McTabBar();
      var _loc1_:Array = UnionModelManager.getIns().unionData.viceLeaderIds;
      var _loc4_:Array = UnionModelManager.getIns().unionData.viceLeaderNames;
      var _loc5_:int = int(_loc1_.length);
      _loc7_ = 0;
      while(_loc7_ < _loc5_)
      {
         _loc2_ = new McButton();
         _loc6_ = CreateComponent.createTextField(2,135,122,20,"center",14,16763904);
         _loc6_.text = _loc4_[_loc7_];
         _loc2_.buttonmc = getMovieClip("btn_head");
         _loc3_ = (514 - _loc5_ * _loc2_.buttonmc.width) / 2;
         _loc2_.buttonmc.y = 217;
         _loc2_.buttonmc.x = 205 + _loc3_ + _loc7_ * _loc2_.buttonmc.width;
         _loc2_.buttonmc.addChild(_loc6_);
         _loc2_.buttonmc.mc.gotoAndStop(_loc7_ + 1);
         _loc2_.data.uid = _loc1_[_loc7_];
         mainPanel.addChild(_loc2_.buttonmc);
         tabbar.addMcItem(_loc2_);
         _loc7_++;
      }
      tabbar.newAddEventListener("change",onTabbarChange);
      tabbar.tabbarIndex = 0;
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:McButton = tabbar.getMcButtonByIndex(tabbar.tabbarIndex);
      uid = _loc2_.data.uid;
   }
   
   override public function dispose() : void
   {
      mainPanel.btn_qd.removeEventListener("click",onClick);
      mainPanel.btn_qx.removeEventListener("click",onClick);
      super.dispose();
   }
}

class RenameView extends BasicView
{
   
   private var smTxt:TextField;
   
   private var inputTxt:TextField;
   
   private var oldName:String;
   
   public function RenameView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      super.initialization();
      this.moduleName = "union";
      mainPanel = getMovieClip("union_rename");
      mainPanel.btn_qd.addEventListener("click",onClick);
      mainPanel.btn_qx.addEventListener("click",onClick);
      smTxt = CreateComponent.createTextField(273,311,388,28,"center",20);
      var _loc1_:String = ItemVoManager.getIns().getPropName(173300002);
      smTxt.text = "修改联盟名称需要消耗【" + _loc1_ + "】";
      mainPanel.addChild(smTxt);
      inputTxt = CreateComponent.createInputTextField(331,262,272,27,"center",20,16777113);
      inputTxt.maxChars = 6;
      mainPanel.addChild(inputTxt);
   }
   
   public function setData() : void
   {
      this.addChild(mainPanel);
      oldName = UnionModelManager.getIns().unionData.name;
      inputTxt.text = oldName;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == mainPanel.btn_qd)
      {
         if(inputTxt.text == "")
         {
            CreateComponent.createAutoWarnBar("联盟名字不能为空");
            return;
         }
         if(inputTxt.text == oldName)
         {
            CreateComponent.createAutoWarnBar("不能和原来的联盟名字相同");
            return;
         }
         if(checkNameSame(inputTxt.text))
         {
            CreateComponent.createAutoWarnBar("不能创建同名联盟",3,66);
            return;
         }
         if(StringUtils.containsFilter(inputTxt.text))
         {
            CreateComponent.createAutoWarnBar("名字不可以带敏感字符");
            return;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(173300002))
         {
            this.newDispatchEvent("BTN_GAIMING",{"name":inputTxt.text});
         }
         else
         {
            CreateComponent.createAutoWarnBar("道具不足");
         }
      }
      else
      {
         this.removeChild(mainPanel);
      }
   }
   
   private function checkNameSame(param1:String) : Boolean
   {
      var _loc3_:Object = null;
      var _loc4_:int = 0;
      var _loc2_:Array = UnionModelManager.getIns().unionList;
      _loc4_ = 0;
      while(_loc4_ < _loc2_.length)
      {
         _loc3_ = _loc2_[_loc4_];
         if(_loc3_ && _loc3_.name == param1)
         {
            return true;
         }
         _loc4_++;
      }
      return false;
   }
}
