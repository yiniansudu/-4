package modules.arena.view
{
   import flash.text.TextField;
   import modules.arena.model.ArenaModelManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WarNoteView extends BasicView
   {
      
      private var txt_sycs:TextField;
      
      private var noteItems:Vector.<NoteItem> = new Vector.<NoteItem>();
      
      private var onePageNum:int = 10;
      
      private var numPagebar:McTabBar;
      
      private var datas:Array = [];
      
      public function WarNoteView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "arena";
         mainPanel = getMovieClip("warNote_panel");
         txt_sycs = CreateComponent.createTextField(784,116.3,44,29.8,"center",22,16757760);
         txt_sycs.text = "200";
         this.addChild(txt_sycs);
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:NoteItem = null;
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new NoteItem();
            _loc1_.x = 166;
            _loc1_.y = 133 + _loc2_ * 38;
            mainPanel.addChild(_loc1_);
            _loc1_.newAddEventListener("REQUEST_FIGHT",onSendMessage);
            noteItems.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent("REQUEST_FIGHT",param1.data);
         addCover();
      }
      
      public function showView() : void
      {
         if(ArenaModelManager.getIns().userArenaInfo.battleReport.length > 0)
         {
            datas = ArenaModelManager.getIns().userArenaInfo.battleReport;
         }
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
         var _loc1_:int = Math.ceil(datas.length / onePageNum);
         numPagebar = getNumMcTabBar(490,520,_loc1_);
         numPagebar.tabbarIndex = 0;
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:NoteItem = null;
         removeItems();
         var _loc6_:Array = [];
         var _loc4_:int = numPagebar.tabbarIndex;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc2_ < datas.length)
            {
               _loc6_.push(datas[_loc2_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = noteItems[_loc5_];
            _loc3_.visible = true;
            _loc3_.addData(_loc6_[_loc5_]);
            _loc5_++;
         }
      }
      
      private function removeItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:NoteItem = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = noteItems[_loc2_];
            _loc1_.removeData();
            _loc2_++;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.DateModelManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class NoteItem extends BasicView
{
   
   private var txt:TextField;
   
   private var btnFJ:McButton;
   
   private var data:Object;
   
   private var btnMc:McButton;
   
   private var pkName:String;
   
   public function NoteItem()
   {
      super();
      this.moduleName = "arena";
      createText();
   }
   
   private function createText() : void
   {
      txt = CreateComponent.createTextField(-50,0,647,25,"left",18,0,false);
      this.addChild(txt);
   }
   
   private function createBtnFJ() : void
   {
      var _loc1_:MovieClip = getMovieClip("btn_fj");
      this.addChild(_loc1_);
      _loc1_.x = 620;
      btnMc = new McButton();
      btnMc.buttonmc = _loc1_;
      btnMc.addEvent();
      btnMc.isButtonModel = true;
      btnMc.newAddEventListener("event-down",onMoonHandler);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("REQUEST_FIGHT",{
         "pkRecordId":data.pkRecordId,
         "rid":data.pkRid,
         "isfightBack":1,
         "pkUid":data.pkUid,
         "pkName":pkName
      });
   }
   
   public function removeData() : void
   {
      txt.text = "";
      if(btnMc)
      {
         this.removeChild(btnMc.buttonmc);
         btnMc.removeEvent();
         btnMc.newRemoveEventListener("event-down",onMoonHandler);
         btnMc.dispose();
         btnMc = null;
      }
   }
   
   public function addData(param1:Object) : void
   {
      var _loc2_:String = null;
      this.data = param1;
      var _loc4_:String = param1.pkName;
      if(param1.battleType == 1)
      {
         _loc2_ = TipsManager.black("你挑战了") + "<font color=\'#db6201\'>" + _loc4_ + "</font>";
         if(param1.isSuccess == 1)
         {
            _loc2_ += TipsManager.black("，你获胜了，达到" + param1.winNum + "连胜");
         }
         else if(param1.winNum > 0)
         {
            _loc2_ += TipsManager.black("你战败了，连胜惨遭终结！");
         }
         else
         {
            _loc2_ += TipsManager.black("，你战败了，许久未尝胜绩！");
         }
      }
      else
      {
         _loc2_ = "<font color=\'#db6201\'>" + _loc4_ + "</font>" + TipsManager.black("挑战你");
         if(param1.isSuccess == 1)
         {
            _loc2_ += TipsManager.black("，你获胜了！");
         }
         else
         {
            _loc2_ += TipsManager.black("，你战败了！");
            createBtnFJ();
         }
      }
      pkName = _loc4_;
      var _loc3_:String = "";
      if(param1.t)
      {
         _loc3_ = DateModelManager.getIns().getFullDateTimeHz(param1.t);
         _loc3_ = _loc3_.split("年")[1];
      }
      txt.htmlText = _loc3_ + "：" + _loc2_;
   }
}
