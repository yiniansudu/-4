package modules.moduleNotice.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.display.Sprite;
   import modules.basic.BasicViewNumPage;
   import modules.moduleNotice.model.MNProxy;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class MNMoreView extends BasicViewNumPage
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var items:Array = [];
      
      private var vos:Array = [];
      
      private var container:Sprite;
      
      private var orgX:Number;
      
      private var gap:int = 6;
      
      private var isMove:Boolean = true;
      
      public function MNMoreView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("morePanel");
         super.render();
         recordPage = -1;
         this.createItem();
         this.setData();
      }
      
      private function setData() : void
      {
         vos = Unify.vos("ModuleNotice.xml");
         Unify.arraySortByParam(vos,"order");
         this.createMcNumberBar();
         this.goToReward();
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         container = new Sprite();
         this.addChild(container);
         onePageNum = 4;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            container.addChild(_loc2_);
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,onePageNum,gap,0,0,0);
         orgX = 122;
         container.x = orgX;
         container.y = 137;
         var _loc1_:Sprite = BasicUI.getRect(container.width,container.height,0,container.x,container.y,0.5);
         this.addChild(_loc1_);
         container.mask = _loc1_;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function createMcNumberBar() : void
      {
         total = Math.ceil(vos.length / onePageNum);
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.setTextEmpay();
         mcNumberBar.newAddEventListener("chage",onChange);
         mcNumberBar.setTotalPageUpdate(total,1);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         if(isMove)
         {
            _loc2_ = mcNumberBar.currentPage - 1;
            if(recordPage == -1)
            {
               recordPage = _loc2_;
               updateViewer(recordPage);
            }
            else
            {
               this.container.removeChildren();
               if(recordPage > _loc2_)
               {
                  this.moveContainer(recordPage,-onePageNum);
               }
               else
               {
                  this.moveContainer(recordPage,onePageNum);
               }
               recordPage = _loc2_;
            }
         }
         else
         {
            recordPage = mcNumberBar.currentPage - 1;
            updateViewer(recordPage);
            isMove = true;
         }
      }
      
      protected function moveContainer(param1:int, param2:int) : void
      {
         var _loc14_:Array = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc12_:Item = null;
         var _loc10_:Object = null;
         var _loc5_:int = getArrayIndex(0);
         if(param2 > 0)
         {
            _loc7_ = getArrayIndex(onePageNum + param2);
            _loc14_ = vos.slice(_loc5_,_loc7_);
         }
         else
         {
            _loc5_ += param2;
            _loc7_ = getArrayIndex(onePageNum);
            _loc14_ = vos.slice(_loc5_,_loc7_);
         }
         var _loc3_:Array = [];
         var _loc8_:int = int(_loc14_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc12_ = new Item(moduleName);
            _loc10_ = _loc14_[_loc9_];
            _loc12_.setData(_loc10_);
            _loc3_.push(_loc12_);
            this.container.addChild(_loc12_);
            _loc9_++;
         }
         Unify.displayRank(_loc3_,_loc8_,gap,0,0,0);
         var _loc4_:int = onePageNum * 2;
         var _loc6_:Number = _loc12_.width + gap;
         var _loc13_:Number = Math.abs(param2) * _loc6_;
         if(param2 > 0)
         {
            _loc13_ = container.x - _loc13_;
            if(_loc3_.length < _loc4_)
            {
               _loc13_ += (_loc4_ - _loc3_.length) * _loc6_;
            }
         }
         else
         {
            container.x = orgX - _loc13_;
            if(_loc3_.length < _loc4_)
            {
               _loc13_ -= (_loc4_ - _loc3_.length) * _loc6_;
               container.x = orgX - _loc13_;
               _loc13_ = orgX;
            }
            else
            {
               _loc13_ = orgX;
            }
         }
         var _loc11_:Number = 1;
         this.addCover(_loc11_);
         TweenMax.to(container,_loc11_,{
            "x":_loc13_,
            "onComplete":onComplete,
            "ease":Cubic.easeInOut
         });
      }
      
      protected function onComplete() : void
      {
         this.removeContainerChildren();
         this.container.x = orgX;
         this.update();
      }
      
      protected function removeContainerChildren() : void
      {
         var _loc1_:Item = null;
         if(!this.container)
         {
            return;
         }
         var _loc2_:int = this.container.numChildren;
         while(this.container.numChildren > 0)
         {
            _loc1_ = this.container.getChildAt(0) as Item;
            if(_loc1_)
            {
               _loc1_.removeFromParent(true);
               _loc1_ = null;
            }
         }
         this.container.removeChildren();
      }
      
      public function update() : void
      {
         updateViewer(recordPage);
      }
      
      public function goToReward() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         if(this.items.length > 0)
         {
            _loc1_ = MNProxy.getCurrTask(1);
            if(_loc1_ == null)
            {
               _loc1_ = MNProxy.getCurrTask();
            }
            if(_loc1_)
            {
               _loc2_ = _loc1_.i + 1;
               isMove = false;
               recordPage = Math.ceil(_loc2_ / onePageNum);
               mcNumberBar.setCurrentPageAndUpdatePage(recordPage);
            }
         }
      }
      
      protected function getArrayIndex(param1:int) : int
      {
         return param1 + recordPage * onePageNum;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:Object = null;
         var _loc3_:Array = vos.slice(getArrayIndex(0),getArrayIndex(onePageNum));
         if(_loc3_.length < onePageNum)
         {
            _loc3_ = vos.slice(vos.length - onePageNum,vos.length);
         }
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = items[_loc5_];
            _loc4_ = _loc3_[_loc5_];
            _loc2_.setData(_loc4_);
            this.container.addChild(_loc2_);
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         this.removeContainerChildren();
         super.dispose();
      }
   }
}

import flash.display.Bitmap;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ModuleNoticeVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import models.vo.task.TaskInfoVo;
import modules.basic.BasicView;
import modules.task.model.TaskModelManager;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtContent:TextField;
   
   private var icon:IconLoad;
   
   private var vo:ModuleNoticeVo;
   
   private var getIcon:Bitmap;
   
   private var btn:SimpleButton;
   
   private var propMessage:PropMessage;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("moreItem");
      txtTitle = this.createTextField(22,16,124,23,"center",16);
      txtTitle.filters = Unify.glowFilter();
      txtContent = TextManager.createTextMultiline(8,134,152,50,16,0);
      this.addChild(txtContent);
      icon = new IconLoad();
      icon.x = 45;
      icon.y = 45;
      this.addChild(icon);
      getIcon = this.getBitmap("getIcon");
      getIcon.x = 49;
      getIcon.y = 262;
      this.addChild(getIcon);
      propMessage = this.createPropBodyMessage(57,188);
      btn = this.getBtn("btn");
      btn.addEventListener("click",onClick);
      btn.addEventListener("mouseOver",onOver);
      mainPanel.addEventListener("mouseOver",onOver);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"qId":vo.id});
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      if(param1.currentTarget == btn)
      {
         TipsManager.getIns().showSimpleHtml("点击可领取",mainPanel);
         return;
      }
      if(btn.visible)
      {
         if(vo.tip1 != "0")
         {
            TipsManager.getIns().showSimpleHtml(vo.tip1,mainPanel);
         }
      }
      else if(vo.tip2 != "0")
      {
         TipsManager.getIns().showSimpleHtml(vo.tip2,mainPanel);
      }
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as ModuleNoticeVo;
      txtTitle.text = vo.title2;
      txtContent.htmlText = TipsManager.align(vo.describe2);
      if(icon)
      {
         icon.removeFromParent(true);
         icon = new IconLoad();
         icon.x = 45;
         icon.y = 45;
         this.addChild(icon);
      }
      icon.load(icon.getIconUrlByType("moduleNotice",vo.iconId));
      var _loc3_:RewardVo = Unify.vo(vo.rewardId,"Reward.xml") as RewardVo;
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc3_.itemIds[0],_loc3_.nums[0]));
      this.addPropBodyEvent(propMessage);
      var _loc2_:TaskInfoVo = TaskModelManager.getIns().getModuleNoticeData(vo.id);
      getIcon.visible = false;
      btn.visible = false;
      switch(_loc2_.taskState)
      {
         case 0:
            btn.visible = true;
            this.buttonIsGray(btn,true);
            break;
         case 1:
            this.buttonIsGray(btn,false);
            btn.visible = true;
            break;
         case 2:
            getIcon.visible = true;
      }
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
         mainPanel.removeEventListener("mouseOver",onOver);
      }
      super.dispose();
   }
}
