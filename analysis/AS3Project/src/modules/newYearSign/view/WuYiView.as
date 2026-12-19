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
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class WuYiView extends ModuleBasic
   {
      
      private var btnMcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var btnGetMcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var icons:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var pMessage1:PropMessage;
      
      private var pMessage2:PropMessage;
      
      private var rewardId1:int;
      
      private var allDay:int;
      
      public var data:SignInData;
      
      private var dayNames:Array = [];
      
      public function WuYiView()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "newYearSign";
         mainContent = getMovieClip("wuyi_panel");
         this.addChild(mainContent);
         var _loc1_:ChunjieVo = ItemVoManager.getIns().chunjieVo;
         allDay = int(_loc1_.signInTotal);
         rewardId1 = _loc1_.signInRewards[0];
         initBtn();
         createProp();
         var _loc2_:TextField = CreateComponent.createTextField(470,519,187,27,"center",18,16177236);
         _loc2_.text = ItemVoManager.getIns().getTipsContentById(137);
         this.addChild(_loc2_);
      }
      
      private function initBtn() : void
      {
         var _loc3_:McButton = null;
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < mainContent.numChildren)
         {
            _loc4_ = mainContent.getChildAt(_loc5_) as MovieClip;
            if(_loc4_)
            {
               _loc4_.gotoAndStop(1);
               if(_loc4_.icon)
               {
                  _loc4_.icon.gotoAndStop(1);
                  _loc4_.effect.gotoAndStop(1);
                  _loc4_.effect.visible = false;
               }
               _loc1_ = _loc4_.name.split("_")[0];
               _loc2_ = int(_loc4_.name.split("_")[1]);
               if(_loc1_ == "icon")
               {
                  _loc4_.data = _loc2_;
                  icons.push(_loc4_);
               }
               else if(_loc1_ == "btn")
               {
                  _loc3_ = new McButton();
                  _loc3_.data = _loc2_;
                  _loc3_.buttonmc = _loc4_;
                  btnMcBtns.push(_loc3_);
               }
               else if(_loc1_ == "btnGet")
               {
                  _loc3_ = new McButton();
                  _loc3_.data = _loc2_;
                  _loc3_.buttonmc = _loc4_;
                  btnGetMcBtns.push(_loc3_);
               }
            }
            _loc5_++;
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
         var _loc1_:MovieClip = null;
         var _loc2_:McButton = null;
         var _loc5_:Bitmap = null;
         var _loc9_:int = 0;
         var _loc6_:Boolean = false;
         initView();
         var _loc4_:Object = data.signDay;
         dayNames.length = 0;
         for(var _loc8_:String in _loc4_)
         {
            dayNames.push(_loc8_);
         }
         dayNames.sort();
         var _loc10_:int = 0;
         _loc10_ = 0;
         while(_loc10_ < dayNames.length)
         {
            _loc1_ = icons[_loc10_];
            _loc2_ = btnMcBtns[_loc10_];
            _loc8_ = dayNames[_loc10_];
            imageIsGray(_loc2_.buttonmc,true);
            if(_loc4_[_loc8_] == 0 && _loc8_ == data.currDay)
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
            else if(_loc4_[_loc8_] == 0 && data.checkTime(_loc8_))
            {
               _loc1_.gotoAndStop(1);
               _loc2_.buttonmc.icon.gotoAndStop(2);
               _loc2_.addEvent();
               _loc2_.isButtonModel = true;
               _loc2_.newAddEventListener("event-down",onSign);
               imageIsGray(_loc2_.buttonmc,false);
            }
            else if(_loc4_[_loc8_] == 1)
            {
               _loc1_.gotoAndStop(3);
               _loc2_.buttonmc.icon.gotoAndStop(3);
               _loc2_.buttonmc.visible = false;
               _loc5_ = getBitmap("signIconWuYi");
               _loc5_.x = _loc2_.buttonmc.x + 8;
               _loc5_.y = _loc2_.buttonmc.y - 2;
               mainContent.addChild(_loc5_);
            }
            _loc10_++;
         }
         var _loc7_:int = rewardId1;
         var _loc3_:int = int(data.signTotalReward.length);
         _loc10_ = 0;
         while(_loc10_ < _loc3_)
         {
            _loc9_ = int(data.signTotalReward[_loc10_]);
            if(_loc9_ == _loc7_)
            {
               _loc2_ = btnGetMcBtns[0];
               _loc2_.buttonmc.icon.gotoAndStop(2);
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < btnGetMcBtns.length)
         {
            _loc2_ = btnGetMcBtns[_loc10_];
            _loc6_ = _loc10_ == 0 && data.signTotal >= allDay && hasRewardId(_loc7_) == false;
            if(_loc6_)
            {
               imageIsGray(_loc2_.buttonmc,false);
               _loc2_.buttonmc.icon.gotoAndStop(1);
               _loc2_.buttonmc.effect.visible = true;
               _loc2_.buttonmc.effect.play();
               _loc2_.addEvent();
               _loc2_.isButtonModel = true;
               _loc2_.newAddEventListener("event-down",onSign);
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < icons.length)
         {
            _loc1_ = icons[_loc10_];
            if(_loc1_.currentFrame == 3)
            {
               _loc1_.useHandCursor = true;
               _loc1_.addEventListener("mouseOver",onMOver);
            }
            _loc10_++;
         }
      }
      
      private function onMOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         var _loc3_:Prop = new Prop(_loc2_.propId);
         TipsManager.getIns().ShowPropTips(_loc3_,_loc2_);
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
               "index":0
            });
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function createProp() : void
      {
         pMessage1 = createPropByRewardVo(ItemVoManager.getIns().getRewardById(rewardId1),370,385);
      }
      
      private function createPropByRewardVo(param1:RewardVo, param2:*, param3:*) : PropMessage
      {
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc5_:PropMessage = createPropBodyMessage(param2,param3,6,6,8,8);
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
            pMessage1.removeFromParent(true);
            pMessage1 = null;
         }
         super.destroy();
      }
   }
}

import com.game.utils.VoBasic;

class SignInData extends VoBasic
{
   
   public var dateInfo:String;
   
   public var signTotal:int;
   
   public var signDay:Object;
   
   public var signTotalReward:Array = [];
   
   public var timeStr:String;
   
   public function SignInData()
   {
      super();
   }
   
   override public function buildFromObject(param1:Object) : void
   {
      super.buildFromObject(param1);
      signTotal = param1.signInfo.signTotal;
      signDay = param1.signInfo.signDay;
      signTotalReward = param1.signInfo.signTotalReward;
      dateInfo = param1.dateInfo;
   }
   
   public function checkTime(param1:String) : Boolean
   {
      return new Date(param1).time < new Date(currDay).time;
   }
   
   public function get currDay() : String
   {
      return dateInfo.replace(/,/g,"/");
   }
}
