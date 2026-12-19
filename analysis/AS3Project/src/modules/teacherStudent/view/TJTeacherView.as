package modules.teacherStudent.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.time.TimeText;
   import org.moon.event.MoonEvent;
   
   public class TJTeacherView extends BasicView implements IData
   {
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      private var itemNum:int = 10;
      
      private var numTxt:TextField;
      
      private var dayNum:int = 0;
      
      private var curItem:Item;
      
      private var _timeTxt:TextField;
      
      private var timeText:TimeText;
      
      public function TJTeacherView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "teacherStudent";
         mainPanel = getMovieClip("xttj_panel");
         this.addChild(mainPanel);
         numTxt = createTextField(53,548,205,25,"left",18,16763904,true,0,"今日剩余拜师次数：10");
         _timeTxt = createTextField(421,544,96,24,"center",18,16763904,"换一批");
         _loc2_ = 0;
         while(_loc2_ < itemNum)
         {
            _loc1_ = new Item();
            _loc1_.x = 53;
            _loc1_.y = 142 + _loc2_ * 38;
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         timeText = new TimeText("TJTeacherView",_timeTxt,10,"换一批");
         checkTime();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         curItem = param1.currentTarget as Item;
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function updateNum() : void
      {
         numTxt.text = "今日剩余拜师次数：" + (int(10 - dayNum));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:Array = param1.list as Array;
         _loc4_ = 0;
         while(_loc4_ < itemNum)
         {
            _loc2_ = items[_loc4_];
            _loc2_.visible = false;
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = items[_loc4_];
            _loc2_.visible = true;
            _loc2_.setData(_loc3_[_loc4_]);
            _loc4_++;
         }
         dayNum = param1.dayNum;
         updateNum();
      }
      
      public function updateBsNum() : void
      {
         dayNum = dayNum + 1;
         updateNum();
         if(curItem)
         {
            curItem.setBtnYsq();
         }
      }
      
      public function get downTime() : int
      {
         return timeText.downTime;
      }
      
      private function checkTime() : void
      {
         timeText.checkTime();
      }
      
      public function setTime() : void
      {
         timeText.setTime();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < itemNum)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.proxys.RequestProxy;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.utils.MenuManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var devLocal_name:TextField;
   
   private var level:TextField;
   
   private var power:TextField;
   
   private var note:TextField;
   
   private var btnTxt:TextField;
   
   private var btnMc:McButton;
   
   private var uid:Number;
   
   private var data:Object;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("xttj_item");
      this.addChild(mainPanel);
      devLocal_name = createTextField(0,7,171,25,"center",18,16763904);
      level = createTextField(177,7,44,25,"center",18);
      power = createTextField(228,7,81,25,"center",18);
      note = createTextField(316,7,390,25,"center",18);
      btnTxt = createTextField(4,4,53,20,"center",14,16776960,true,0,"拜师");
      btnMc = createMcButton(null,null,"btn_mc");
      btnMc.buttonmc.x = 745;
      btnMc.buttonmc.y = 7;
      btnMc.buttonmc.addChild(btnTxt);
      btnMc.buttonmc.txt = btnTxt;
      this.addChild(btnMc.buttonmc);
      note.selectable = note.mouseEnabled = true;
      note.addEventListener("click",onClickText);
   }
   
   private function onClickText(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var message:String = data.uid + "\n" + "收徒宣言" + "\n" + data.name + "\n" + data.masterDesc;
      var report:Object = {"message":message};
      MenuManager.getIns().lookPersonMenu(this,["举报"]);
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            var _loc2_:RequestProxy = new RequestProxy();
            _loc2_.openModule("reportMessage",{
               "type":2,
               "data":report
            });
         };
      })();
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      uid = param1.uid;
      devLocal_name.text = param1.name;
      level.text = param1.level;
      power.text = param1.atkPoint;
      note.text = param1.masterDesc;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"targetId":uid});
   }
   
   public function setBtnYsq() : void
   {
      btnMc.buttonmc.txt.text = "已申请";
      btnMc.removeEvent();
      btnMc.isButtonModel = false;
      btnMc.newRemoveEventListener("event-down",onMoonHandler);
   }
   
   override public function dispose() : void
   {
      btnMc.removeEvent();
      btnMc.newRemoveEventListener("event-down",onMoonHandler);
      btnMc.removeFromParent(true);
      btnMc = null;
      devLocal_name = null;
      level = null;
      power = null;
      note = null;
   }
}
