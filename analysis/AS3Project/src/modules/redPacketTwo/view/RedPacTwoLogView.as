package modules.redPacketTwo.view
{
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.redPacket.model.RedPacketManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class RedPacTwoLogView extends BasicViewNumPage
   {
      
      private var title1:TextField;
      
      private var title2:TextField;
      
      private var title3:TextField;
      
      private var items:Array = [];
      
      private var logs:Array;
      
      protected var numberBar:McNextPrevNumBar;
      
      public function RedPacTwoLogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TextField = null;
         mainPanel = addMovieClipAt("logPanel");
         super.render();
         title1 = this.createTextField(355,127,212,25,"center",20,16777215,true);
         title2 = this.createTextField(355,165,212,25,"center",18,16777215,true);
         title3 = this.createTextField(355,198,212,25,"center",18,16777215,true);
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = this.createTextField(329,239 + _loc2_ * 31,281,23,"left",16,6233605,false);
            _loc1_.text = "测试" + _loc2_;
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = RedPacketManager.getIns().consumeTicket;
         var _loc1_:int = RedPacketManager.getIns().maxNum;
         var _loc2_:int = RedPacketManager.getIns().getMaxNum;
         title1.htmlText = Unify.tip(919,_loc3_);
         title2.htmlText = Unify.tip(413,[_loc1_,_loc2_]);
         title3.htmlText = Unify.tip(414,[RedPacketManager.getIns().maxNum3,RedPacketManager.getIns().getMaxNum3]);
         logs = RedPacketManager.getIns().logs;
         total = logs.length;
         if(total > 0)
         {
            this.createNumPageBarNew(total,475,484);
         }
         else
         {
            Unify.hide(items);
         }
      }
      
      protected function createNumPageBarNew(param1:*, param2:int, param3:int) : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar.newRemoveEventListener("change",onNumberBarChange);
            numberBar = null;
         }
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumberBarChange);
         numberBar.setPageNum(6);
         numberBar.setData(Math.ceil(param1 / onePageNum));
         numberBar.createPageBar(param2,param3);
         this.addChild(numberBar);
      }
      
      protected function onNumberBarChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:TextField = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = _loc4_ + onePageNum * param1;
            if(_loc2_ < total)
            {
               _loc3_ = items[_loc4_];
               _loc3_.visible = true;
               _loc3_.text = logs[_loc2_];
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

