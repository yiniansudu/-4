package modules.unionDecorate.view
{
   import modules.basic.BasicView;
   import modules.unionDecorate.model.UnionDecModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class WoodShopGmzView extends BasicView
   {
      
      private var items:Vector.<WoodShopGmzItem>;
      
      private var onePageNum:int = 3;
      
      protected var listName:ListName;
      
      public function WoodShopGmzView()
      {
         super();
         createItem();
         listName = new ListName();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WoodShopGmzItem = null;
         items = new Vector.<WoodShopGmzItem>();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new WoodShopGmzItem();
            _loc1_.x = 110 + _loc2_ * (_loc1_.width + 12);
            _loc1_.y = 125;
            _loc1_.newAddEventListener("league.leagueHandler.buyDecorate",onClick);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(param1.type == "event-click")
         {
            _loc2_ = String(param1.data);
            listName.setData(String(param1.data));
            this.addChild(listName);
         }
         else
         {
            this.newDispatchEvent("league.leagueHandler.buyDecorate",param1.data);
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:WoodShopGmzItem = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = items[_loc3_];
            _loc1_.visible = false;
            _loc3_++;
         }
         var _loc2_:Array = UnionDecModelManager.getIns().startDeList;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = items[_loc3_];
            _loc1_.visible = true;
            _loc1_.setData(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function updateItem(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:WoodShopGmzItem = null;
         var _loc3_:Array = UnionDecModelManager.getIns().startDeList;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = items[_loc4_];
            if(_loc2_.data.id == param1.id)
            {
               _loc2_.updateData(param1);
               if(_loc2_.isBuySuccess)
               {
                  CreateComponent.createAutoWarnBar("购买成功");
                  UnionDecModelManager.getIns().removeStartDelist(param1);
                  UnionDecModelManager.getIns().pushDecorationList(_loc2_.itemId);
                  update();
               }
            }
            _loc4_++;
         }
      }
   }
}

import com.game.net.AssetManager;
import flash.display.Bitmap;
import flash.display.BitmapData;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.WoodShopVo;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropUnDec;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McScrollTextBar;
import org.moon.utils.Scale9Image;

class WoodShopGmzItem extends BasicView
{
   
   protected var propBody:PropBody;
   
   protected var txtName:TextField;
   
   protected var txtBuyMoney:TextField;
   
   protected var txtCurMoney:TextField;
   
   protected var txtOneMoney:TextField;
   
   protected var txtAllMoney:TextField;
   
   protected var woodShopVo:WoodShopVo;
   
   protected var helpList:Object = {};
   
   protected var curDevote:int;
   
   public function WoodShopGmzItem()
   {
      super();
      this.moduleName = "unionDecorate";
      mainPanel = getMovieClip("woodShopGmz");
      this.addChild(mainPanel);
      propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
      propBody.x = 85;
      propBody.y = 33;
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseOver);
      mainPanel.addChildAt(propBody,1);
      txtName = CreateComponent.createTextField(20,108,200,25,"center",20,16763904);
      txtBuyMoney = CreateComponent.createTextField(20,144,200,25,"center",18,0,false);
      txtCurMoney = CreateComponent.createTextField(20,171,200,25,"center",18,0,false);
      txtOneMoney = CreateComponent.createTextField(20,199,200,25,"center",18,0,false);
      this.addChild(txtName);
      this.addChild(txtBuyMoney);
      this.addChild(txtCurMoney);
      this.addChild(txtOneMoney);
      mainPanel["btn_gx"].addEventListener("click",onClick);
      mainPanel["btn_ygxjl"].addEventListener("click",onClick);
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
      var _loc3_:String = null;
      var _loc6_:int = 0;
      var _loc5_:Object = null;
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      if(_loc2_.name == "btn_gx")
      {
         if(woodShopVo.devoteType == 1)
         {
            if(woodShopVo.onceNeedDevote > UnionModelManager.getIns().personData.totalContribution)
            {
               this.alert(0,"贡献不足");
               return;
            }
         }
         else if(woodShopVo.onceNeedItemNum > Unify.getItemNumById(woodShopVo.devoteItem))
         {
            this.alert(0,"道具不足");
            return;
         }
         this.newDispatchEvent("league.leagueHandler.buyDecorate",data);
      }
      else
      {
         _loc3_ = "";
         _loc6_ = 1;
         for(var _loc4_:String in helpList)
         {
            _loc5_ = helpList[_loc4_];
            if(woodShopVo.devoteType == 1)
            {
               _loc3_ += _loc5_.name + "贡献" + _loc5_.contribution + "\n";
            }
            else
            {
               _loc3_ += _loc5_.name + "贡献" + woodShopVo.needItemName + "x" + _loc5_.contribution + "\n";
            }
            _loc6_++;
         }
         this.newDispatchEvent("event-click",_loc3_);
      }
   }
   
   public function setData(param1:Object) : void
   {
      woodShopVo = ItemVoManager.getIns().getWoodShopVoById(param1.id);
      propBody.removeProp();
      propBody.addProp(new PropUnDec(woodShopVo.itemId));
      txtName.text = woodShopVo.name;
      txtBuyMoney.text = "需要" + monName + "：" + woodShopVo.total;
      txtOneMoney.text = "单次" + monName + "：" + woodShopVo.once;
      updateCurData(param1);
   }
   
   public function get monName() : String
   {
      return woodShopVo.devoteType == 1 ? "贡献" : "贡献" + woodShopVo.needItemName;
   }
   
   public function updateData(param1:Object) : void
   {
      updateCurData(param1);
   }
   
   public function updateCurData(param1:Object) : void
   {
      curDevote = param1.curDevote;
      helpList = param1.helpList;
      txtCurMoney.text = "已经" + monName + "：" + curDevote;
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
   
   public function get itemId() : int
   {
      return woodShopVo.itemId;
   }
   
   public function get isBuySuccess() : Boolean
   {
      return curDevote >= woodShopVo.total;
   }
   
   override public function dispose() : void
   {
      propBody.removeEvent();
      propBody.newRemoveEventListener("mouseOver",onMouseOver);
      propBody.removeFromParent(true);
      propBody = null;
      mainPanel["btn_gx"].removeEventListener("click",onClick);
      mainPanel["btn_ygxjl"].removeEventListener("click",onClick);
   }
}

class ListName extends BasicView
{
   
   private var text:TextField;
   
   private var scrollBar:McScrollTextBar;
   
   public function ListName()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "unionDecorate";
      mainPanel = getMovieClip("listName");
      this.addChild(mainPanel);
      text = CreateComponent.createTextMultiline(316,149,290,291,"none",20);
      text.mouseEnabled = true;
      mainPanel.addChild(text);
      mainPanel.btn_sure.addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.removeFromParent();
   }
   
   public function setData(param1:String) : void
   {
      text.htmlText = param1;
      createScroll();
   }
   
   private function createScroll() : void
   {
      if(scrollBar)
      {
         scrollBar.removeFromParent(true);
         scrollBar = null;
      }
      scrollBar = new McScrollTextBar();
      scrollBar.setSkin("scroll-up-over",getBitmap("scroll-up-over"));
      scrollBar.setSkin("scroll-up-down",getBitmap("scroll-up-down"));
      scrollBar.setSkin("scroll-up-up",getBitmap("scroll-up-up"));
      scrollBar.setSkin("scroll-body-over",getScale9Image("scroll-body-up"));
      scrollBar.setSkin("scroll-body-down",getScale9Image("scroll-body-up"));
      scrollBar.setSkin("scroll-body-up",getScale9Image("scroll-body-up"));
      scrollBar.setSkin("scroll-bar-over",getScale9Image("scroll-bar-over"));
      scrollBar.setSkin("scroll-bar-down",getScale9Image("scroll-bar-down"));
      scrollBar.setSkin("scroll-bar-up",getScale9Image("scroll-bar-up"));
      scrollBar.setSkin("scroll-down-over",getBitmap("scroll-down-over"));
      scrollBar.setSkin("scroll-down-down",getBitmap("scroll-down-down"));
      scrollBar.setSkin("scroll-down-up",getBitmap("scroll-down-up"));
      scrollBar.setSize(290,291);
      scrollBar.scrollTextTarget = text;
      scrollBar.x = text.x + text.width;
      scrollBar.y = text.y;
      mainPanel.addChild(scrollBar);
   }
   
   override public function getBitmap(param1:String) : Bitmap
   {
      var _loc3_:Class = AssetManager.getIns().getClass("material",param1);
      var _loc2_:BitmapData = new _loc3_();
      return new Bitmap(_loc2_);
   }
   
   private function getScale9Image(param1:String) : Scale9Image
   {
      return new Scale9Image(getBitmap(param1));
   }
   
   override public function dispose() : void
   {
      if(scrollBar)
      {
         scrollBar.removeFromParent(true);
         scrollBar = null;
      }
      super.dispose();
   }
}
