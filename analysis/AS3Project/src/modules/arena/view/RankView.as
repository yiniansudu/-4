package modules.arena.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class RankView extends BasicView
   {
      
      private var txt_djj:TextField;
      
      private var mcNumberBar:McNumberBar;
      
      private var numPagebar:McTabBar;
      
      private var onePageNum:int = 10;
      
      private var rankItems:Vector.<RankItem> = new Vector.<RankItem>();
      
      private var datas:Array;
      
      private var checkUid:CheckRoleUid;
      
      public function RankView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "arena";
         mainPanel = getMovieClip("rank_panel");
         txt_djj = CreateComponent.createInputTextField(663,114,36,25.1,"center",18,0,false);
         mainPanel.addChild(txt_djj);
         mcNumberBar = getMcNumberBar();
         checkUid = new CheckRoleUid(this);
         checkUid.openArrowBtn = openArrowBtn;
      }
      
      private function openArrowBtn() : void
      {
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new RankItem(getMovieClip("level_mc"));
            _loc1_.x = 258;
            _loc1_.y = 180 + 34.4 * _loc2_;
            mainPanel.addChild(_loc1_);
            rankItems.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function getMcNumberBar() : McNumberBar
      {
         var _loc3_:McNumberBar = new McNumberBar();
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = mainPanel.btn_1;
         var _loc1_:McButton = new McButton();
         _loc1_.buttonmc = mainPanel.btn_2;
         _loc3_.addMcItem(_loc2_,"remove");
         _loc3_.addMcItem(_loc1_,"add");
         _loc3_.addTextItem(txt_djj);
         _loc3_.maxValue = 3;
         _loc3_.totalPage = 999;
         txt_djj.text = "1";
         return _loc3_;
      }
      
      public function get canSelectRank() : Boolean
      {
         var _loc1_:int = 363;
         if(mcNumberBar.currentPage < _loc1_)
         {
            mcNumberBar.setCurrPage(_loc1_);
            this.alert(273);
            return false;
         }
         return true;
      }
      
      public function showView(param1:Object) : void
      {
         this.datas = param1.rankInfo;
         txt_djj.text = "" + param1.arenaNum;
         mcNumberBar.currentPage = param1.arenaNum;
         createNumPageBar();
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(datas.length / onePageNum);
         numPagebar = getNumMcTabBar(590,526,_loc1_);
         numPagebar.tabbarIndex = 0;
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:RankItem = null;
         removeRankItems();
         var _loc6_:Array = [];
         var _loc4_:int = numPagebar.tabbarIndex;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc2_ < datas.length)
            {
               _loc6_.push(datas[_loc2_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = rankItems[_loc5_];
            if(_loc6_[_loc5_])
            {
               _loc3_.addData(_loc6_[_loc5_]);
            }
            _loc5_++;
         }
      }
      
      private function removeRankItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         _loc2_ = 0;
         while(_loc2_ < rankItems.length)
         {
            _loc1_ = rankItems[_loc2_];
            _loc1_.removeData();
            _loc2_++;
         }
      }
      
      public function get number() : int
      {
         return mcNumberBar.currentPage;
      }
      
      public function getData() : Array
      {
         return datas;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         checkUid.dispose();
         checkUid = null;
         _loc2_ = 0;
         while(_loc2_ < rankItems.length)
         {
            _loc1_ = rankItems[_loc2_];
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         rankItems.length = 0;
         rankItems = null;
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         mcNumberBar.dispose();
         mcNumberBar = null;
         datas = null;
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.filters.GlowFilter;
import flash.text.TextField;
import modules.arena.view.RankView;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.basic.BasicButton;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;

class RankItem extends BasicView
{
   
   private var txt_pm:TextField;
   
   private var txt_nc:TextField;
   
   private var txt_zy:TextField;
   
   private var txt_zg:TextField;
   
   private var txt_zdl:TextField;
   
   private var txt_gx:TextField;
   
   private var rank:int;
   
   private var levelMc:MovieClip;
   
   private var tipEvent:TipEvent;
   
   public function RankItem(param1:MovieClip)
   {
      super();
      this.levelMc = param1;
      this.addChild(param1);
      param1.visible = false;
      param1.stop();
      param1.x = 18;
      param1.y = 1;
      createText();
      tipEvent = new TipEvent(this);
   }
   
   private function createText() : void
   {
      txt_pm = CreateComponent.createTextField(3.5,4.2,73,22.75,"center",16,0,false);
      this.addChild(txt_pm);
      txt_nc = CreateComponent.createTextField(85.5,4.2,154,22.75,"center",16,0,false);
      this.addChild(txt_nc);
      txt_zy = CreateComponent.createTextField(250,4.2,67,22.75,"center",16,0,false);
      this.addChild(txt_zy);
      txt_zg = CreateComponent.createTextField(327.5,4.2,105,22.75,"center",16,0,false);
      this.addChild(txt_zg);
      txt_zdl = CreateComponent.createTextField(444.5,4.2,105,22.75,"center",16,0,false);
      this.addChild(txt_zdl);
      txt_gx = CreateComponent.createTextField(560.5,4.2,90,22.75,"center",16,0,false);
      this.addChild(txt_gx);
      txt_nc.name = "nameTxt";
   }
   
   public function addData(param1:Object) : void
   {
      var exploitPoint:*;
      var atkPoint:*;
      var totalPoint:*;
      var data:Object = param1;
      rank = data.rank;
      var chardId:int = int(data.chardId);
      var chardId2:int = -1;
      if(data.hasOwnProperty("chardId2"))
      {
         chardId2 = int(data.chardId2);
      }
      exploitPoint = Math.floor(data.exploitPoint);
      atkPoint = Math.floor(data.atkPoint);
      totalPoint = exploitPoint + atkPoint;
      txt_pm.htmlText = changeColor(data.rank);
      txt_nc.htmlText = changeColor(Unify.getSimpleString(data.name,8));
      txt_zy.htmlText = changeColor(Unify.getRoleName(chardId,chardId2));
      txt_zg.htmlText = changeColor(totalPoint);
      txt_zdl.htmlText = changeColor(atkPoint);
      txt_gx.htmlText = changeColor(exploitPoint);
      if(rank <= 3)
      {
         isGlowFilter(txt_pm,true);
         isGlowFilter(txt_nc,true);
         isGlowFilter(txt_zy,true);
         isGlowFilter(txt_zg,true);
         isGlowFilter(txt_zdl,true);
         isGlowFilter(txt_gx,true);
         txt_pm.text = "";
         levelMc.visible = true;
         levelMc.gotoAndStop(rank);
      }
      else
      {
         isGlowFilter(txt_pm,false);
         isGlowFilter(txt_nc,false);
         isGlowFilter(txt_zy,false);
         isGlowFilter(txt_zg,false);
         isGlowFilter(txt_zdl,false);
         isGlowFilter(txt_gx,false);
         levelMc.visible = false;
      }
      tipEvent.removeAll();
      tipEvent.addDisplayEvent("nameTxt",0,"");
      tipEvent.addClickEvent("nameTxt",(function():*
      {
         var callBack:Function;
         return callBack = function():void
         {
            Unify.copyString(data.uid);
         };
      })(),4);
   }
   
   private function changeColor(param1:String) : String
   {
      var _loc2_:String = null;
      if(rank == 1)
      {
         _loc2_ = TipsManager.rank1(param1);
      }
      else if(rank == 2)
      {
         _loc2_ = TipsManager.rank2(param1);
      }
      else if(rank == 3)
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
   
   public function removeData() : void
   {
      txt_pm.text = "";
      txt_nc.text = "";
      txt_zy.text = "";
      txt_zg.text = "";
      txt_zdl.text = "";
      txt_gx.text = "";
   }
   
   override public function dispose() : void
   {
      if(tipEvent)
      {
         tipEvent.dispose();
         tipEvent = null;
      }
      super.dispose();
   }
}

class CheckRoleUid
{
   
   private var view:RankView;
   
   private var clickNum:int = 0;
   
   private var btn:BasicButton;
   
   private var input:TextField;
   
   private var isType:int = 0;
   
   private var rect:Sprite;
   
   public var openArrowBtn:Function;
   
   public function CheckRoleUid(param1:RankView)
   {
      super();
      this.view = param1;
      rect = BasicUI.getRect(65,30,0,400,120);
      param1.addChild(rect);
      rect.addEventListener("click",onClick);
      rect.alpha = 0;
      btn = new BasicButton();
      btn.addEvent();
      btn.newAddEventListener("event-down",onCheck);
      btn.label = "查讯";
      input = CreateComponent.createInputTextField(100,0,100,20,"left");
      input.text = "输入密码";
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      clickNum = Number(clickNum) + 1;
      if(clickNum == 4)
      {
         clickNum = 0;
         view.addChild(btn);
         view.addChild(input);
      }
   }
   
   private function onCheck(param1:MoonEvent) : void
   {
      var _loc2_:Array = null;
      var _loc4_:int = 0;
      var _loc3_:Object = null;
      if(isType == 0)
      {
         if(input.text == "ywxhaoshuai")
         {
            isType = 1;
            input.text = "输入用户名查UID";
         }
         else if(input.text == "ywxaini")
         {
            this.openArrowBtn();
         }
      }
      else
      {
         _loc2_ = view.getData();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.name == input.text)
            {
               input.text = _loc3_.uid;
            }
            _loc4_++;
         }
      }
   }
   
   public function dispose() : void
   {
      rect.removeEventListener("click",onClick);
      btn.removeEvent();
      btn.newRemoveEventListener("event-click",onCheck);
      rect = null;
      btn = null;
      input = null;
      view.removeChildAll();
   }
}
