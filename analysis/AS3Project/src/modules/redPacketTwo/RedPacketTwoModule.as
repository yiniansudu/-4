package modules.redPacketTwo
{
   import models.configs.CommonConfig;
   import modules.ModuleBasic;
   import modules.redPacket.model.RedPacketManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class RedPacketTwoModule extends ModuleBasic
   {
      
      private var items:Array = [];
      
      public function RedPacketTwoModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "redPacketTwo";
         mainContent = getMovieClip("mainPanel");
         this.addChild(mainContent);
         if(!RedPacketManager.getIns().hasOpen)
         {
            this.visible = false;
            return;
         }
         this.createTitleText(120,130,698,"",405,"center",18,16774656,true);
         this.createTitleText(329,485,227,Unify.getEndTimeById(CommonConfig.redPacketActivityId),0,"center",16,16774089,true);
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = new Item(this.getMc("red" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setType(_loc2_);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc1_.showAni();
            _loc2_++;
         }
      }
      
      public function showAni() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.showAni();
            _loc2_++;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.redPacket.model.RedPacketManager;
import modules.redPacketTwo.view.RedPacTwoHelpView;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var type:int;
   
   private var tipView:RedPacTwoHelpView;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.tipView = new RedPacTwoHelpView();
      this.addBtnEventByName("btn");
      this.addBtnEventByName("btn_open_more");
      this.getBtn("btn_help").addEventListener("mouseOver",onOver);
      this.createTxt();
   }
   
   private function createTxt() : void
   {
      txt1 = this.createTextField(39,226,160,21,"center",15,7922996,true);
      txt2 = this.createtTitleTextMultiline(10,252,220,39,"",0,11,16777215,true);
      txt1.filters = Unify.glowFilter();
      txt2.filters = Unify.glowFilter();
      this.mainPanel.addChild(txt1);
      this.mainPanel.addChild(txt2);
   }
   
   public function update() : void
   {
      var _loc1_:String = null;
      var _loc3_:int = 0;
      var _loc2_:int = 0;
      if(type == 1)
      {
         _loc1_ = Unify.tip(409,RedPacketManager.getIns().minNum);
         txt1.htmlText = TipsManager.align(_loc1_);
         txt2.htmlText = getTips(410);
      }
      else if(type == 2)
      {
         _loc3_ = RedPacketManager.getIns().maxNum;
         txt1.text = Unify.tip(409,_loc3_);
         txt2.htmlText = getTips(411);
         this.checkNum(_loc3_);
      }
      else
      {
         _loc2_ = RedPacketManager.getIns().maxNum3;
         txt1.text = Unify.tip(409,_loc2_);
         txt2.htmlText = getTips(412);
         this.checkNum(_loc2_);
      }
   }
   
   private function getTips(param1:int) : String
   {
      var _loc2_:String = Unify.tip(param1);
      return TipsManager.align(_loc2_);
   }
   
   private function checkNum(param1:int) : void
   {
      var _loc3_:Boolean = false;
      var _loc2_:SimpleButton = null;
      var _loc4_:SimpleButton = null;
      if(type == 2 || type == 3)
      {
         _loc3_ = param1 >= RedPacketManager.getIns().onceOpenNum;
         this.shows(["btn","btn_open_more"]);
         _loc2_ = this.getBtn("btn");
         _loc4_ = this.getBtn("btn_open_more");
         if(_loc3_)
         {
            _loc2_.x = 34;
            _loc4_.x = 114;
         }
         else
         {
            this.hide("btn_open_more");
            _loc2_.x = 80;
         }
      }
   }
   
   public function setType(param1:int) : void
   {
      type = param1;
      this.update();
   }
   
   public function showAni() : void
   {
      this.getMc("ani").visible = true;
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      tipView.setTips(405 + type);
      TipsManager.getIns().showSimpleCustom(tipView.view,DisplayObject(param1.target));
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc3_:int = 0;
      var _loc2_:String = RedPacketManager.getIns().getRecId;
      if(param1.currentTarget.name == "btn_open_more")
      {
         this.newDispatchEvent("event-click",{
            "type":10,
            "id":_loc2_,
            "idType":type
         });
         return;
      }
      if(type == 1)
      {
         _loc3_ = 0;
         if(RedPacketManager.getIns().minNum < 1)
         {
            this.alert(0,"次数不足");
            return;
         }
      }
      else if(type == 2)
      {
         if(RedPacketManager.getIns().maxNum < 1)
         {
            this.alert(0,"次数不足");
            return;
         }
         if(RedPacketManager.getIns().recNum > 0)
         {
            _loc3_ = 1;
         }
         else if(RedPacketManager.getIns().conNum > 0)
         {
            _loc3_ = 2;
         }
      }
      else if(type == 3)
      {
         if(RedPacketManager.getIns().maxNum3 < 1)
         {
            this.alert(0,"次数不足");
            return;
         }
         _loc3_ = 3;
      }
      this.newDispatchEvent("event-click",{
         "type":_loc3_,
         "id":_loc2_
      });
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      this.removeBtnEventByName("btn_open_more");
      super.dispose();
   }
}
