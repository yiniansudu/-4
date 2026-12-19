package modules.helpTip
{
   import modules.BasicModule;
   
   public class HelpTipModule extends BasicModule
   {
      
      private var left:LeftItem;
      
      private var right:RightItem;
      
      public function HelpTipModule()
      {
         super(false);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         right = new RightItem();
         this.addChild(right);
         left = new LeftItem(moduleName);
         left.right = right;
         this.addChild(left);
         this.createtTitleTextMultiline(388,435,336,45,"",538);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import flash.utils.setTimeout;
import models.vo.module.HelpTipVo;
import modules.basic.BasicView;
import modules.basic.BasicViewNumPageArrow;
import modules.basic.BasicViewScroll;
import modules.basic.IData;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class LeftItem extends BasicViewNumPageArrow
{
   
   public var right:RightItem;
   
   public function LeftItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function render() : void
   {
      var _loc2_:int = 0;
      var _loc1_:Item = null;
      onePageNum = 5;
      _loc2_ = 0;
      while(_loc2_ < onePageNum)
      {
         _loc1_ = new Item(this.moduleName);
         _loc1_.newAddEventListener("event-click",onClick);
         this.addChild(_loc1_);
         items.push(_loc1_);
         _loc2_++;
      }
      Unify.displayRank(items,1,5,5,187,134);
      Unify.hide(items);
      this.createMcNumberBar(195,431);
      this.setData();
   }
   
   protected function setData() : void
   {
      lists = Unify.vos("HelpTip.xml");
      total = lists.length;
      var _loc1_:int = Math.ceil(total / onePageNum);
      mcNumberBar.totalPage = _loc1_ == 0 ? 1 : _loc1_;
      mcNumberBar.reset();
      setItem(items[0]);
   }
   
   protected function onClick(param1:MoonEvent) : void
   {
      var _loc2_:Item = param1.currentTarget as Item;
      setItem(_loc2_);
   }
   
   protected function setItem(param1:Item) : void
   {
      var i:int;
      var item:Item = param1;
      right.setData(item.vo);
      i = 0;
      while(i < onePageNum)
      {
         items[i].setButton(true);
         i = i + 1;
      }
      setTimeout(function():void
      {
         item.setButton(false);
      },50);
   }
}

class Item extends BasicView implements IData
{
   
   public var txt:TextField;
   
   public var vo:HelpTipVo;
   
   private var btn:McButton;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      btn = this.createMcButton(null,null,"btnItem");
      this.removeMcBtnEvent(btn);
      this.addMcBtnEventMouseUp(btn);
      this.addChild(btn.buttonmc);
      txt = this.createTextField(8,14,170,25,"center",18);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as HelpTipVo;
      txt.text = vo.name;
      this.setButton(true);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
      this.setButton(false);
   }
   
   public function setButton(param1:Boolean) : void
   {
      btn.isButtonModel = param1;
      if(param1)
      {
         btn.gotoStop(1);
      }
      else
      {
         btn.gotoStop(2);
      }
   }
}

class RightItem extends BasicViewScroll
{
   
   public var txtName:TextField;
   
   public var txtPre:TextField;
   
   public function RightItem()
   {
      super();
      createScroll(726,166,333,255);
      txtName = this.createTextField(18,8,152,245);
      txtPre = this.createTextField(211,8,117,245);
      this.container.addChild(txtName);
      this.container.addChild(txtPre);
   }
   
   public function setData(param1:HelpTipVo) : void
   {
      txtName.htmlText = param1.item;
      txtPre.htmlText = param1.probability;
      scrollBar.updateButtonBar();
   }
}
