package modules.union.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class UnionMemberView extends UnionBasicView
   {
      
      public static var uids:Array = [];
      
      private var tabbar:McTabBar;
      
      private var title:MovieClip;
      
      private var memberMain:Sprite;
      
      private var applyMain:Sprite;
      
      private var memberItems:Vector.<MemberItem> = new Vector.<MemberItem>();
      
      private var applyItems:Vector.<ApplyItem> = new Vector.<ApplyItem>();
      
      private var currentItem:MemberItem;
      
      private var datas:Array;
      
      private var unionSeekView:UnionSeekView;
      
      private var copyDatas:Array;
      
      private var refuseType:int = 0;
      
      private var txtTc:TextField;
      
      private var levelRankBtn:McMoreButton;
      
      private var powerRankBtn:McMoreButton;
      
      private var contributeWeekBtn:McMoreButton;
      
      private var contributeTotalBtn:McMoreButton;
      
      private var leaveBtn:McMoreButton;
      
      private var tipEvent:TipEvent;
      
      public function UnionMemberView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc3_:MemberItem = null;
         var _loc2_:ApplyItem = null;
         super.initialization();
         mainPanel = getMovieClip("union_member");
         this.addChild(mainPanel);
         title = mainPanel.title;
         addMcButton();
         memberMain = new Sprite();
         applyMain = new Sprite();
         var _loc1_:int = 10;
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc3_ = new MemberItem();
            _loc3_.x = 59;
            _loc3_.y = 150 + _loc3_.height * _loc4_;
            _loc3_.visible = false;
            _loc3_.newAddEventListener("change",onChange);
            memberMain.addChild(_loc3_);
            memberItems.push(_loc3_);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc2_ = new ApplyItem();
            _loc2_.x = 59;
            _loc2_.y = 150 + _loc2_.height * _loc4_;
            _loc2_.visible = false;
            _loc2_.newAddEventListener("change",onChange);
            applyMain.addChild(_loc2_);
            applyItems.push(_loc2_);
            _loc4_++;
         }
         updateTabbar();
         mainPanel.btn_qbjj.addEventListener("click",onClick);
         mainPanel.btn_sqsz.addEventListener("click",onClick);
         txtTc = CreateComponent.createTextField(740,548,100,25,"left",16);
         mainPanel.addChild(txtTc);
      }
      
      private function addMcButton() : void
      {
         levelRankBtn = createMcMoreButton(null,null,"select_click");
         powerRankBtn = createMcMoreButton(null,null,"select_click");
         contributeWeekBtn = createMcMoreButton(null,null,"select_click");
         contributeTotalBtn = createMcMoreButton(null,null,"select_click");
         leaveBtn = createMcMoreButton(null,null,"select_click");
         title.addChild(levelRankBtn.buttonmc);
         title.addChild(powerRankBtn.buttonmc);
         title.addChild(contributeWeekBtn.buttonmc);
         title.addChild(contributeTotalBtn.buttonmc);
         title.addChild(leaveBtn.buttonmc);
         var _loc1_:int = 16;
         levelRankBtn.buttonmc.y = powerRankBtn.buttonmc.y = _loc1_;
         contributeTotalBtn.buttonmc.y = contributeWeekBtn.buttonmc.y = _loc1_;
         leaveBtn.buttonmc.y = _loc1_;
         leaveBtn.buttonmc.name = "leaveBtn";
         tipEvent = new TipEvent(title);
         tipEvent.addDisplayEvent("leaveBtn",387);
      }
      
      private function changeBtnSeat() : void
      {
         levelRankBtn.visible = false;
         powerRankBtn.visible = false;
         contributeTotalBtn.visible = false;
         contributeWeekBtn.visible = false;
         leaveBtn.visible = false;
         if(tabbar.tabbarIndex == 0)
         {
            contributeWeekBtn.buttonmc.x = 255;
            contributeTotalBtn.buttonmc.x = 345;
            powerRankBtn.buttonmc.x = 476;
            leaveBtn.buttonmc.x = 629;
            powerRankBtn.visible = true;
            contributeTotalBtn.visible = true;
            contributeWeekBtn.visible = true;
            leaveBtn.visible = true;
         }
         else
         {
            levelRankBtn.buttonmc.x = 390;
            powerRankBtn.buttonmc.x = 531;
            levelRankBtn.visible = true;
            powerRankBtn.visible = true;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _loc2_.currentPage = 1 - _loc2_.currentPage;
         if(_loc2_ == levelRankBtn)
         {
            datas.sort(UnionModelManager.getIns().onSortByLevel);
         }
         else if(_loc2_ == powerRankBtn)
         {
            datas.sort(UnionModelManager.getIns().onSortByAtkPoint);
         }
         else if(_loc2_ == contributeWeekBtn)
         {
            datas.sort(UnionModelManager.getIns().onSortByWeekPoint);
         }
         else if(_loc2_ == contributeTotalBtn)
         {
            datas.sort(UnionModelManager.getIns().onSortByTotalPoint);
         }
         else if(_loc2_ == leaveBtn)
         {
            datas.sort(UnionModelManager.getIns().onSortByLeave);
         }
         if(_loc2_.currentPage == 0)
         {
            datas.reverse();
         }
         devLocal_removeMcPageBar();
         showList();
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
         refuseType = 1;
      }
      
      private function seekBackShowTotalFun() : void
      {
         datas = copyDatas.concat();
         showList();
         refuseType = 0;
      }
      
      public function updateTabbar() : void
      {
         if(tabbar == null)
         {
            tabbar = getMcTabBar(["btn_cylb","btn_shsq"],mainPanel);
            unionSeekView = new UnionSeekView(mainPanel["ss_mc"],2);
            unionSeekView.backFunction = seekBackFunction;
            unionSeekView.backShowTotalFun = seekBackShowTotalFun;
         }
         if(tabbar)
         {
            tabbar.tabbarIndex = 0;
            if(UnionModelManager.getIns().unionPost == 0)
            {
               mainPanel["btn_shsq"].visible = false;
            }
            else
            {
               mainPanel["btn_shsq"].visible = true;
            }
         }
      }
      
      override protected function render() : void
      {
         updateTc();
      }
      
      private function devLocal_removeMcPageBar() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         if(mcPageBar)
         {
            mcPageBar.removeFromParent(true);
            mcPageBar = null;
            _loc2_ = 0;
            while(_loc2_ < buttons.length)
            {
               _loc1_ = buttons[_loc2_];
               _loc1_.removeEvent();
               _loc1_.newRemoveEventListener("event-down",onNextPage2);
               if(_loc1_.buttonmc)
               {
                  _loc1_.buttonmc.parent.removeChild(_loc1_.buttonmc);
               }
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            buttons.length = 0;
         }
      }
      
      public function setPost(param1:Number, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         if(tabbar.tabbarIndex == 0)
         {
            _loc4_ = 0;
            while(_loc4_ < datas.length)
            {
               _loc3_ = datas[_loc4_];
               if(_loc3_.uid == param1)
               {
                  _loc3_.leaguePost = param2;
                  if(currentItem)
                  {
                     currentItem.setData(_loc3_);
                  }
               }
               _loc4_++;
            }
         }
      }
      
      override public function setData(param1:Object) : void
      {
         if(param1.memberInfoList)
         {
            UnionModelManager.getIns().memberRank(param1.memberInfoList);
            this.datas = param1.memberInfoList;
            copyDatas = datas.concat();
            UnionModelManager.getIns().unionMemberData = this.datas;
         }
         else if(param1.applyList)
         {
            this.datas = param1.applyList;
            copyDatas = datas.concat();
         }
         unionSeekView.setSeekDatas(copyDatas);
         showList();
      }
      
      private function showList() : void
      {
         total = Math.ceil(datas.length / listNum);
         if(mcPageBar)
         {
            devLocal_removeMcPageBar();
            mcPageBar = null;
         }
         if(total > 1)
         {
            mcPageBar = createPageBar(470,507);
         }
         updateNextPage();
      }
      
      public function removeOneData() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < datas.length)
         {
            if(currentItem.data.uid == datas[_loc2_].uid)
            {
               datas.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         total = Math.ceil(datas.length / listNum);
         devLocal_removeMcPageBar();
         var _loc1_:int = current;
         if(total > 1)
         {
            mcPageBar = createPageBar(490,505);
            if(_loc1_ > total)
            {
               _loc1_ = total;
            }
            mcPageBar.currentPage = _loc1_;
         }
         current = _loc1_;
         updateNextPage();
         if(tabbar.tabbarIndex == 1 && unionSeekView.showType == 3)
         {
            unionSeekView.refreshData();
         }
         updateTc();
      }
      
      public function updateTc() : void
      {
      }
      
      public function get tcNum() : int
      {
         var _loc1_:int = UnionModelManager.getIns().currentUnionVo.kickNumMax;
         var _loc2_:int = UnionModelManager.getIns().unionData.kickNum;
         return _loc1_ - _loc2_;
      }
      
      override protected function updateNextPage() : void
      {
         var _loc6_:int = 0;
         var _loc2_:MemberItem = null;
         var _loc3_:Object = null;
         var _loc1_:ApplyItem = null;
         this.addCover(0.5);
         var _loc5_:int = 0;
         if(mcPageBar)
         {
            super.updateNextPage();
            _loc5_ = mcPageBar.currentPage - 1;
         }
         uids.length = 0;
         var _loc4_:Array = UnionModelManager.getIns().getCurrentPageArray(datas,listNum,_loc5_);
         if(tabbar.tabbarIndex == 0)
         {
            _loc6_ = 0;
            while(_loc6_ < listNum)
            {
               _loc2_ = memberItems[_loc6_];
               _loc2_.visible = false;
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc6_];
               uids.push(_loc3_.uid);
               _loc3_.index = _loc6_ + 1 + _loc5_ * listNum;
               _loc2_ = memberItems[_loc6_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_);
               _loc6_++;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < listNum)
            {
               _loc1_ = applyItems[_loc6_];
               _loc1_.visible = false;
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc1_ = applyItems[_loc6_];
               _loc1_.visible = true;
               _loc1_.setData(_loc4_[_loc6_]);
               _loc6_++;
            }
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(param1.target == mainPanel.btn_qbjj)
         {
            _loc2_ = [];
            if(refuseType == 1)
            {
               _loc3_ = 0;
               while(_loc3_ < datas.length)
               {
                  _loc2_.push(datas[_loc3_].uid);
                  _loc3_++;
               }
            }
            this.newDispatchEvent("change",{
               "type":"qbjj",
               "refuseType":refuseType,
               "uids":_loc2_
            });
         }
         else
         {
            this.newDispatchEvent("change",{"type":"sqsz"});
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         currentItem = param1.currentTarget as MemberItem;
         this.newDispatchEvent("change",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(this.contains(memberMain))
         {
            this.removeChild(memberMain);
         }
         if(this.contains(applyMain))
         {
            this.removeChild(applyMain);
         }
         this.newDispatchEvent("change",{
            "type":"getList",
            "num":tabbar.tabbarIndex
         });
         if(tabbar.tabbarIndex == 0)
         {
            this.addChild(memberMain);
            title.gotoAndStop(1);
            mainPanel.btn_qbjj.visible = false;
         }
         else
         {
            this.addChild(applyMain);
            title.gotoAndStop(2);
            if(UnionModelManager.getIns().unionPost == 0)
            {
               mainPanel.btn_qbjj.visible = false;
            }
            else
            {
               mainPanel.btn_qbjj.visible = true;
            }
         }
         mainPanel.btn_sqsz.visible = mainPanel.btn_qbjj.visible;
         devLocal_removeMcPageBar();
         changeBtnSeat();
      }
      
      public function get hasApplyList() : Boolean
      {
         if(copyDatas.length > 0)
         {
            return true;
         }
         return false;
      }
      
      override public function dispose() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MemberItem = null;
         var _loc1_:ApplyItem = null;
         _loc3_ = 0;
         while(_loc3_ < memberItems.length)
         {
            _loc2_ = memberItems[_loc3_];
            _loc2_.newRemoveEventListener("change",onChange);
            _loc2_.removeFromParent(true);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < applyItems.length)
         {
            _loc1_ = applyItems[_loc3_];
            _loc1_.newRemoveEventListener("change",onChange);
            _loc1_.removeFromParent(true);
            _loc3_++;
         }
         if(tabbar)
         {
            tabbar.dispose();
            tabbar = null;
         }
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.filters.GlowFilter;
import flash.geom.Rectangle;
import flash.text.TextField;
import models.GameData;
import models.managers.DateModelManager;
import models.proxys.RequestProxy;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.union.view.UnionMemberView;
import modules.utils.MenuManager;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;

class MemberItem extends BasicView
{
   
   protected var rankTxt:TextField;
   
   protected var nameTxt:TextField;
   
   protected var rolyTypeTxt:TextField;
   
   protected var weekConTxt:TextField;
   
   protected var totalConTxt:TextField;
   
   protected var levelTxt:TextField;
   
   protected var fightTxt:TextField;
   
   protected var positionTxt:TextField;
   
   protected var leaveTxt:TextField;
   
   private var leaguePost:int = 0;
   
   public var data:Object;
   
   private var tipEvent:TipEvent;
   
   public function MemberItem()
   {
      this.moduleName = "union";
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = getMovieClip("my_union_item");
      this.addChild(mainPanel);
      mainPanel.btn_rm.addEventListener("click",onClick);
      mainPanel.btn_cz.addEventListener("click",onClick);
      mainPanel.btn_tc.addEventListener("click",onClick);
      mainPanel.btn_cz.x = mainPanel.btn_rm.x;
      tipEvent = new TipEvent(this);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == mainPanel.btn_rm)
      {
         MenuManager.getIns().commonMenu(mainPanel.btn_rm,getClass("menu_icon"));
         MenuManager.getIns().backFunction = menuBackFunction;
      }
      else if(param1.currentTarget == mainPanel.btn_cz)
      {
         this.newDispatchEvent("change",{
            "type":"cz",
            "uid":data.uid
         });
      }
      else if(param1.currentTarget == mainPanel.btn_tc)
      {
         this.newDispatchEvent("change",{
            "type":"tc",
            "uid":data.uid
         });
      }
   }
   
   private function menuBackFunction(param1:String) : void
   {
      var _loc2_:int = int(param1);
      _loc2_ = _loc2_ == 1 ? 1 : (_loc2_ == 2 ? 3 : 4);
      this.newDispatchEvent("change",{
         "type":"rm",
         "uid":data.uid,
         "post":_loc2_
      });
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      leaguePost = param1.leaguePost;
      var _loc2_:int = 7;
      var _loc5_:int = 16;
      var _loc3_:uint = 0;
      if(rankTxt)
      {
         this.removeChild(rankTxt);
         rankTxt = null;
         this.removeChild(nameTxt);
         nameTxt = null;
         this.removeChild(rolyTypeTxt);
         rolyTypeTxt = null;
         this.removeChild(weekConTxt);
         weekConTxt = null;
         this.removeChild(totalConTxt);
         totalConTxt = null;
         this.removeChild(levelTxt);
         levelTxt = null;
         this.removeChild(fightTxt);
         fightTxt = null;
         this.removeChild(positionTxt);
         positionTxt = null;
         this.removeChild(leaveTxt);
         leaveTxt = null;
      }
      rankTxt = createTextField(0,_loc2_,46,30,"center",_loc5_,_loc3_,false);
      nameTxt = createTextField(45,_loc2_,130,30,"center",_loc5_,_loc3_,false);
      rolyTypeTxt = createTextField(173,_loc2_,62,30,"center",_loc5_,_loc3_,false);
      weekConTxt = createTextField(238,_loc2_,85,30,"center",_loc5_,_loc3_,false);
      totalConTxt = createTextField(322,_loc2_,97,30,"center",_loc5_,_loc3_,false);
      levelTxt = createTextField(416,_loc2_,45,30,"center",_loc5_,_loc3_,false);
      fightTxt = createTextField(466,_loc2_,80,30,"center",_loc5_,_loc3_,false);
      positionTxt = createTextField(541,_loc2_,69,30,"center",_loc5_,_loc3_,false);
      leaveTxt = createTextField(610,_loc2_,90,30,"center",_loc5_,_loc3_,false);
      leaveTxt.text = rankTxt.text = nameTxt.text = rolyTypeTxt.text = weekConTxt.text = totalConTxt.text = levelTxt.text = fightTxt.text = positionTxt.text = "----";
      var _loc4_:String = "成员";
      if(param1.leaguePost == 0)
      {
         _loc4_ = "成员";
      }
      else if(param1.leaguePost == 1)
      {
         _loc4_ = "副盟主";
      }
      else if(param1.leaguePost == 2)
      {
         _loc4_ = "盟主";
      }
      else if(param1.leaguePost == 3)
      {
         _loc4_ = "护法";
      }
      else if(param1.leaguePost == 4)
      {
         _loc4_ = "精英";
      }
      rankTxt.htmlText = changeColor(param1.index);
      nameTxt.htmlText = changeColor(Unify.getSimpleString(param1.name,6));
      if(param1.roleType > 0)
      {
         rolyTypeTxt.htmlText = changeColor(Unify.getRoleNameByRoleType(int(param1.roleType)));
      }
      weekConTxt.htmlText = changeColor(param1.weekContribution);
      totalConTxt.htmlText = changeColor(param1.historyContribution);
      positionTxt.htmlText = changeColor(_loc4_);
      if(param1.level > 0)
      {
         levelTxt.htmlText = changeColor(param1.level);
      }
      if(param1.atkPoint > 0)
      {
         fightTxt.htmlText = changeColor(Unify.numFloorStr(param1.atkPoint));
      }
      if(param1.lastLoginTime > 0)
      {
         leaveTxt.htmlText = changeColor(DateModelManager.getIns().getLastLoginTime(param1.lastLoginTime));
      }
      mainPanel.btn_tc.visible = mainPanel.btn_cz.visible = mainPanel.btn_rm.visible = false;
      if(UnionModelManager.getIns().unionPost == 1)
      {
         mainPanel.btn_tc.visible = true;
         if(UnionModelManager.getIns().unionData.leaderId == param1.uid)
         {
            mainPanel.btn_tc.visible = false;
         }
         else if(GameData.uid == param1.uid)
         {
            mainPanel.btn_tc.visible = false;
         }
      }
      if(UnionModelManager.getIns().unionPost == 2)
      {
         mainPanel.btn_tc.visible = mainPanel.btn_cz.visible = mainPanel.btn_rm.visible = true;
         if(param1.leaguePost == 0)
         {
            mainPanel.btn_cz.visible = false;
         }
         else if(param1.leaguePost == 1)
         {
            mainPanel.btn_rm.visible = false;
         }
         else if(param1.leaguePost == 2)
         {
            mainPanel.btn_tc.visible = mainPanel.btn_cz.visible = mainPanel.btn_rm.visible = false;
         }
         else
         {
            mainPanel.btn_rm.visible = false;
         }
      }
      if(leaguePost == 1 || leaguePost == 2 || leaguePost == 3)
      {
         isGlowFilter(rankTxt,true);
         isGlowFilter(nameTxt,true);
         isGlowFilter(rolyTypeTxt,true);
         isGlowFilter(weekConTxt,true);
         isGlowFilter(totalConTxt,true);
         isGlowFilter(levelTxt,true);
         isGlowFilter(fightTxt,true);
         isGlowFilter(positionTxt,true);
         isGlowFilter(leaveTxt,true);
      }
      else
      {
         isGlowFilter(rankTxt,false);
         isGlowFilter(nameTxt,false);
         isGlowFilter(rolyTypeTxt,false);
         isGlowFilter(weekConTxt,false);
         isGlowFilter(totalConTxt,false);
         isGlowFilter(levelTxt,false);
         isGlowFilter(fightTxt,false);
         isGlowFilter(positionTxt,false);
         isGlowFilter(leaveTxt,false);
      }
      addTip();
   }
   
   protected function addTip() : void
   {
      nameTxt.name = "nameTxt";
      nameTxt.mouseEnabled = true;
      tipEvent.removeAll();
      var _loc1_:Rectangle = new Rectangle(nameTxt.x,nameTxt.y,nameTxt.width,nameTxt.height);
      if(data.recordId)
      {
         tipEvent.addRectEvent("nameTxt",_loc1_,0,"UID：" + data.uid + "\n单击查看个人资料");
         tipEvent.addClickEvent("nameTxt",this.createMenu,1);
      }
      else
      {
         tipEvent.addRectEvent("nameTxt",_loc1_,0,"UID：" + data.uid + "\n暂无数据");
      }
   }
   
   protected function createMenu() : void
   {
      var uid:Number;
      var rid:String;
      MenuManager.getIns().lookPersonMenu(nameTxt,["个人资料","个人展览","贡献日志"]);
      uid = Number(this.data.uid);
      rid = this.data.recordId;
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            var _loc2_:String = null;
            if(param1 == 2)
            {
               Unify.sendNotification("OPEN_PERSON_LOG",{
                  "uid":uid,
                  "uids":UnionMemberView.uids
               });
               return;
            }
            var _loc3_:RequestProxy = new RequestProxy();
            if(param1 == 0)
            {
               _loc2_ = "person";
            }
            else if(param1 == 1)
            {
               _loc2_ = "personalShow";
            }
            Unify.sendNotification("CMD_CREATE_PERSON",{
               "uid":uid,
               "rid":rid,
               "index":1
            },_loc2_);
         };
      })();
      TipsManager.getIns().removeTips();
   }
   
   private function changeColor(param1:String) : String
   {
      var _loc2_:String = null;
      if(leaguePost == 0)
      {
         _loc2_ = TipsManager.black(param1);
      }
      else if(leaguePost == 2)
      {
         _loc2_ = TipsManager.rank1(param1);
      }
      else if(leaguePost == 1)
      {
         _loc2_ = TipsManager.rank2(param1);
      }
      else if(leaguePost == 3)
      {
         _loc2_ = TipsManager.rank3(param1);
      }
      else
      {
         _loc2_ = TipsManager.black(param1);
      }
      return _loc2_;
   }
   
   private function isGlowFilter(param1:TextField, param2:Boolean) : void
   {
      var _loc3_:GlowFilter = null;
      param1.filters = [];
      if(param2)
      {
         _loc3_ = new GlowFilter(0,1,3,3,4);
         param1.filters = [_loc3_];
      }
   }
   
   override public function dispose() : void
   {
      if(rankTxt)
      {
         this.removeChild(rankTxt);
         rankTxt = null;
         this.removeChild(nameTxt);
         nameTxt = null;
         this.removeChild(rolyTypeTxt);
         rolyTypeTxt = null;
         this.removeChild(weekConTxt);
         weekConTxt = null;
         this.removeChild(totalConTxt);
         totalConTxt = null;
         this.removeChild(levelTxt);
         levelTxt = null;
         this.removeChild(fightTxt);
         fightTxt = null;
         this.removeChild(positionTxt);
         positionTxt = null;
      }
      if(mainPanel.btn_rm)
      {
         mainPanel.btn_rm.removeEventListener("click",onClick);
         mainPanel.btn_cz.removeEventListener("click",onClick);
         mainPanel.btn_tc.removeEventListener("click",onClick);
      }
      if(tipEvent)
      {
         tipEvent.dispose();
         tipEvent = null;
      }
      super.dispose();
   }
}

class ApplyItem extends MemberItem
{
   
   public function ApplyItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = getMovieClip("apply_union_item");
      this.addChild(mainPanel);
      mainPanel.btn_tg.addEventListener("click",onClick);
      mainPanel.btn_jj.addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == mainPanel.btn_tg)
      {
         this.newDispatchEvent("change",{
            "type":"tg",
            "uid":data.uid
         });
      }
      else if(param1.currentTarget == mainPanel.btn_jj)
      {
         this.newDispatchEvent("change",{
            "type":"jj",
            "uid":data.uid
         });
      }
   }
   
   override public function setData(param1:Object) : void
   {
      this.data = param1;
      var _loc2_:int = 6;
      var _loc4_:int = 16;
      var _loc3_:uint = 0;
      if(nameTxt)
      {
         this.removeChild(nameTxt);
         nameTxt = null;
         this.removeChild(rolyTypeTxt);
         rolyTypeTxt = null;
         this.removeChild(levelTxt);
         levelTxt = null;
         this.removeChild(fightTxt);
         fightTxt = null;
      }
      nameTxt = createTextField(8,_loc2_,213,30,"center",_loc4_,_loc3_,false);
      rolyTypeTxt = createTextField(228,_loc2_,134,30,"center",_loc4_,_loc3_,false);
      levelTxt = createTextField(374,_loc2_,88,30,"center",_loc4_,_loc3_,false);
      fightTxt = createTextField(477,_loc2_,167,30,"center",_loc4_,_loc3_,false);
      nameTxt.text = rolyTypeTxt.text = levelTxt.text = fightTxt.text = "----";
      nameTxt.text = Unify.getSimpleString(param1.name,6);
      if(param1.roleType > 0)
      {
         rolyTypeTxt.text = Unify.getRoleNameByRoleType(int(param1.roleType));
      }
      if(param1.level > 0)
      {
         levelTxt.text = param1.level;
      }
      if(param1.atkPoint > 0)
      {
         fightTxt.text = param1.atkPoint;
      }
      mainPanel.btn_tg.visible = mainPanel.btn_jj.visible = true;
      if(UnionModelManager.getIns().unionPost >= 3)
      {
         mainPanel.btn_tg.visible = mainPanel.btn_jj.visible = false;
      }
   }
   
   override public function dispose() : void
   {
      if(rankTxt)
      {
         this.removeChild(nameTxt);
         nameTxt = null;
         this.removeChild(rolyTypeTxt);
         rolyTypeTxt = null;
         this.removeChild(levelTxt);
         levelTxt = null;
         this.removeChild(fightTxt);
         fightTxt = null;
      }
      mainPanel.btn_tg.removeEventListener("click",onClick);
      mainPanel.btn_jj.removeEventListener("click",onClick);
      super.dispose();
   }
}
