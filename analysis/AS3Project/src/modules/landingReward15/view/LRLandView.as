package modules.landingReward15.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.basic.BasicViewNumPage;
   import modules.landingReward15.model.LR15Manager;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class LRLandView extends BasicViewNumPage
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var items:Array = [];
      
      private var vo1s:Array = [];
      
      private var vo2s:Array = [];
      
      private var half:int = 4;
      
      private var container:Sprite;
      
      private var orgX:Number;
      
      private var lockGet2:MovieClip;
      
      public function LRLandView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("landPanel");
         super.render();
         this.createLock2();
         recordPage = -1;
         this.createItem();
         this.setData();
      }
      
      private function setData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = Unify.vos("LandingReward15.xml");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.levelType == 1)
            {
               vo1s.push(_loc2_);
            }
            else
            {
               vo2s.push(_loc2_);
            }
            _loc3_++;
         }
         Unify.arraySortByParam(vo1s,"id");
         Unify.arraySortByParam(vo2s,"id");
         this.createMcNumberBar();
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
         Unify.displayRank(items,onePageNum,1,0,0,0);
         orgX = 325;
         container.x = orgX;
         container.y = 141;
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
         total = Math.ceil(vo1s.length / half);
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.setTextEmpay();
         mcNumberBar.newAddEventListener("chage",onChange);
         mcNumberBar.setTotalPageUpdate(total,1);
         var _loc2_:int = LR15Manager.getIns().days;
         var _loc1_:int = Math.ceil(_loc2_ / half);
         _loc1_ = mcNumberBar.refreshCurrPage(_loc1_);
         mcNumberBar.setCurrentPageAndUpdatePage(_loc1_);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = mcNumberBar.currentPage - 1;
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
               this.moveContainer(recordPage,-half);
            }
            else
            {
               this.moveContainer(recordPage,half);
            }
            recordPage = _loc2_;
         }
      }
      
      protected function moveContainer(param1:int, param2:int) : void
      {
         var _loc16_:Array = null;
         var _loc13_:Array = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:Item = null;
         var _loc15_:Object = null;
         var _loc14_:Object = null;
         var _loc5_:int = getArrayIndex(0);
         if(param2 > 0)
         {
            _loc7_ = getArrayIndex(onePageNum + param2);
            _loc16_ = vo1s.slice(_loc5_,_loc7_);
            _loc13_ = vo2s.slice(_loc5_,_loc7_);
         }
         else
         {
            _loc5_ += param2;
            _loc7_ = getArrayIndex(onePageNum);
            _loc16_ = vo1s.slice(_loc5_,_loc7_);
            _loc13_ = vo2s.slice(_loc5_,_loc7_);
         }
         var _loc4_:Array = [];
         var _loc8_:int = int(_loc16_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc11_ = new Item(moduleName);
            _loc15_ = _loc16_[_loc9_];
            _loc14_ = _loc13_[_loc9_];
            _loc11_.setData([_loc15_,_loc14_]);
            _loc4_.push(_loc11_);
            this.container.addChild(_loc11_);
            _loc9_++;
         }
         Unify.displayRank(_loc4_,_loc8_,1,0,0,0);
         var _loc6_:Number = _loc11_.width + 3;
         var _loc12_:Number = Math.abs(param2) * _loc6_;
         var _loc3_:int = half + onePageNum;
         if(param2 > 0)
         {
            _loc12_ = container.x - _loc12_;
            if(_loc4_.length < _loc3_)
            {
               _loc12_ += _loc6_ * (_loc3_ - _loc4_.length);
            }
         }
         else
         {
            container.x = orgX - _loc12_;
            if(_loc4_.length < _loc3_)
            {
               _loc12_ -= _loc6_ * (_loc3_ - _loc4_.length);
               container.x = orgX - _loc12_;
               _loc12_ = orgX;
            }
            else
            {
               _loc12_ = orgX;
            }
         }
         var _loc10_:Number = 0.5;
         this.addCover(_loc10_);
         TweenMax.to(container,_loc10_,{
            "x":_loc12_,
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
         this.checkLock2();
      }
      
      private function createLock2() : void
      {
         lockGet2 = this.addMovieClip("lockGet");
         lockGet2.gotoAndStop(1);
         lockGet2.x = 205;
         lockGet2.y = 308;
         this.checkLock2();
      }
      
      private function checkLock2() : void
      {
         var _loc1_:Boolean = LR15Manager.getIns().openZz;
         lockGet2.visible = !_loc1_;
      }
      
      protected function getArrayIndex(param1:int) : int
      {
         return param1 + half * recordPage;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Item = null;
         var _loc5_:Object = null;
         var _loc3_:Object = null;
         var _loc7_:Array = vo1s.slice(getArrayIndex(0),getArrayIndex(onePageNum));
         var _loc4_:Array = vo2s.slice(getArrayIndex(0),getArrayIndex(onePageNum));
         if(_loc7_.length < onePageNum)
         {
            _loc7_ = vo1s.slice(vo1s.length - onePageNum,vo1s.length);
            _loc4_ = vo2s.slice(vo2s.length - onePageNum,vo2s.length);
         }
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc2_ = items[_loc6_];
            _loc5_ = _loc7_[_loc6_];
            _loc3_ = _loc4_[_loc6_];
            _loc2_.setData([_loc5_,_loc3_]);
            this.container.addChild(_loc2_);
            _loc6_++;
         }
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
import models.vo.module.LandingReward15Vo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.landingReward15.model.LR15Manager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var total:int = 2;
   
   private var itemProps:Array = [];
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:ItemProp = null;
      mainPanel = this.addMovieClip("hw1Item");
      txt = this.createTextField(26,45,58,29,"center",22);
      _loc2_ = 0;
      while(_loc2_ < total)
      {
         _loc1_ = new ItemProp(moduleName);
         _loc1_.newAddEventListener("event-click",onClick);
         this.addChild(_loc1_);
         itemProps.push(_loc1_);
         _loc2_++;
      }
      Unify.displayRank(itemProps,1,0,34,26,92);
   }
   
   protected function onClick(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",param1.data);
   }
   
   public function setData(param1:Array) : void
   {
      var _loc3_:int = 0;
      var _loc2_:ItemProp = null;
      var _loc4_:Object = param1[0];
      txt.text = "第" + _loc4_.day + "天";
      _loc3_ = 0;
      while(_loc3_ < total)
      {
         _loc2_ = itemProps[_loc3_];
         _loc2_.setData(param1[_loc3_]);
         _loc3_++;
      }
   }
}

class ItemProp extends BasicView
{
   
   private var lockGet:MovieClip;
   
   private var light:MovieClip;
   
   private var propBody:PropBody;
   
   private var vo:LandingReward15Vo;
   
   private var propMessage:PropMessage;
   
   public function ItemProp(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      propMessage = this.createPropBodyMessage(0,0,1);
      propBody = propMessage.propBodys[0];
      lockGet = this.addMovieClip("lockGet");
      light = this.addMovieClip("light");
      lockGet.gotoAndStop(1);
      var _loc1_:int = propBody.width - lockGet.width * 0.7;
      var _loc2_:int = 0 - lockGet.height * 0.4;
      lockGet.x = propBody.x + _loc1_;
      lockGet.y = propBody.y + _loc2_;
      light.x = propBody.x - 2;
      light.y = propBody.y - 2;
      light.visible = lockGet.visible = false;
      light.buttonMode = true;
      light.addEventListener("click",onClick);
      light.addEventListener("mouseOver",onOver);
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple(TipsManager.white("点击领取"),light);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as LandingReward15Vo;
      this.removePropBodyAll(propMessage);
      propBody.addPropByItemVo(new ItemVo(Number(vo.subType),Number(vo.count)));
      this.addPropBodyEvent(propMessage);
      var _loc3_:Boolean = Boolean(LR15Manager.getIns().getReward(vo.id));
      var _loc2_:Boolean = LR15Manager.getIns().openZz;
      lockGet.visible = true;
      lockGet.gotoAndStop(1);
      light.visible = false;
      if(LR15Manager.getIns().days >= vo.day)
      {
         if(_loc3_)
         {
            lockGet.visible = true;
            lockGet.gotoAndStop(2);
            light.visible = false;
         }
         else if(vo.levelType == 1 || vo.levelType == 2 && _loc2_)
         {
            light.visible = true;
            lockGet.visible = false;
         }
      }
   }
   
   override public function dispose() : void
   {
      if(light)
      {
         light.buttonMode = true;
         light.removeEventListener("click",onClick);
         light.removeEventListener("mouseOver",onOver);
         light = null;
      }
      super.dispose();
   }
}
