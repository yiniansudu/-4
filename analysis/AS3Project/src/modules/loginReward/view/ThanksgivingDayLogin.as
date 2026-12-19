package modules.loginReward.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.LoginRewardOtherManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingRewardOtherVo;
   import models.vo.module.MallVo;
   import models.vo.players.ItemVo;
   import modules.loginReward.iface.ILogin;
   import modules.mall.model.MallModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class ThanksgivingDayLogin extends LoginBasic implements ILogin
   {
      
      protected var allDay:int = 5;
      
      protected var currDay:int = 0;
      
      protected var txtNum:TextField;
      
      protected var txtTitle:TextField;
      
      protected var tabbar:McTabBar;
      
      protected var mcBtn:McMoreButton;
      
      protected var icon:MovieClip;
      
      protected var vo:LandingRewardOtherVo;
      
      protected var mallVo:MallVo;
      
      protected var numLimit:int;
      
      public function ThanksgivingDayLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initRender();
         super.render();
         this.initView();
      }
      
      protected function initRender() : void
      {
         mainPanel = addMovieClip("thanksgivingDay");
      }
      
      protected function initView() : void
      {
         createTitleText(322,527,255,"",172,"center",16,16164149);
         txtNum = createTextField(415,495,100,22,"center",16,0,false);
         txtTitle = createTextField(287,330,350,26,"center",20,16750950,true);
         propMessage = this.createPropBodyMessage(465,368,4,4,15);
         mcBtn = this.createMcMoreButton("btn");
         icon = this.getMc("icon");
         datas = ItemVoManager.getIns().landingRewardOtherVos;
         Unify.arraySortByParam(datas,"id");
         createItem();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
      }
      
      protected function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 1;
         while(_loc3_ <= allDay)
         {
            _loc2_.push("btn" + _loc3_);
            _loc3_++;
         }
         tabbar = this.getMcTabBar(_loc2_,mainPanel);
         var _loc1_:int = LoginRewardOtherManager.getIns().day;
         tabbar.tabbarIndex = _loc1_ == _loc2_.length ? _loc1_ - 1 : _loc1_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         vo = datas[tabbar.tabbarIndex];
         update();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(mcBtn.currentPage < 2)
         {
            if(Boolean(getRewardHandler))
            {
               if(mcBtn.currentPage == 0)
               {
                  getRewardHandler("other");
               }
               else if(mcBtn.currentPage == 1)
               {
                  againSure(0,"是否花费" + vo.ticket + "点券提前领取？").backFunction = (function():*
                  {
                     var back:Function;
                     return back = function():void
                     {
                        getRewardHandler("otherTicket");
                     };
                  })();
               }
            }
         }
         else if(mcBtn.currentPage == 2)
         {
            if(numLimit > 0)
            {
               againSure(0,"是否花费" + mallVo.consumeYB + "点券购买" + mallVo.name + "？").backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     buyItem(vo.mallId,1);
                  };
               })();
            }
            else
            {
               alert(0,"购买次数已用完");
            }
         }
      }
      
      override public function update() : void
      {
         var _loc3_:int = LoginRewardOtherManager.getIns().day;
         var _loc1_:int = tabbar.tabbarIndex;
         var _loc2_:Boolean = LoginRewardOtherManager.getIns().todayIsGetReward;
         mcBtn.buttonIsEnabled(true);
         if(_loc2_ == false)
         {
            if(_loc1_ == _loc3_)
            {
               mcBtn.currentPage = 0;
            }
            else if(_loc1_ > _loc3_)
            {
               mcBtn.currentPage = 1;
               mcBtn.buttonIsEnabled(false);
            }
            else
            {
               mcBtn.currentPage = 2;
            }
         }
         else
         {
            _loc1_ += 1;
            if(_loc1_ < _loc3_)
            {
               mcBtn.currentPage = 2;
            }
            else if(_loc3_ == _loc1_)
            {
               mcBtn.currentPage = _loc2_ ? 2 : 1;
            }
            else
            {
               mcBtn.currentPage = 1;
               mcBtn.buttonIsEnabled(_loc3_ + 1 == _loc1_);
            }
         }
         icon.gotoAndStop(mcBtn.currentPage + 1);
         updateProp();
         if(mcBtn.currentPage == 2)
         {
            if(numLimit == 0)
            {
               mcBtn.buttonIsEnabled(false);
            }
         }
      }
      
      private function updateProp() : void
      {
         var _loc4_:String = null;
         var _loc1_:String = null;
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         if(mcBtn.currentPage == 2)
         {
            mallVo = MallModelManager.getIns().getMallVoById(vo.mallId);
            numLimit = MallModelManager.getIns().getNumLimit(mallVo);
            _loc4_ = "" + mallVo.itemId;
            _loc1_ = "1";
         }
         else
         {
            _loc4_ = vo.propId;
            _loc1_ = vo.num;
         }
         var _loc3_:Array = Unify.getItemIdByString(_loc4_);
         var _loc2_:Array = Unify.getItemIdByString(_loc1_);
         this.removePropBodyAll(propMessage);
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = new ItemVo(_loc3_[_loc6_],_loc2_[_loc6_]);
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc5_);
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
         propMessage.setCenterRank(_loc3_.length);
         txtTitle.text = Unify.tip(217);
         if(mcBtn.currentPage == 0)
         {
            txtNum.text = "";
         }
         else if(mcBtn.currentPage == 1)
         {
            txtNum.text = "消耗" + vo.ticket + "点券";
         }
         else if(mcBtn.currentPage == 2)
         {
            txtNum.htmlText = mallVo.name + "  限购" + numLimit + "次";
            txtTitle.htmlText = vo.describe;
         }
      }
      
      override public function dispose() : void
      {
         btnClose.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

