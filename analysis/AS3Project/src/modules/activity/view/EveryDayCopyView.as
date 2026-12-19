package modules.activity.view
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.LoadAction;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropList;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McRLPageBar;
   
   public class EveryDayCopyView extends ActivityCopyView
   {
      
      protected var propMessage:PropMessage;
      
      protected var propNum:int = 5;
      
      protected var mcNumberBar:McRLPageBar;
      
      protected var txtY:int = 60;
      
      protected var mcBtnNew:McButton;
      
      public var pointTicket:int = 0;
      
      public function EveryDayCopyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("everyday_copy_activity");
         createPropMessage();
      }
      
      protected function createPropMessage() : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body_black"),propNum,6,6,7);
         mainPanel.addChild(propMessage);
         propMessage.x = 227;
         propMessage.y = 306;
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:String = null;
         activityObj = param1;
         vo = ItemVoManager.getIns().getActivityById(int(param1));
         copyId = vo.dungeonId;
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
         var _loc5_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo.dungeonId);
         var _loc2_:int = _loc5_.dailyCountMax - _loc5_.dailyCount;
         _loc2_ = _loc2_ > 0 ? _loc2_ : 0;
         text.text = "今日可挑战次数:" + _loc2_;
         text.y += txtY;
         mainPanel.btn_zctz.visible = false;
         mainPanel.btn_zdfb.visible = false;
         mainPanel.btn_jrfb.y = mainPanel.btn_zctz.y;
         if(vo.id == 4)
         {
            pointTicket = CommonConfig.bingchuanPointTicket;
         }
         else if(vo.id == 8)
         {
            pointTicket = CommonConfig.diyuPointTicket;
            mainPanel.btn_zdfb.visible = true;
         }
         else if(vo.id == 24)
         {
            pointTicket = CommonConfig.qixiPointTicket;
         }
         else
         {
            pointTicket = vo.challengeAgainPointTicket;
         }
         btnfrfb.buttonmc.visible = true;
         if(_loc2_ <= 0)
         {
            btnfrfb.buttonmc.visible = false;
            mainPanel.btn_zctz.visible = true;
            text.appendText(" 可花费" + pointTicket + "点券再次挑战");
         }
         setProp();
         if(vo.type == 9)
         {
            text.text = "可前往普通商店或者商城购买捕抓宠物的道具葫芦";
            btnfrfb.buttonmc.visible = true;
            mainPanel.btn_zctz.visible = false;
            mcBtnNew = createMcButton(null,null,"drop_info");
            _loc3_ = mcBtnNew.buttonmc;
            _loc3_.x = 248;
            _loc3_.y = 300;
            this.addChild(_loc3_);
            mcBtnNew.newAddEventListener("event-over",onMoonHandler);
         }
         if(vo.id == 120)
         {
            mcBtnNew = createMcButton(null,null,"btn_hdsd");
            mcBtnNew.data = "btn_hdsd";
            _loc3_ = mcBtnNew.buttonmc;
            _loc3_.x = 439;
            _loc3_.y = 390;
            this.addChild(_loc3_);
            mcBtnNew.newAddEventListener("event-click",onMoonHandler);
         }
         if(vo.type == 3)
         {
            if(vo.underTime != "-1")
            {
               overTimeTxt = CreateComponent.createTextField(241,340,240,30,"left",20,16776960);
            }
         }
         if(vo.id == 248)
         {
            if(vo.underTime != "-1")
            {
               overTimeTxt = CreateComponent.createTextField(241,270,240,30,"left",20,16776960);
            }
         }
         if(vo.id == 473 || vo.id == 167)
         {
            overTimeTxt = CreateComponent.createTextField(227,250,240,30,"left",20,16776960);
         }
         if(vo.id == 260 || vo.id == 261)
         {
            overTimeTxt = CreateComponent.createTextField(227,270,240,30,"left",20,16776960);
         }
         if(overTimeTxt)
         {
            mainPanel.addChild(overTimeTxt);
            _loc4_ = vo.underTime.split("-")[0];
            _loc4_ = Unify.getReplaces(_loc4_,["年","月"],"/") + "日";
            overTimeTxt.text = "活动截止时间:" + _loc4_;
         }
         if(vo.id == 8 || vo.id == 53)
         {
            text.y = 370;
            this.createButtonTime(640,92);
         }
      }
      
      protected function createButtonTime(param1:int, param2:int) : void
      {
         if(Unify.isWeek567)
         {
            CreateComponent.createMcButtonTime(param1,param2,this,Unify.openTimeBoat);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(param1.type == "event-over")
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(105);
            _loc2_ = TipsManager.line(TipsManager.white(_loc2_),3);
            TipsManager.getIns().showSimple(_loc2_,mcBtnNew.buttonmc);
         }
         else if(mcBtnNew.data == "btn_hdsd")
         {
            this.newDispatchEvent("OPEN_HDSD");
         }
      }
      
      protected function setProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         _loc4_ = 0;
         while(_loc4_ < propNum)
         {
            propMessage.propBodys[_loc4_].visible = false;
            _loc4_++;
         }
         if(vo.itemId == "-1")
         {
            return;
         }
         var _loc2_:Array = vo.itemId.split(";");
         var _loc3_:int = _loc2_.length > propNum ? propNum : _loc2_.length;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.visible = true;
            _loc1_.addEvent();
            _loc1_.newAddEventListener("mouseOver",onMouseEvent);
            _loc1_.addProp(new Prop(int(_loc2_[_loc4_])),5,5);
            _loc4_++;
         }
         if(_loc2_.length > propNum)
         {
            mcNumberBar = getMcNumberBar(Math.ceil(_loc2_.length / propNum));
         }
         else if(mcNumberBar)
         {
            mcNumberBar.removeButtonmc();
            mcNumberBar.removeFromParent(true);
            mcNumberBar = null;
         }
      }
      
      protected function getMcNumberBar(param1:int) : McRLPageBar
      {
         var _loc4_:McRLPageBar = new McRLPageBar();
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = getMovieClip("btn_right");
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = getMovieClip("btn_left");
         mainPanel.addChild(_loc3_.buttonmc);
         mainPanel.addChild(_loc2_.buttonmc);
         _loc3_.buttonmc.x = 200;
         _loc3_.buttonmc.y = 320;
         _loc2_.buttonmc.x = 560;
         _loc2_.buttonmc.y = 320;
         _loc4_.addMcItem(_loc3_,"remove");
         _loc4_.addMcItem(_loc2_,"add");
         _loc4_.maxValue = 8;
         _loc4_.totalPage = param1;
         _loc4_.initBtnRight();
         _loc4_.newAddEventListener("chage",onRLpageBar);
         return _loc4_;
      }
      
      protected function onRLpageBar(param1:MoonEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:PropBody = null;
         _loc6_ = 0;
         while(_loc6_ < propNum)
         {
            propMessage.propBodys[_loc6_].visible = false;
            _loc6_++;
         }
         var _loc4_:Array = vo.itemId.split(";");
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < propNum)
         {
            _loc2_ = _loc6_ + (mcNumberBar.currentPage - 1) * propNum;
            if(_loc2_ < _loc4_.length)
            {
               _loc5_.push(_loc4_[_loc2_]);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc3_.visible = true;
            _loc3_.addProp(new Prop(int(_loc5_[_loc6_])),5,5);
            _loc6_++;
         }
      }
      
      protected function onMouseEvent(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         if(propMessage)
         {
            _loc1_ = 0;
            while(_loc1_ < propNum)
            {
               propMessage.propBodys[_loc1_].visible = false;
               propMessage.propBodys[_loc1_].removeEvent();
               propMessage.propBodys[_loc1_].newRemoveEventListener("mouseMove",onMouseEvent);
               _loc1_++;
            }
            propMessage.removePropAll();
            propMessage = null;
         }
         if(mcBtnNew)
         {
            mcBtnNew.removeEvent();
            mcBtnNew.newRemoveEventListener("event-down",onMoonHandler);
            mcBtnNew.newRemoveEventListener("event-over",onMoonHandler);
            mcBtnNew.dispose();
            mcBtnNew = null;
         }
         super.dispose();
      }
   }
}

