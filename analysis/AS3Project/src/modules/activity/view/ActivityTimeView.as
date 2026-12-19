package modules.activity.view
{
   import models.vo.module.ActivityVo;
   import org.moon.event.MoonEvent;
   
   public class ActivityTimeView extends ActivityChildView
   {
      
      public static const TOPUP_RETURN_CZ:String = "TOPUP_RETURN_CZ";
      
      public static const TOPUP_RETURN_XQ:String = "TOPUP_RETURN_XQ";
      
      private var timeView:TimeView;
      
      public function ActivityTimeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("bg_activity");
         container = mainPanel["container"];
         this.addChild(mainPanel);
         updateView();
      }
      
      private function updateView() : void
      {
         timeView = new TopUpReturn();
         this.addChild(timeView);
         timeView.newAddEventListener("TOPUP_RETURN_CZ",onClick);
         timeView.newAddEventListener("TOPUP_RETURN_XQ",onClick);
      }
      
      override public function setData(param1:Object) : void
      {
         vo = ActivityVo(param1);
         url = vo.picture;
         startLoadIcon();
      }
      
      public function updateData(param1:Object) : void
      {
         timeView.updateData(param1);
      }
      
      public function get data() : ActivityVo
      {
         return vo;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;

class TimeView extends BasicView
{
   
   protected var txt1:TextField;
   
   protected var txt2:TextField;
   
   public function TimeView()
   {
      super();
   }
   
   public function updateData(param1:Object) : void
   {
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      checkName(_loc2_.name);
   }
   
   protected function checkName(param1:*) : void
   {
   }
}

class TopUpReturn extends TimeView
{
   
   public function TopUpReturn()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "activity";
      mainPanel = getMovieClip("topup_return");
      this.addChild(mainPanel);
      txt1 = CreateComponent.createTextField(375,360,172,25,"left",18,16777011);
      txt2 = CreateComponent.createTextField(375,385,172,25,"left",18,16777011);
      this.addChild(txt1);
      this.addChild(txt2);
      getBtn("btn_hdxq").addEventListener("click",onClick);
      getBtn("btn_ljcz").addEventListener("click",onClick);
      getBtn("btn_ljcz").y = 365;
   }
   
   override protected function render() : void
   {
      updateData(null);
   }
   
   override public function updateData(param1:Object) : void
   {
      var _loc3_:int = UserModelManager.getIns().getCurretPlayerInfo().additionalGem;
      var _loc2_:Number = 0.25;
      txt1.htmlText = gethtml("已充值" + _loc3_ + "点券");
      txt2.htmlText = gethtml("已返利") + gethtml(String(int(_loc3_ * _loc2_)),25) + "</font>" + gethtml("点券");
   }
   
   private function gethtml(param1:String, param2:int = 18) : String
   {
      return "<font color=\'#FFFF33\' size=\'" + param2 + "\'>" + param1 + "</font>";
   }
   
   override protected function checkName(param1:*) : void
   {
      if(param1 == "btn_hdxq")
      {
         this.newDispatchEvent("TOPUP_RETURN_XQ");
      }
      else
      {
         this.newDispatchEvent("TOPUP_RETURN_CZ");
      }
   }
}
