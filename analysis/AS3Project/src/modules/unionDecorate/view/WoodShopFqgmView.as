package modules.unionDecorate.view
{
   import models.vo.module.WoodShopVo;
   import modules.basic.BasicView;
   import modules.unionDecorate.model.UnionDecModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WoodShopFqgmView extends BasicView
   {
      
      private var onePageNum:int = 9;
      
      private var numPagebar:McTabBar;
      
      private var woodShopVos:Vector.<WoodShopVo>;
      
      private var items:Vector.<WoodShopFqgmItem>;
      
      public function WoodShopFqgmView()
      {
         super();
         woodShopVos = UnionDecModelManager.getIns().woodShopVos;
         createItem();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WoodShopFqgmItem = null;
         items = new Vector.<WoodShopFqgmItem>();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new WoodShopFqgmItem();
            _loc1_.x = 97 + Math.floor(_loc2_ % 3) * (_loc1_.width + 2);
            _loc1_.y = 121 + Math.floor(_loc2_ / 3) * (_loc1_.height + 2);
            _loc1_.newAddEventListener("league.leagueHandler.startBuyDecorate",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("league.leagueHandler.startBuyDecorate",param1.data);
      }
      
      public function update() : void
      {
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
         var _loc1_:int = Math.ceil(woodShopVos.length / onePageNum);
         if(_loc1_ >= 2)
         {
            numPagebar = getNumMcTabBar(500,516,_loc1_);
            numPagebar.tabbarIndex = 0;
         }
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:WoodShopFqgmItem = null;
         var _loc2_:int = 0;
         if(numPagebar)
         {
            _loc2_ = numPagebar.tabbarIndex;
         }
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = items[_loc5_];
            _loc3_.visible = false;
            _loc5_++;
         }
         var _loc4_:Vector.<WoodShopVo> = UnionDecModelManager.getIns().getCurrentPageVector(woodShopVos,onePageNum,_loc2_);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = items[_loc5_];
            _loc3_.visible = true;
            _loc3_.setData(_loc4_[_loc5_]);
            _loc5_++;
         }
      }
      
      public function updateItem(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WoodShopFqgmItem = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.visible == true && _loc2_.data.id == param1)
            {
               _loc2_.showGMZ();
            }
            _loc3_++;
         }
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.WoodShopVo;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.unionDecorate.model.UnionDecModelManager;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropUnDec;
import org.moon.TipsManager;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;

class WoodShopFqgmItem extends BasicView
{
   
   protected var propBody:PropBody;
   
   protected var txtName:TextField;
   
   protected var txtBuyMoney:TextField;
   
   protected var txtMustMoney:TextField;
   
   protected var woodShopVo:WoodShopVo;
   
   public function WoodShopFqgmItem()
   {
      super();
      this.moduleName = "unionDecorate";
      mainPanel = getMovieClip("woodShopFqgm");
      this.addChild(mainPanel);
      propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
      propBody.x = 19;
      propBody.y = 16;
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseOver);
      mainPanel.addChildAt(propBody,1);
      txtName = CreateComponent.createTextField(88,13,104,25,"left",18);
      txtBuyMoney = CreateComponent.createTextField(88,38,153,25,"left",16,0,false);
      txtMustMoney = CreateComponent.createTextField(88,60,153,25,"left",16,0,false);
      this.addChild(txtName);
      this.addChild(txtBuyMoney);
      this.addChild(txtMustMoney);
      mainPanel["btn_fqgm"].addEventListener("click",onClick);
   }
   
   private function onMouseOver(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var str:String;
      var warnBar:WarnBar;
      var e:MouseEvent = param1;
      if(UnionDecModelManager.getIns().startDeList.length == 3)
      {
         CreateComponent.createAutoWarnBar("购买中的装饰品最多只能存在三个");
         return;
      }
      if(UnionModelManager.getIns().unionPost == 0)
      {
         CreateComponent.createAutoWarnBar("只能由盟主或者副盟主进行发起购买");
         return;
      }
      if(woodShopVo.onceNeedDevote > UnionModelManager.getIns().personData.totalContribution)
      {
         CreateComponent.createAutoWarnBar("贡献不足");
         return;
      }
      str = "你确定花费" + woodShopVo.onceTip + ",发起购买" + woodShopVo.name + "？";
      warnBar = CreateComponent.createWarnBar(str);
      warnBar.newAddEventListener("sure",(function():*
      {
         var onWarn:Function;
         return onWarn = function(param1:MoonEvent):void
         {
            newDispatchEvent("league.leagueHandler.startBuyDecorate",data);
         };
      })());
   }
   
   public function setData(param1:WoodShopVo) : void
   {
      woodShopVo = param1;
      propBody.removeProp();
      propBody.addProp(new PropUnDec(woodShopVo.itemId));
      txtName.text = param1.name;
      txtBuyMoney.text = param1.totalShow;
      txtMustMoney.text = param1.onceShow;
      mainPanel["btn_fqgm"].visible = true;
      mainPanel.label.visible = false;
      if(UnionDecModelManager.getIns().checkIsFqgmById(param1.id))
      {
         showGMZ();
      }
      if(UnionDecModelManager.getIns().checkIsLibById(param1.itemId))
      {
         showYGM();
      }
   }
   
   public function showGMZ() : void
   {
      mainPanel.label.visible = true;
      mainPanel["btn_fqgm"].visible = false;
      mainPanel.label.gotoAndStop(1);
   }
   
   public function showYGM() : void
   {
      mainPanel.label.visible = true;
      mainPanel["btn_fqgm"].visible = false;
      mainPanel.label.gotoAndStop(2);
   }
   
   public function get data() : Object
   {
      var _loc1_:int = -1;
      if(woodShopVo)
      {
         _loc1_ = int(woodShopVo.id);
      }
      return {
         "id":_loc1_,
         "type":woodShopVo.devoteType
      };
   }
   
   override public function dispose() : void
   {
      propBody.removeEvent();
      propBody.newRemoveEventListener("mouseOver",onMouseOver);
      propBody.removeFromParent(true);
      propBody = null;
      mainPanel["btn_fqgm"].removeEventListener("click",onClick);
   }
}
