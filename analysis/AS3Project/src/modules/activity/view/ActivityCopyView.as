package modules.activity.view
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.LoadAction;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropList;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ActivityCopyView extends BasicView
   {
      
      protected var btnfrfb:McButton;
      
      protected var vo:ActivityVo;
      
      protected var icon:Bitmap;
      
      protected var url:String;
      
      protected var text:TextField;
      
      protected var container:MovieClip;
      
      protected var overTimeTxt:TextField;
      
      protected var loadAction:LoadAction;
      
      protected var activityObj:Object;
      
      public var copyId:int = 0;
      
      public function ActivityCopyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("copy_activity");
      }
      
      override protected function render() : void
      {
         if(container == null)
         {
            container = mainPanel["container"];
            this.addChild(mainPanel);
            btnfrfb = new McButton();
            btnfrfb.buttonmc = mainPanel["btn_jrfb"];
            btnfrfb.isButtonModel = true;
            btnfrfb.addEvent();
            btnfrfb.newAddEventListener("event-up",onMouseUp);
            text = CreateComponent.createTextField(241,310,240,30,"left",20,16776960);
            mainPanel.addChild(text);
         }
      }
      
      protected function onMouseUp(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(_loc2_ == btnfrfb)
         {
            if(vo.dungeonId == 2052)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum < 4)
               {
                  CreateComponent.createAutoWarnBar("",3,112);
                  return;
               }
            }
            this.newDispatchEvent("GOTO_COPY",copyId > 0 ? copyId : vo.dungeonId);
         }
      }
      
      public function updateActivity() : void
      {
         this.setData(activityObj);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:LevelConfigVO = null;
         var _loc2_:int = 0;
         activityObj = param1;
         vo = ActivityVo(param1);
         copyId = vo.dungeonId;
         if(vo.type == 3)
         {
            mainPanel.visible = true;
            url = vo.picture;
            text.text = "";
            removeIcon();
            if(PropList.dataActivity[url] == null)
            {
               icon = MaterialManager.getIns().getBitmap("load_prop_icon");
               icon.x = 529 - icon.width >> 1;
               icon.y = 397 - icon.height >> 1;
               container.addChild(icon);
               loadAction = new LoadAction(icon);
               AssetManager.getIns().loadAsset(AssetsURL.getActivity(url),"pic",onComplete);
            }
            else
            {
               addIcon();
            }
            _loc3_ = LevelModelManager.getIns().getLevelByID(vo.dungeonId);
            _loc2_ = _loc3_.dailyCountMax - _loc3_.dailyCount;
            text.text = "今日可挑战次数:" + _loc2_;
            if(vo.underTime != "-1")
            {
               overTimeTxt = CreateComponent.createTextField(241,340,240,30,"left",20,16776960);
               mainPanel.addChild(overTimeTxt);
               overTimeTxt.text = "活动结束时间:" + vo.underTime.split("-")[0];
            }
         }
      }
      
      protected function onComplete(... rest) : void
      {
         removeLoadAction();
         var _loc2_:AssetItem = rest[0];
         PropList.dataActivity[url] = _loc2_.bitmap;
         addIcon();
      }
      
      protected function removeIcon() : void
      {
         if(icon)
         {
            if(container && container.contains(icon))
            {
               container.removeChild(icon);
            }
            icon = null;
         }
      }
      
      protected function addIcon() : void
      {
         removeIcon();
         icon = PropList.getCloneActivity(url);
         if(container && icon)
         {
            container.addChild(icon);
         }
         addComplete();
      }
      
      protected function addComplete() : void
      {
      }
      
      public function removeLoadAction() : void
      {
         if(loadAction)
         {
            loadAction.stop();
            loadAction = null;
         }
      }
      
      public function get dataVo() : ActivityVo
      {
         return vo;
      }
      
      public function setParam(param1:Object) : void
      {
      }
      
      override public function dispose() : void
      {
         removeLoadAction();
         if(btnfrfb)
         {
            btnfrfb.removeEvent();
            btnfrfb.newRemoveEventListener("event-up",onMouseUp);
            btnfrfb.dispose();
         }
         if(container && container.numChildren > 0)
         {
            container.removeChildAt(0);
         }
         btnfrfb = null;
         vo = null;
         icon = null;
         text = null;
         container = null;
         overTimeTxt = null;
         super.dispose();
      }
   }
}

