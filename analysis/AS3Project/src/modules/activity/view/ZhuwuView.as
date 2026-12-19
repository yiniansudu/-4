package modules.activity.view
{
   import flash.display.MovieClip;
   import models.configs.LevelConfigVO;
   import models.managers.EveryWeekManager;
   import models.managers.LevelModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.DungeonTreasureVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class ZhuwuView extends EveryDayCopyView
   {
      
      private var tabMcBar:McTabBar;
      
      private var ids:Array = [37,154,314,1081];
      
      private var mcBtn:McButton;
      
      private var dt:DungeonTreasureVo;
      
      public function ZhuwuView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         overrideRender();
         createTarBar();
         offsetX();
      }
      
      protected function overrideRender() : void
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
         this.createButtonTime(640,90);
      }
      
      private function offsetX() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 30;
         mainPanel["btn_zctz"].x += _loc1_;
         mainPanel["btn_zdfb"].x += _loc1_;
         mainPanel["btn_jrfb"].x += _loc1_;
         text.x += _loc1_;
         container.x += _loc1_;
         _loc2_ = 0;
         while(_loc2_ < propNum)
         {
            propMessage.propBodys[_loc2_].x += _loc1_;
            _loc2_++;
         }
      }
      
      private function createTarBar() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         mcBtn = this.createMcButton(null,null,"btn_add");
         mcBtn.buttonmc.visible = false;
         var _loc2_:MovieClip = mcBtn.buttonmc;
         _loc2_.x = 500;
         _loc2_.y = 370;
         mainPanel.addChild(_loc2_);
         tabMcBar = new McTabBar();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = getMovieClip("btn_zw_" + _loc3_);
            _loc2_.x = 136;
            _loc2_.y = 30 + 90 * _loc3_;
            mainPanel.addChild(_loc2_);
            _loc1_ = new McButton();
            _loc1_.buttonmc = _loc2_;
            tabMcBar.addMcItem(_loc1_);
            _loc3_++;
         }
         tabMcBar.newAddEventListener("change",onTabbarChange);
         tabMcBar.tabbarIndex = 0;
         checkBtn();
      }
      
      private function checkBtn() : void
      {
         var _loc2_:ActivityVo = ItemVoManager.getIns().getActivityById(ids[ids.length - 1]);
         var _loc1_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc2_.dungeonId);
         dt = Unify.vo(_loc2_.dungeonId,"DungeonTreasure.xml");
         tabMcBar.mcButtons[3].visible = false;
         if(Unify.p1Level >= dt.roleLevel && ItemVoManager.getIns().levelIsPassById(dt.openDungeonId))
         {
            tabMcBar.mcButtons[3].visible = true;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var proxy:RequestProxy = new RequestProxy();
         proxy.againSure(0,Unify.tip(382,dt.challengeAgainPointTicket)).backFunction = function():void
         {
            proxy.sendMessageSPW("scene.copyHandler.buyDungeonTreasureCount",callBallBuy,{"id":dt.id});
         };
      }
      
      protected function callBallBuy(param1:Object) : void
      {
         trace(param1);
         this.alert(0,"购买成功");
         Unify.currPlayer.pointTicket = param1.gem;
         EveryWeekManager.getIns().initData(param1);
         updateNum();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:int = tabMcBar.tabbarIndex;
         var _loc2_:int = int(ids[_loc3_]);
         if(_loc2_ == -1)
         {
            CreateComponent.createAutoWarnBar("暂未开放");
            return;
         }
         text.y -= txtY;
         setData(_loc2_);
      }
      
      override protected function addComplete() : void
      {
         this.removeCover();
      }
      
      override public function setData(param1:Object) : void
      {
         this.addCover(5);
         this.removeLoadAction();
         super.setData(param1);
         mcBtn.buttonmc.visible = false;
         btnfrfb.buttonIsEnabled(true);
         if(isWeek)
         {
            updateNum();
            copyId = dt.dungeonId;
         }
      }
      
      protected function updateNum() : void
      {
         var _loc1_:int = 0;
         _loc1_ = dt.resetNum - EveryWeekManager.getIns().getDtNum(dt.id);
         _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
         text.text = dt.tip.replace("num",_loc1_);
         btnfrfb.buttonmc.visible = true;
         mainPanel.btn_zctz.visible = false;
         btnfrfb.buttonIsEnabled(_loc1_ > 0);
         mcBtn.buttonmc.visible = _loc1_ == 0;
      }
      
      public function get isWeek() : Boolean
      {
         return vo.id == ids[3];
      }
      
      override protected function onMouseUp(param1:MoonEvent) : void
      {
         if(isWeek)
         {
            if(Unify.currPlayer.itemsBag.hasEmptyNum < dt.emptyBagNum)
            {
               this.alert(0,Unify.tip(383,dt.emptyBagNum));
               return;
            }
         }
         super.onMouseUp(param1);
      }
   }
}

