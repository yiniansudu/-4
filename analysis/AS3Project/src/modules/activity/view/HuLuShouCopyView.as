package modules.activity.view
{
   import models.vo.module.ActivityVo;
   import modules.activity.model.ActivityModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HuLuShouCopyView extends ActivityCopyView
   {
      
      public var items:Vector.<ItemCopyView> = new Vector.<ItemCopyView>();
      
      public function HuLuShouCopyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("hulushou_copy_activity");
         this.addChild(mainPanel);
         this.createButtonTime();
      }
      
      protected function createButtonTime() : void
      {
         if(Unify.isWeek567)
         {
            CreateComponent.createMcButtonTime(648,82,this,Unify.openTimeBoat);
         }
      }
      
      override protected function render() : void
      {
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemCopyView = null;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = new ItemCopyView();
            _loc2_.x = 165 + (_loc2_.width + 5) * _loc4_;
            _loc2_.y = 133;
            _loc2_.setData(null);
            mainPanel.addChild(_loc2_);
            items.push(_loc2_);
            _loc4_++;
         }
         var _loc3_:Vector.<ActivityVo> = ActivityModelManager.getIns().getHuLuShouVos();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = items[_loc4_];
            _loc2_.setData(_loc3_[_loc4_]);
            _loc2_.newAddEventListener("GOTO_COPY",onSendMessage);
            _loc2_.newAddEventListener("COPY_UPGRADE",onSendMessage);
            _loc2_.newAddEventListener("COPY_DOWNGRADE",onSendMessage);
            _loc2_.newAddEventListener("AGAIN_FIGHT",onSendMessage);
            _loc4_++;
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function updateLevel(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemCopyView = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.copyId == param1.copyId)
            {
               _loc2_.updateLevel(param1.level);
            }
            _loc3_++;
         }
      }
      
      override public function updateActivity() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemCopyView = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.updateBtn();
            _loc2_++;
         }
      }
      
      public function get helpData() : Object
      {
         var _loc1_:int = items[0].avo.dungeonId;
         var _loc2_:String = items[0].avo.helpIcon;
         return {
            "copyId":_loc1_,
            "helpUrl":_loc2_
         };
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemCopyView = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("GOTO_COPY",onSendMessage);
            _loc1_.newRemoveEventListener("COPY_UPGRADE",onSendMessage);
            _loc1_.newRemoveEventListener("COPY_DOWNGRADE",onSendMessage);
            _loc1_.newRemoveEventListener("AGAIN_FIGHT",onSendMessage);
            _loc1_.removeFromParent(true);
            _loc2_++;
         }
         items.length = 0;
         items = null;
      }
   }
}

import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.text.TextField;
import models.configs.LevelConfigVO;
import models.managers.LevelModelManager;
import models.vo.module.ActivityVo;
import models.vo.module.DungeonDifficultyVo;
import models.vo.module.ItemVoManager;
import modules.activity.model.ActivityModelManager;
import modules.activity.view.ActivityCopyView;
import modules.utils.CreateComponent;
import modules.utils.LoadAction;
import modules.utils.MaterialManager;
import modules.utils.prop.PropList;
import org.moon.TipsManager;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class ItemCopyView extends ActivityCopyView
{
   
   protected var btnCopy:McButton;
   
   protected var btnLevelUp:McButton;
   
   protected var btnLevelDown:McButton;
   
   protected var btnZctz:McButton;
   
   public var avo:ActivityVo;
   
   protected var dvo:DungeonDifficultyVo;
   
   protected var level:int;
   
   protected var levelTxt:TextField;
   
   public function ItemCopyView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "activity";
      mainPanel = getMovieClip("ItemCopy");
      container = mainPanel["container"];
      levelTxt = CreateComponent.createTextField(21,53,111,25,"left",18);
      mainPanel.addChild(levelTxt);
      this.addChild(mainPanel);
      btnCopy = new McButton();
      btnCopy.buttonmc = mainPanel["btn_copy"];
      btnCopy.isButtonModel = true;
      btnCopy.addEvent();
      btnCopy.newAddEventListener("event-up",onMouseUp);
      btnLevelUp = new McButton();
      btnLevelUp.buttonmc = mainPanel["btn_up"];
      btnLevelUp.isButtonModel = true;
      btnLevelUp.addEvent();
      btnLevelUp.newAddEventListener("event-up",onMouseUp);
      btnLevelUp.newAddEventListener("event-over",onMouseUp);
      btnLevelDown = new McButton();
      btnLevelDown.buttonmc = mainPanel["btn_down"];
      btnLevelDown.isButtonModel = true;
      btnLevelDown.addEvent();
      btnLevelDown.newAddEventListener("event-up",onMouseUp);
      btnLevelDown.newAddEventListener("event-over",onMouseUp);
      btnZctz = new McButton();
      btnZctz.buttonmc = mainPanel["btn_zctz"];
      btnZctz.isButtonModel = true;
      btnZctz.addEvent();
      btnZctz.newAddEventListener("event-up",onMouseUp);
   }
   
   override protected function render() : void
   {
   }
   
   override protected function onMouseUp(param1:MoonEvent) : void
   {
      var warnBar:WarnBar;
      var str:String;
      var nLev:int;
      var name:String;
      var roleLev:String;
      var e:MoonEvent = param1;
      var btn:McButton = e.currentTarget as McButton;
      if(e.type == "event-up")
      {
         if(btn == btnCopy)
         {
            this.newDispatchEvent("GOTO_COPY",copyId);
         }
         else if(btn == btnLevelUp)
         {
            if(btn.buttonmc.filters.length == 0)
            {
               this.newDispatchEvent("COPY_UPGRADE",copyId);
            }
         }
         else if(btn == btnLevelDown)
         {
            if(btn.buttonmc.filters.length == 0)
            {
               warnBar = CreateComponent.createWarnBar("是否消耗10000灵魂下降难度？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function(param1:*):void
                  {
                     newDispatchEvent("COPY_DOWNGRADE",copyId);
                  };
               })());
            }
         }
         else
         {
            this.newDispatchEvent("AGAIN_FIGHT",{
               "copyId":copyId,
               "YB":avo.challengeAgainPointTicket
            });
         }
      }
      else
      {
         nLev = level + 1;
         if(dvo.id == 2003)
         {
            name = "掉宝率";
         }
         else if(dvo.id == 2020)
         {
            name = "灵魂";
         }
         else if(dvo.id == 2046)
         {
            name = "经验";
         }
         if(btn == btnLevelUp)
         {
            if(btn.buttonmc.filters && btn.buttonmc.filters.length > 0)
            {
               if(level < dvo.difficult.split(";").length)
               {
                  roleLev = dvo.roleLevel.split(";")[level];
                  str = "角色等级达到" + roleLev + "级可升至难度" + nLev + "，最高" + name + "加成提升。";
               }
               else
               {
                  str = "已经达到满级";
               }
            }
            else
            {
               str = "点击升至难度" + nLev + "，最高" + name + "加成提升。";
            }
         }
         else if(btn == btnLevelDown)
         {
            if(btn.buttonmc.filters && btn.buttonmc.filters.length > 0)
            {
               str = "当前等级已经不可以再下降。";
            }
            else
            {
               nLev = level - 1;
               str = "点击降至难度" + nLev + "，最高" + name + "加成下降。";
            }
         }
         TipsManager.getIns().showSimple(TipsManager.white(str),btn.buttonmc);
      }
   }
   
   public function updateBtn() : void
   {
      var _loc2_:Boolean = ActivityModelManager.getIns().isCanUpgrade(dvo,level);
      if(_loc2_ == false)
      {
         btnLevelUp.buttonIsEnabled(false);
         btnLevelUp.isButtonModel = true;
      }
      else
      {
         btnLevelUp.buttonIsEnabled(true);
      }
      if(level == 1)
      {
         btnLevelDown.buttonIsEnabled(false);
         btnLevelDown.isButtonModel = true;
      }
      else
      {
         btnLevelDown.buttonIsEnabled(true);
      }
      var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(avo.dungeonId);
      var _loc1_:int = _loc3_.dailyCountMax - _loc3_.dailyCount;
      _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
      if(_loc1_ <= 0)
      {
         btnZctz.buttonmc.visible = true;
         btnCopy.buttonmc.visible = false;
      }
      else
      {
         btnZctz.buttonmc.visible = false;
         btnCopy.buttonmc.visible = true;
      }
   }
   
   public function updateLevel(param1:int) : void
   {
      this.level = param1;
      levelTxt.text = "当前难度：" + String(param1);
      updateBtn();
   }
   
   override public function setData(param1:Object) : void
   {
      if(param1 == null)
      {
         btnCopy.buttonmc.visible = false;
         btnLevelUp.buttonmc.visible = false;
         btnLevelDown.buttonmc.visible = false;
         btnZctz.buttonmc.visible = false;
         return;
      }
      btnCopy.buttonmc.visible = true;
      btnLevelUp.buttonmc.visible = true;
      btnLevelDown.buttonmc.visible = true;
      avo = ActivityVo(param1);
      copyId = avo.dungeonId;
      dvo = ItemVoManager.getIns().getDungeonDifficultyVoById(copyId);
      url = avo.picture;
      levelTxt.text = "";
      removeIcon();
      if(PropList.dataActivity[url] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         icon.x = 200 - icon.width >> 1;
         icon.y = 330 - icon.height >> 1;
         container.addChild(icon);
         loadAction = new LoadAction(icon);
         AssetManager.getIns().loadAsset(AssetsURL.getActivity(url),"pic",onComplete);
      }
      else
      {
         addIcon();
      }
      var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(copyId);
      updateLevel(_loc2_.level);
   }
   
   override public function dispose() : void
   {
      if(btnCopy)
      {
         btnCopy.removeEvent();
         btnCopy.newRemoveEventListener("event-up",onMouseUp);
         btnCopy.dispose();
         btnLevelUp.removeEvent();
         btnLevelUp.newRemoveEventListener("event-over",onMouseUp);
         btnLevelUp.newRemoveEventListener("event-up",onMouseUp);
         btnLevelUp.dispose();
         btnLevelDown.removeEvent();
         btnLevelDown.newRemoveEventListener("event-over",onMouseUp);
         btnLevelDown.newRemoveEventListener("event-up",onMouseUp);
         btnLevelDown.dispose();
      }
      btnCopy = null;
      avo = null;
      icon = null;
      levelTxt = null;
      container = null;
      overTimeTxt = null;
      super.dispose();
   }
}
