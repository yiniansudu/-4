package modules.doubleNinthDay.view
{
   import flash.text.TextField;
   import models.vo.module.ChunjieVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.newYearSign.utils.SignInData;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class DNDSignInView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var chunjieVo:ChunjieVo;
      
      protected var items:Array = [];
      
      protected var signInData:SignInData;
      
      public function DNDSignInView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("signInPanel");
         super.render();
         chunjieVo = ItemVoManager.getIns().chunjieVo;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.setData({
               "day":chunjieVo.days[_loc2_],
               "rewardId":chunjieVo.rewardIds[_loc2_]
            });
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,12,216,160);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function get hasSignInData() : Boolean
      {
         return !!signInData;
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         if(!signInData)
         {
            signInData = new SignInData();
         }
         if(param1 is String)
         {
            signInData.signDay[param1] = 1;
         }
         else
         {
            signInData.buildFromObject(param1);
         }
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = items[_loc3_];
            _loc2_.updateData(signInData);
            _loc3_++;
         }
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.newYearSign.utils.SignInData;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.WarnBar;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var propMessage:PropMessage;
   
   private var dayname:String;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("signInItem");
      txt = this.createTextField(11,37,89,27,"center",20,16751644,true);
      propMessage = this.createPropBodyMessage(141,21,4,4,18);
      mainPanel["getIcon"].x = mainPanel["btn_bq"].x = mainPanel["btn_qd"].x;
      this.addBtnEventByName("btn_qd");
      this.addBtnEventByName("btn_bq");
      this.hides(["btn_qd","btn_bq","getIcon"]);
   }
   
   public function updateData(param1:SignInData) : void
   {
      var _loc3_:SimpleButton = null;
      this.hides(["btn_qd","btn_bq","getIcon"]);
      var _loc2_:Object = param1.signDay;
      if(_loc2_[dayname] == 0 && dayname == param1.currDay)
      {
         this.show("btn_qd");
      }
      else if(_loc2_[dayname] == 0 && param1.checkTime(dayname))
      {
         this.show("btn_bq");
      }
      else if(_loc2_[dayname] == 1)
      {
         this.show("getIcon");
      }
      else
      {
         _loc3_ = this.getBtn("btn_qd");
         _loc3_.visible = true;
         this.buttonIsGray(_loc3_,true);
      }
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:int = 0;
      var _loc2_:PropBody = null;
      dayname = param1.day;
      var _loc3_:Array = param1.day.split("/");
      var _loc5_:int = int(param1.rewardId);
      txt.text = _loc3_[1] + "月" + _loc3_[2] + "日";
      var _loc4_:RewardVo = ItemVoManager.getIns().getRewardById(_loc5_);
      Unify.hide(propMessage.array);
      _loc6_ = 0;
      while(_loc6_ < _loc4_.itemIds.length)
      {
         _loc2_ = propMessage.propBodys[_loc6_];
         _loc2_.visible = true;
         _loc2_.addPropByItemVo(new ItemVo(_loc4_.itemIds[_loc6_],_loc4_.nums[_loc6_]));
         _loc6_++;
      }
      this.addPropBodyEvent(propMessage);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var warnBar:WarnBar;
      var e:MouseEvent = param1;
      var name:String = e.currentTarget.name;
      if(name == "btn_qd")
      {
         sendMessage();
      }
      else
      {
         warnBar = CreateComponent.createWarnBar("你确定花费" + CommonConfig.signinPointTicket + "点券补签？");
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function():void
            {
               sendMessage();
            };
         })());
      }
   }
   
   protected function sendMessage() : void
   {
      this.newDispatchEvent("event-click",{
         "type":1,
         "signDay":dayname
      });
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_qd");
      this.removeBtnEventByName("btn_bq");
      super.dispose();
   }
}
