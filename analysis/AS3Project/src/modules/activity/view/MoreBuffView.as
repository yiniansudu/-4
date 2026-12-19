package modules.activity.view
{
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ActivityVo;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MoreBuffView extends ActivityChildView
   {
      
      private var mcBtn:McButton;
      
      private var animation:MovieClip;
      
      public function MoreBuffView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("more_buff");
         container = mainPanel["container"];
         this.addChild(mainPanel);
         mcBtn = createMcButton("btn_lqlb");
         if(mainPanel.hasOwnProperty("animation"))
         {
            animation = mainPanel.animation;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = {
            "cdkey":"",
            "pNum":1,
            "activeId":vo.id,
            "type":vo.type
         };
         this.newDispatchEvent("ACCEPT_REWARD",_loc2_);
      }
      
      public function playAni() : void
      {
         playAnimation("s2","play");
      }
      
      override public function setData(param1:Object) : void
      {
         vo = ActivityVo(param1);
         update();
         url = vo.picture;
         startLoadIcon();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:Array = CommonConfig.moreBuffActivityId.split(";");
         var _loc2_:Array = UserModelManager.getIns().getCurretPlayerInfo().giftList;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               if(_loc2_[_loc1_] == _loc4_[_loc3_] && vo.id == _loc4_[_loc3_])
               {
                  imageIsGray(mcBtn.buttonmc,true);
                  mcBtn.removeEvent();
                  mcBtn.isButtonModel = false;
               }
               _loc1_++;
            }
            _loc3_++;
         }
      }
      
      private function playAnimation(param1:String, param2:String) : void
      {
         if(animation)
         {
            if(param2 == "play")
            {
               animation.gotoAndPlay(param1);
            }
            else
            {
               animation.gotoAndStop(param1);
            }
         }
      }
      
      override public function dispose() : void
      {
         mcBtn.removeEvent();
         mcBtn.isButtonModel = false;
         mcBtn.newRemoveEventListener("event-down",onMoonHandler);
         super.dispose();
      }
   }
}

