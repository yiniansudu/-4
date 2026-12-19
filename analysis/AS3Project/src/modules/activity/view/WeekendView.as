package modules.activity.view
{
   import models.vo.module.ActivityVo;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class WeekendView extends ActivityChildView
   {
      
      public var devWeekendVo:ActivityVo;
      
      public function WeekendView()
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
         var _loc1_:McButton = this.createMcButton(null,null,"btn_get");
         _loc1_.buttonmc.x = 228;
         _loc1_.buttonmc.y = 416;
         this.addChild(_loc1_.buttonmc);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = {
            "cdkey":"",
            "pNum":1,
            "activeId":devWeekendVo.id,
            "type":devWeekendVo.type
         };
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      override public function setData(param1:Object) : void
      {
         devWeekendVo = ActivityVo(param1);
         url = devWeekendVo.picture;
         startLoadIcon();
      }
      
      public function get data() : ActivityVo
      {
         return devWeekendVo;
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

