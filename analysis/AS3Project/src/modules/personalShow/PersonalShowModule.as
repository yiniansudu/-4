package modules.personalShow
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.personalShow.model.PSDataManager;
   import modules.personalShow.view.PSBasicView;
   import modules.personalShow.view.PSFaBaoView;
   import modules.personalShow.view.PSFashionView;
   import modules.personalShow.view.PSHorseView;
   import modules.personalShow.view.PSPetView;
   import modules.personalShow.view.PSTitleView;
   import modules.personalShow.view.PSWingView;
   import modules.utils.Unify;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class PersonalShowModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var container:Sprite;
      
      private var views:Array = [];
      
      private var txtLike:TextField;
      
      private var toggle:MovieClip;
      
      public var uid:Number;
      
      public function PersonalShowModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         mainPanel = addMovieClip("main_panel");
         super.render();
         var _loc1_:Array = [];
         views.push(new PSTitleView());
         views.push(new PSWingView());
         views.push(new PSFaBaoView());
         views.push(new PSPetView());
         views.push(new PSHorseView());
         views.push(new PSFashionView());
         _loc2_ = 0;
         while(_loc2_ < views.length)
         {
            _loc1_.push(views[_loc2_].name);
            _loc2_++;
         }
         this.tabbar = this.devLocal_getMcTabBar(_loc1_);
         this.container = new Sprite();
         this.addChild(this.container);
         this.txtLike = this.createTitleText(147,502,110,"0",0,"left",18,0);
         this.help = new BasicHelp(this.mainPanel);
         this.help.setHelpTipId(447);
         toggle = this.getMc("toggle");
         toggle.buttonMode = true;
         toggle.addEventListener("click",onToggle);
      }
      
      protected function onToggle(param1:MouseEvent) : void
      {
         toggle.gotoAndStop(3 - toggle.currentFrame);
         var _loc2_:int = this.tabbar.tabbarIndex;
         var _loc3_:Array = PSDataManager.getIns().hideList;
         var _loc4_:int = _loc3_.indexOf(_loc2_);
         if(toggle.currentFrame == 2)
         {
            if(_loc4_ == -1)
            {
               _loc3_.push(_loc2_);
            }
         }
         else if(_loc4_ >= 0)
         {
            _loc3_.splice(_loc4_,1);
         }
         PSDataManager.getIns().hideList = _loc3_;
         this.newDispatchEvent("change",{"hideList":_loc3_});
      }
      
      protected function devLocal_getMcTabBar(param1:Array, param2:MovieClip = null) : McTabBar
      {
         var _loc8_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc7_:TextField = null;
         var _loc3_:McButton = null;
         var _loc6_:McTabBar = new McTabBar();
         var _loc5_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc4_ = this.getMovieClip("btnItem");
            _loc7_ = this.createTitleText(0,5,78,param1[_loc8_],0,"center",18,16508857,true);
            _loc4_.addChild(_loc7_);
            this.addChild(_loc4_);
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc4_;
            _loc6_.addMcItem(_loc3_);
            _loc5_.push(_loc4_);
            _loc8_++;
         }
         Unify.displayRank(_loc5_,param1.length,1,0,130,98);
         _loc6_.newAddEventListener("change",onTabbarChange);
         return _loc6_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.container.removeChildren();
         var _loc2_:int = tabbar.tabbarIndex;
         var _loc4_:PSBasicView = this.views[_loc2_];
         _loc4_.setData(_loc2_);
         this.container.addChild(_loc4_);
         var _loc3_:Array = PSDataManager.getIns().hideList;
         toggle.gotoAndStop(_loc3_.indexOf(_loc2_) >= 0 ? 2 : 1);
      }
      
      public function initTabbar() : void
      {
         this.tabbar.tabbarIndex = 0;
      }
      
      public function setUid(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Vector.<BasicButton> = undefined;
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         this.uid = param1;
         if(!Unify.uidIsMySelf(param1))
         {
            toggle.visible = false;
            _loc2_ = PSDataManager.getIns().hideList;
            if(views.length == _loc2_.length)
            {
               this.alert(0,"该玩家设置个人展览不对外开放");
               Unify.sendNotification("CLOSE_PERSON_SHOW");
               return;
            }
            if(_loc2_.length > 0)
            {
               _loc3_ = this.tabbar.getButtons();
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  if(_loc2_.indexOf(_loc6_) >= 0)
                  {
                     _loc3_[_loc6_].buttonmc.visible = false;
                  }
                  _loc6_++;
               }
               _loc5_ = [];
               _loc4_ = -1;
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  if(_loc3_[_loc6_].buttonmc.visible)
                  {
                     _loc5_.push(_loc3_[_loc6_].buttonmc);
                     _loc4_ = _loc6_;
                     _loc4_ == -1 && _loc4_;
                  }
                  _loc6_++;
               }
               Unify.displayRank(_loc5_,_loc5_.length,1,0,130,98);
               this.tabbar.tabbarIndex = _loc4_;
            }
         }
         this.updateCriticis();
      }
      
      public function updateCriticis() : void
      {
         var _loc2_:int = 0;
         this.txtLike.text = "点赞：" + PSDataManager.getIns().getLike(uid);
         var _loc1_:int = int(Unify.objLength(PSDataManager.getIns().likeUid) || 0);
         _loc2_ = CommonConfig.likeFreeNum - _loc1_;
         if(_loc2_ <= 0)
         {
            this.buttonIsGray(this.getBtn("btn_like"),true);
         }
         else
         {
            this.help.tip.removeEvent("btn_like");
            this.help.tip.addDisplayEvent("btn_like",0,"今日可点赞次数：" + _loc2_);
         }
      }
      
      public function get addText() : TextField
      {
         return this.createTitleText(80,530,38,"+1",0,"center",20);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PSBasicView = null;
         if(views)
         {
            _loc2_ = 0;
            while(_loc2_ < views.length)
            {
               _loc1_ = views[_loc2_];
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            views = null;
         }
         super.dispose();
      }
   }
}

