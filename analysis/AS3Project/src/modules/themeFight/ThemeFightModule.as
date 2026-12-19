package modules.themeFight
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.DungeonThemeListVo;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class ThemeFightModule extends ModuleBasic
   {
      
      private var total:int = 4;
      
      private var items:Array = [];
      
      private var datas:Array;
      
      private var currVo:DungeonThemeListVo;
      
      private var txtRemain:TextField;
      
      private var dungeonIds:Array;
      
      public function ThemeFightModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "themeFight";
         mainContent = getMovieClip("mainPanel");
         this.addChild(mainContent);
         txtRemain = CreateComponent.createTextField(329,515,266,25,"center",18,16777062);
         this.addChild(txtRemain);
         getBtn("btn_help").addEventListener("mouseOver",onTips);
         this.createButtonTime();
      }
      
      protected function createButtonTime() : void
      {
         if(Unify.isWeek567)
         {
            CreateComponent.createMcButtonTime(206,60,this,Unify.openTimeBoat);
         }
      }
      
      protected function onTips(param1:MouseEvent) : void
      {
         var _loc2_:String = TipsManager.white(ItemVoManager.getIns().getTipsContentById(136));
         TipsManager.getIns().showSimple(_loc2_,getBtn("btn_help"));
      }
      
      public function setData(param1:Object) : void
      {
         currVo = param1 as DungeonThemeListVo;
         createItem();
         updateNum();
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:int = 0;
         dungeonIds = currVo.dungeonAll.split(";");
         _loc3_ = 0;
         while(_loc3_ < total)
         {
            _loc2_ = new Item();
            _loc1_ = _loc3_;
            _loc2_.setData({
               "vo":currVo,
               "index":_loc1_
            });
            _loc2_.newAddEventListener("event-click",onClick);
            this.addChild(_loc2_);
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,total,5,0,70,113);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      public function updateNum() : void
      {
         var _loc5_:int = 0;
         var _loc4_:LevelConfigVO = null;
         var _loc3_:Item = null;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(dungeonIds[0]);
         var _loc1_:int = _loc2_.dailyCountMax;
         _loc5_ = 0;
         while(_loc5_ < dungeonIds.length)
         {
            _loc4_ = LevelModelManager.getIns().getLevelByID(dungeonIds[_loc5_]);
            _loc1_ -= _loc4_.dailyCount;
            _loc5_++;
         }
         _loc1_ = _loc1_ <= 0 ? 0 : _loc1_;
         txtRemain.text = "今日可挑战次数:" + _loc1_;
         if(_loc1_ == 0)
         {
            txtRemain.appendText("  （花费" + CommonConfig.themeAgainPointTicket + "点券可再次挑战）");
         }
         _loc5_ = 0;
         while(_loc5_ < total)
         {
            _loc3_ = items[_loc5_];
            _loc3_.setAgain(_loc1_ == 0 ? 1 : 0);
            _loc5_++;
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         getBtn("btn_help").removeEventListener("mouseOver",onTips);
         super.destroy();
      }
   }
}

import flash.display.MovieClip;
import models.configs.CommonConfig;
import models.vo.DungeonThemeVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var propMessage:PropMessage;
   
   private var star:MovieClip;
   
   private var mcBtn:McMoreButton;
   
   private var dungeon:int;
   
   private var iconLoad:IconLoad;
   
   public function Item()
   {
      super();
      this.moduleName = "themeFight";
      mainPanel = getMovieClip("item");
      this.addChild(mainPanel);
      star = mainPanel["star"];
      star.stop();
      mcBtn = createMcMoreButton("btn_fight");
      propMessage = createPropBodyMessage(8,256,3,3,5);
      this.addChild(propMessage);
      iconLoad = new IconLoad();
      mainPanel["container"].addChild(iconLoad);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:int = mcBtn.currentPage == 0 ? 0 : CommonConfig.themeAgainPointTicket;
      this.newDispatchEvent("event-click",{
         "copyId":dungeon,
         "YB":_loc2_
      });
   }
   
   public function setAgain(param1:int = 0) : void
   {
      mcBtn.currentPage = param1;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc10_:int = 0;
      var _loc4_:ItemVo = null;
      var _loc12_:PropBody = null;
      var _loc11_:DungeonThemeVo = param1.vo;
      var _loc2_:int = int(param1.index);
      var _loc13_:Array = _loc11_.dungeon.split(";");
      var _loc14_:Array = _loc11_.dungeonLevel.split(";");
      var _loc15_:Array = _loc11_.icon.split(";");
      var _loc6_:Array = _loc11_.rewardId.split(";");
      var _loc16_:Array = _loc11_.isLock.split(";");
      star.gotoAndStop(_loc14_[_loc2_]);
      dungeon = _loc13_[_loc2_];
      var _loc17_:int = int(_loc16_[_loc2_]);
      this.getMc("lock").visible = _loc17_;
      var _loc7_:String = Unify.tip([197,196][_loc17_]);
      this.createTitleText(7,367,183,_loc7_,0,"center",14,16238336);
      var _loc8_:String = _loc15_[_loc2_];
      iconLoad.type = "themeFight";
      iconLoad.load(_loc8_);
      var _loc9_:int = int(_loc6_[_loc2_]);
      var _loc3_:RewardVo = ItemVoManager.getIns().getRewardById(_loc9_);
      var _loc5_:int = int(_loc3_.itemIds.length);
      Unify.hide(propMessage.array);
      _loc10_ = 0;
      while(_loc10_ < _loc5_)
      {
         _loc4_ = new ItemVo();
         _loc4_.setItemIdNum(_loc3_.itemIds[_loc10_],0);
         _loc12_ = propMessage.propBodys[_loc10_];
         _loc12_.addPropByItemVo(_loc4_);
         _loc12_.visible = true;
         _loc10_++;
      }
      addPropBodyEvent(propMessage);
      if(_loc5_ == 1)
      {
         propMessage.propBodys[0].x += 65;
      }
   }
}
