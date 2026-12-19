package modules.landingReward15.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.LandingReward15HelperVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.landingReward15.model.LR15Manager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   
   public class LR15ExaltView extends BasicView
   {
      
      private var item1:ItemView;
      
      private var item2:ItemView;
      
      private var txtTitle:TextField;
      
      private var exaltBg:MovieClip;
      
      private var num:int = 4;
      
      private var propMessage:PropMessage;
      
      public function LR15ExaltView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("exaltPanel");
         super.render();
         item1 = new ItemView(this.getMc("item1"));
         item2 = new ItemView(this.getMc("item2"));
         exaltBg = this.getMc("exaltBg");
         this.propMessage = this.createPropBodyMessage(432,220,num,num,6);
         this.devLocal_addItem();
         this.update();
      }
      
      private function devLocal_addItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = LR15Manager.getIns().helpVo.open_itemId.split(";");
         var _loc2_:Array = LR15Manager.getIns().helpVo.open_count.split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc1_[_loc3_],_loc2_[_loc3_]));
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      protected function showTipsManager(param1:PropBody) : void
      {
         TipsManager.getIns().showSimple(param1.data.tip,param1);
      }
      
      public function update() : void
      {
         var _loc3_:LandingReward15HelperVo = LR15Manager.getIns().helpVo;
         item1.setData(LR15Manager.getIns().heightVos);
         item2.setData(LR15Manager.getIns().canGetVos);
         var _loc1_:SimpleButton = this.getBtn("btnBuy");
         var _loc2_:SimpleButton = this.getBtn("btnRecharge");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McNumberBar;

class ItemView extends BasicView
{
   
   protected var mcNumberBar:McNumberBar;
   
   protected var onePageNum:int = 5;
   
   protected var items:Array = [];
   
   protected var vos:Array = [];
   
   protected var currPage:int = 0;
   
   protected var totalPage:int = 0;
   
   protected var propMessage:PropMessage;
   
   public function ItemView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.propMessage = this.createPropBodyMessage(38,0,onePageNum,onePageNum,15);
      this.mainPanel.addChild(this.propMessage);
      this.createMcNumberBar();
   }
   
   private function createMcNumberBar() : void
   {
      var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
      mcNumberBar = new McNumberBar();
      mcNumberBar.setTotalPageUpdate(vos.length,onePageNum);
      mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
      mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
      mcNumberBar.addTextItem(_loc1_);
      mcNumberBar.newAddEventListener("chage",onChange);
      mcNumberBar.reset();
   }
   
   public function setData(param1:Array) : void
   {
      this.vos = param1;
      mcNumberBar.setTotalPageUpdate(vos.length,onePageNum);
      mcNumberBar.reset();
   }
   
   private function onChange(param1:MoonEvent) : void
   {
      currPage = int(param1.data) - 1;
      this.updateItem();
   }
   
   private function updateItem() : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = 0;
      var _loc1_:Object = null;
      this.removePropBodyAll(propMessage);
      _loc3_ = 0;
      while(_loc3_ < onePageNum)
      {
         _loc2_ = _loc3_ + currPage * onePageNum;
         if(_loc2_ < vos.length)
         {
            _loc1_ = vos[_loc2_];
            propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc1_.subType,_loc1_.count));
         }
         _loc3_++;
      }
      this.addPropBodyEvent(propMessage);
   }
   
   override public function set visible(param1:Boolean) : void
   {
      super.visible = param1;
      this.propMessage.visible = param1;
      if(param1)
      {
         Unify.show(mcNumberBar.buttonmcs);
      }
      else
      {
         Unify.hide(mcNumberBar.buttonmcs);
      }
   }
}
