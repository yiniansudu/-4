package modules.redPacket
{
   import modules.ModuleBasic;
   import modules.redPacket.model.RedPacketManager;
   import org.moon.event.MoonEvent;
   
   public class RedPacketModule extends ModuleBasic
   {
      
      private var items:Array = [];
      
      public function RedPacketModule()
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
         this.moduleName = "redPacket";
         mainContent = getMovieClip("mainPanel");
         this.addChild(mainContent);
         if(!RedPacketManager.getIns().hasOpen)
         {
            this.visible = false;
            return;
         }
         this.createTitleText(600,55,213,"",916,"center",15,16764565);
         this.createTitleText(180,470,213,"",917,"left",15,16764565);
         this.createTitleText(180,495,213,"",918,"left",15,16764565);
         this.createTitleText(180,520,213,"",519,"left",15,16764565);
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
import modules.redPacket.view.RedPacHelpView;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var type:int;
   
   private var tipView:RedPacHelpView;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.tipView = new RedPacHelpView();
      this.addBtnEventByName("btn");
      this.addBtnEventByName("btn_open_more");
      this.getBtn("btn_help").addEventListener("mouseOver",onOver);
      this.createTxt();
   }
   
   private function createTxt() : void
   {
      txt1 = TextManager.createTextMultiline(24,274,170,50,14);
      txt2 = this.createTextField(24,280,150,21,"right",14,6233605,false);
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
         _loc1_ = Unify.tip(921,RedPacketManager.getIns().minNum);
         txt1.htmlText = TipsManager.align(_loc1_);
      }
      else if(type == 2)
      {
         _loc3_ = RedPacketManager.getIns().maxNum;
         _loc1_ = Unify.tip(922,_loc3_);
         txt2.text = _loc1_;
         this.checkNum(_loc3_);
      }
      else
      {
         _loc2_ = RedPacketManager.getIns().maxNum3;
         _loc1_ = Unify.tip(922,_loc2_);
         txt2.text = _loc1_;
         this.checkNum(_loc2_);
      }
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
            _loc2_.scaleX = _loc2_.scaleY = 0.9;
            _loc4_.scaleX = _loc4_.scaleY = 0.9;
            _loc2_.x = 17;
            _loc4_.x = 115;
         }
         else
         {
            this.hide("btn_open_more");
            _loc2_.scaleX = _loc2_.scaleY = 1;
            _loc2_.x = 62;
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
      if(type <= 2)
      {
         tipView.setTips(922 + type);
      }
      else
      {
         tipView.setTips(518);
      }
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
      this.getMc("ani").visible = false;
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
