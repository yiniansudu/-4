package modules.mail.view
{
   import flash.utils.setTimeout;
   import modules.basic.BasicViewNumPage;
   import modules.mail.model.MailManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MailListView extends BasicViewNumPage
   {
      
      private var items:Array;
      
      private var datas:Array;
      
      private var currItem:Item;
      
      public function MailListView()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override protected function setModuleNameComplete() : void
      {
         this.initModuleName();
         this.updateData();
      }
      
      private function selectFirst() : void
      {
         var _loc1_:Item = items[0];
         _loc1_.open();
      }
      
      protected function initModuleName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         onePageNum = 3;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,5,178,149);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         currItem = param1.currentTarget as Item;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_ != currItem)
            {
               _loc2_.close();
            }
            _loc3_++;
         }
         if(currItem.visible && param1.data)
         {
            this.newDispatchEvent(param1.type,param1.data);
         }
      }
      
      public function updateData() : void
      {
         datas = MailManager.getIns().data;
         createNumPageBar(datas.length,305,443);
         setTimeout(selectFirst,100);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < datas.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(datas[_loc3_]);
               _loc2_.close();
               Unify.show(_loc2_);
            }
            _loc4_++;
         }
      }
      
      public function setStatus(param1:int) : void
      {
         currItem.setStatus(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.MailVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var status:MovieClip;
   
   private var icon:MovieClip;
   
   private var mcBtn:McButton;
   
   private var vo:MailVo;
   
   private var txtTitle:TextField;
   
   private var txtSender:TextField;
   
   private var txtTime:TextField;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("item");
      super.render();
      status = mainPanel["status"];
      icon = mainPanel["icon"];
      status.stop();
      mcBtn = createMcButton("btnBg");
      mcBtn.buttonmc.addChild(status);
      mcBtn.buttonmc.addChild(icon);
      txtSender = createTextField(51,12,184,23,"left",16);
      txtTitle = createTextField(51,36,184,23,"left",16);
      txtTime = createTextField(51,61,184,23,"left",16,15553536);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as MailVo;
      txtSender.text = "发件人：" + vo.sender;
      txtTitle.text = "主题：" + Unify.getSimpleString(vo.title,7);
      txtTime.text = "剩余时间：" + DateModelManager.getIns().getRemainDayAndTime(vo.expireTime);
      icon.visible = !!vo.subType;
      if(vo.status == 0)
      {
         status.gotoAndStop(1);
      }
      else
      {
         status.gotoAndStop(2);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      open();
   }
   
   public function open() : void
   {
      mcBtn.removeEvent();
      mcBtn.isButtonModel = false;
      mcBtn.buttonmc.gotoAndStop(3);
      this.newDispatchEvent("event-click",vo);
   }
   
   public function close() : void
   {
      mcBtn.removeEvent();
      mcBtn.addEvent();
      mcBtn.isButtonModel = true;
      mcBtn.buttonmc.gotoAndStop(1);
   }
   
   public function setStatus(param1:int) : void
   {
      vo.status = param1;
      status.gotoAndStop(2);
   }
}
