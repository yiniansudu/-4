package modules.teacherStudent.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.Unify;
   import modules.utils.time.TimeText;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class SHStudentView extends BasicView implements IData
   {
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      private var itemNum:int = 10;
      
      private var numberBar:McNextPrevNumBar;
      
      private var page:int = 0;
      
      private var list:Array;
      
      private var _timeTxt:TextField;
      
      private var timeText:TimeText;
      
      public function SHStudentView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "teacherStudent";
         mainPanel = getMovieClip("tdsh_panel");
         this.addChild(mainPanel);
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
         _timeTxt = createTextField(775,59,92,24,"center",18,16776960);
         timeText = new TimeText("SHStudentView",_timeTxt,10,"刷新");
         checkTime();
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         page = numberBar.getCurrentPaget() - 1;
         update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = Unify.getPartArray(page,itemNum,list);
         _loc3_ = 0;
         while(_loc3_ < itemNum)
         {
            _loc2_ = items[_loc3_];
            _loc2_.visible = false;
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.visible = true;
            _loc2_.setData(_loc1_[_loc3_]);
            _loc3_++;
         }
         if(list.length == 0)
         {
            removeNumberBar();
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function removeNumberBar() : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar = null;
         }
      }
      
      public function setData(param1:Object) : void
      {
         list = param1 as Array;
         removeNumberBar();
         var _loc2_:int = Math.ceil(list.length / itemNum);
         if(_loc2_ > 1)
         {
            numberBar = new McNextPrevNumBar();
            numberBar.newAddEventListener("change",onNumTabBarHandler);
            numberBar.setData(_loc2_);
            numberBar.createPageBar(440,540);
            this.addChild(numberBar);
         }
         else
         {
            update();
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
   
   private var btnJS:McButton;
   
   private var btnJJ:McButton;
   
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
      btnJS = getMcButton(705,7,"收徒");
      btnJJ = getMcButton(770,7,"拒绝");
      note.selectable = note.mouseEnabled = true;
      note.addEventListener("click",onClickText);
   }
   
   private function onClickText(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var message:String = data.uid + "\n" + "拜师宣言" + "\n" + data.name + "\n" + data.prenticeDesc;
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
   
   private function getMcButton(param1:int, param2:int, param3:String) : McButton
   {
      var _loc4_:McButton = createMcButton(null,null,"btn_mc");
      var _loc5_:TextField = createTextField(4,4,53,20,"center",14,16776960,true,0,param3);
      _loc4_.buttonmc.x = param1;
      _loc4_.buttonmc.y = param2;
      _loc4_.buttonmc.addChild(_loc5_);
      _loc4_.buttonmc.txt = _loc5_;
      this.addChild(_loc4_.buttonmc);
      return _loc4_;
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      uid = param1.uid;
      devLocal_name.text = param1.name;
      level.text = param1.level;
      power.text = param1.atkPoint;
      note.text = param1.prenticeDesc;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:McButton = param1.currentTarget as McButton;
      if(_loc2_ == btnJS)
      {
         this.newDispatchEvent("event-click",{
            "targetId":uid,
            "isAgree":true
         });
      }
      else
      {
         this.newDispatchEvent("event-click",{
            "targetId":uid,
            "isAgree":false
         });
      }
   }
   
   override public function dispose() : void
   {
      btnJS.removeEvent();
      btnJS.newRemoveEventListener("event-down",onMoonHandler);
      btnJS.removeFromParent(true);
      btnJJ.removeEvent();
      btnJJ.newRemoveEventListener("event-down",onMoonHandler);
      btnJJ.removeFromParent(true);
      btnJS = null;
      btnJJ = null;
      devLocal_name = null;
      level = null;
      power = null;
      note = null;
   }
}
