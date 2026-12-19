package modules.newYearSign.view
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ChunjieVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.newYearSign.utils.SignInData;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class NewYearView extends ModuleBasic
   {
      
      private var btnMcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var btnGetMcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var icons:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var propIds:Array;
      
      private var pMessage1:PropMessage;
      
      private var pMessage2:PropMessage;
      
      private var rewardId1:int;
      
      private var rewardId2:int;
      
      private var dayNames:Array = [];
      
      private var chunjieVo:ChunjieVo;
      
      public var data:SignInData;
      
      public function NewYearView()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         createProp();
      }
      
      override public function initialization() : void
      {
         chunjieVo = ItemVoManager.getIns().chunjieVo;
         propIds = chunjieVo.itemIds;
         rewardId1 = chunjieVo.signInRewards[0];
         rewardId2 = chunjieVo.signInRewards[1];
         this.moduleName = "newYearSign";
         mainContent = getMovieClip("newYear_panel");
         this.addChild(mainContent);
         initBtn();
         var _loc1_:TextField = CreateComponent.createTextField(360,560,187,27,"center",18,16177236);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(134);
         this.addChild(_loc1_);
      }
      
      private function initBtn() : void
      {
         var _loc4_:McButton = null;
         var _loc6_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc1_:String = null;
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc6_ = 0;
         while(_loc6_ < mainContent.numChildren)
         {
            _loc5_ = mainContent.getChildAt(_loc6_) as MovieClip;
            if(_loc5_)
            {
               _loc5_.gotoAndStop(1);
               if(_loc5_.icon)
               {
                  _loc5_.icon.gotoAndStop(1);
                  _loc5_.effect.gotoAndStop(1);
                  _loc5_.effect.visible = false;
               }
               _loc1_ = _loc5_.name.split("_")[0];
               _loc3_ = int(_loc5_.name.split("_")[1]);
               if(_loc1_ == "icon")
               {
                  _loc5_.data = _loc3_;
                  icons.push(_loc5_);
               }
               else if(_loc1_ == "btn")
               {
                  _loc4_ = new McButton();
                  _loc4_.data = _loc3_;
                  _loc4_.buttonmc = _loc5_;
                  btnMcBtns.push(_loc4_);
               }
               else if(_loc1_ == "btnGet")
               {
                  _loc4_ = new McButton();
                  _loc4_.data = _loc3_;
                  _loc4_.buttonmc = _loc5_;
                  btnGetMcBtns.push(_loc4_);
               }
            }
            _loc6_++;
         }
         icons.sort(Unify.onSortByData);
         _loc6_ = 0;
         while(_loc6_ < icons.length)
         {
            _loc2_ = icons[_loc6_];
            _loc2_.propId = propIds[_loc6_];
            _loc6_++;
         }
      }
      
      private function initView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:McButton = null;
         _loc3_ = 0;
         while(_loc3_ < icons.length)
         {
            _loc1_ = icons[_loc3_];
            _loc2_ = btnMcBtns[_loc3_];
            _loc1_.gotoAndStop(1);
            _loc1_.useHandCursor = false;
            _loc1_.removeEventListener("mouseOver",onMOver);
            _loc2_.buttonmc.icon.gotoAndStop(1);
            _loc2_.buttonmc.effect.visible = false;
            _loc2_.removeEvent();
            _loc2_.isButtonModel = false;
            _loc2_.newRemoveEventListener("event-down",onSign);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < btnGetMcBtns.length)
         {
            _loc2_ = btnGetMcBtns[_loc3_];
            imageIsGray(_loc2_.buttonmc,true);
            _loc2_.buttonmc.icon.gotoAndStop(1);
            _loc2_.buttonmc.effect.visible = false;
            _loc2_.removeEvent();
            _loc2_.isButtonModel = false;
            _loc2_.newRemoveEventListener("event-down",onSign);
            _loc3_++;
         }
      }
      
      private function setView() : void
      {
         var _loc9_:String = null;
         var _loc1_:MovieClip = null;
         var _loc2_:McButton = null;
         var _loc6_:Bitmap = null;
         var _loc11_:int = 0;
         var _loc7_:Boolean = false;
         var _loc3_:Boolean = false;
         initView();
         var _loc5_:Object = data.signDay;
         dayNames = chunjieVo.days;
         var _loc12_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < dayNames.length)
         {
            _loc1_ = icons[_loc12_];
            _loc2_ = btnMcBtns[_loc12_];
            _loc9_ = dayNames[_loc12_];
            imageIsGray(_loc2_.buttonmc,true);
            if(_loc5_[_loc9_] == 0 && _loc9_ == data.currDay)
            {
               _loc1_.gotoAndStop(2);
               _loc2_.buttonmc.icon.gotoAndStop(1);
               _loc2_.buttonmc.effect.visible = true;
               _loc2_.buttonmc.effect.play();
               _loc2_.addEvent();
               _loc2_.isButtonModel = true;
               _loc2_.newAddEventListener("event-down",onSign);
               imageIsGray(_loc2_.buttonmc,false);
            }
            else if(_loc5_[_loc9_] == 0 && data.checkTime(_loc9_))
            {
               _loc1_.gotoAndStop(1);
               _loc2_.buttonmc.icon.gotoAndStop(2);
               _loc2_.addEvent();
               _loc2_.isButtonModel = true;
               _loc2_.newAddEventListener("event-down",onSign);
               imageIsGray(_loc2_.buttonmc,false);
            }
            else if(_loc5_[_loc9_] == 1)
            {
               _loc1_.gotoAndStop(3);
               _loc2_.buttonmc.icon.gotoAndStop(3);
               _loc2_.buttonmc.visible = false;
               _loc6_ = getBitmap("signIconNewYear");
               _loc6_.x = _loc2_.buttonmc.x + 8;
               _loc6_.y = _loc2_.buttonmc.y + 10;
               mainContent.addChild(_loc6_);
            }
            _loc12_++;
         }
         var _loc8_:int = rewardId1;
         var _loc10_:int = rewardId2;
         var _loc4_:int = int(data.signTotalReward.length);
         _loc12_ = 0;
         while(_loc12_ < _loc4_)
         {
            _loc11_ = int(data.signTotalReward[_loc12_]);
            if(_loc11_ == _loc8_)
            {
               _loc2_ = btnGetMcBtns[0];
               _loc2_.buttonmc.icon.gotoAndStop(2);
            }
            if(_loc11_ == _loc10_)
            {
               _loc2_ = btnGetMcBtns[1];
               _loc2_.buttonmc.icon.gotoAndStop(2);
            }
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < btnGetMcBtns.length)
         {
            _loc2_ = btnGetMcBtns[_loc12_];
            _loc7_ = _loc12_ == 0 && data.signTotal >= 3 && hasRewardId(_loc8_) == false;
            _loc3_ = _loc12_ == 1 && data.signTotal >= 8 && hasRewardId(_loc10_) == false;
            if(_loc7_ || _loc3_)
            {
               imageIsGray(_loc2_.buttonmc,false);
               _loc2_.buttonmc.icon.gotoAndStop(1);
               _loc2_.buttonmc.effect.visible = true;
               _loc2_.buttonmc.effect.play();
               _loc2_.addEvent();
               _loc2_.isButtonModel = true;
               _loc2_.newAddEventListener("event-down",onSign);
            }
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < icons.length)
         {
            _loc1_ = icons[_loc12_];
            _loc1_.useHandCursor = true;
            _loc1_.addEventListener("mouseOver",onMOver);
            if(!_loc1_.empty)
            {
               _loc1_.empty = BasicUI.getRect(60,60);
               _loc1_.addChild(_loc1_.empty);
            }
            _loc12_++;
         }
      }
      
      private function onMOver(param1:MouseEvent) : void
      {
         var _loc5_:Prop = null;
         var _loc4_:Array = null;
         var _loc3_:String = null;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         var _loc6_:int = int(_loc2_.name.split("_")[1]);
         if(_loc2_.currentFrame == 3)
         {
            _loc5_ = new Prop(_loc2_.propId);
            TipsManager.getIns().ShowPropTips(_loc5_,_loc2_);
         }
         else
         {
            _loc4_ = Unify.tip(290).split(";");
            _loc3_ = TipsManager.white(_loc4_[_loc6_]);
            TipsManager.getIns().showSimple(_loc3_,_loc2_);
         }
      }
      
      private function hasRewardId(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(data.signTotalReward.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(int(data.signTotalReward[_loc3_]) == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function setData(param1:Object) : void
      {
         data = new SignInData();
         data.buildFromObject(param1);
         setView();
      }
      
      public function updateSign(param1:Object) : void
      {
         data.signTotal++;
         var _loc2_:Object = data.signDay;
         var _loc4_:int = 0;
         for(var _loc3_:String in _loc2_)
         {
            if(_loc3_ == param1.signDay)
            {
               _loc2_[_loc3_] = 1;
            }
         }
         setView();
      }
      
      public function updateReward(param1:Object) : void
      {
         data.signTotalReward.push(param1.rewardId);
         setView();
      }
      
      private function onSign(param1:MoonEvent) : void
      {
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         var btn:McButton = e.currentTarget as McButton;
         var index:int = int(btn.data);
         var value:String = dayNames[index];
         var self:Object = this;
         if(btn.name.split("_")[0] == "btn")
         {
            if(value == data.currDay)
            {
               self.backFunction({
                  "type":1,
                  "signDay":value
               });
            }
            else
            {
               warnBar = CreateComponent.createWarnBar("你确定花费" + CommonConfig.signinPointTicket + "点券补签？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function():void
                  {
                     self.backFunction({
                        "type":1,
                        "signDay":value
                     });
                  };
               })());
            }
         }
         else
         {
            self.backFunction({
               "type":2,
               "index":index - 1
            });
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function createProp() : void
      {
         pMessage1 = createPropByRewardVo(ItemVoManager.getIns().getRewardById(rewardId1),243,363);
         pMessage2 = createPropByRewardVo(ItemVoManager.getIns().getRewardById(rewardId2),495,363);
      }
      
      private function createPropByRewardVo(param1:RewardVo, param2:*, param3:*) : PropMessage
      {
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc5_:PropMessage = createPropBodyMessage(param2,param3,6,3,8,8);
         _loc6_ = 0;
         while(_loc6_ < param1.itemIds.length)
         {
            _loc4_ = new ItemVo();
            _loc4_.id = param1.itemIds[_loc6_];
            _loc4_.count = param1.nums[_loc6_];
            _loc5_.propBodys[_loc6_].addPropByItemVo(_loc4_);
            addPropBodyEvent(_loc5_);
            _loc6_++;
         }
         return _loc5_;
      }
      
      override public function destroy() : void
      {
         if(pMessage1)
         {
            removePropBodyAll(pMessage1);
            removePropBodyAll(pMessage2);
            pMessage1.removeFromParent(true);
            pMessage2.removeFromParent(true);
            pMessage1 = pMessage2 = null;
         }
         super.destroy();
      }
   }
}

