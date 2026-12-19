package modules.cloudLadder.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.utils.Dictionary;
   import modules.basic.BasicView;
   import modules.cloudLadder.model.CloudLadderProxy;
   import org.moon.event.MoonEvent;
   
   public class CLRewardView extends BasicView
   {
      
      private var showView:ShowView;
      
      private var effects:Dictionary = new Dictionary();
      
      private var icons:Dictionary = new Dictionary();
      
      public function CLRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         showView = new ShowView(this.moduleName);
         showView.newAddEventListener("event-click",onClick);
         this.update();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc3_:SimpleButton = null;
         var _loc1_:MovieClip = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:Boolean = false;
         var _loc2_:String = null;
         var _loc5_:Object = CloudLadderProxy.cloudLadder;
         if(_loc5_.hasOwnProperty("reward"))
         {
            for(var _loc8_:String in _loc5_.reward)
            {
               _loc3_ = getBtn("btn_" + _loc8_);
               buttonIsGray(_loc3_,true);
               if(!icons[_loc3_.name])
               {
                  _loc1_ = this.addMovieClip("getIcon");
                  _loc1_.x = _loc3_.x - 6;
                  _loc1_.y = _loc3_.y + 40;
                  icons[_loc3_.name] = _loc1_;
               }
               this.removeEffect(_loc3_.name);
            }
         }
         _loc6_ = 0;
         while(_loc6_ <= 3)
         {
            _loc7_ = int(CloudLadderProxy.helpVo.cloudLadder.split(";")[_loc6_]);
            _loc4_ = CloudLadderProxy.cloudLadder.pos >= _loc7_;
            if(_loc4_)
            {
               _loc2_ = "btn_" + _loc6_;
               if(!icons[_loc2_])
               {
                  addEffect(_loc2_);
               }
            }
            _loc6_++;
         }
         this.closeShow();
      }
      
      public function addEffect(param1:String) : void
      {
         removeEffect(param1);
         if(effects[param1] == null)
         {
            effects[param1] = getMovieClip("effect");
            effects[param1].x = mainPanel[param1].x + 2;
            effects[param1].y = mainPanel[param1].y - 2;
            MovieClip(effects[param1]).mouseEnabled = false;
            this.addChild(effects[param1]);
         }
      }
      
      public function removeEffect(param1:String) : void
      {
         if(effects[param1])
         {
            this.removeChild(effects[param1]);
            effects[param1] = null;
            delete effects[param1];
         }
      }
      
      public function openShow(param1:Object) : void
      {
         this.parent.addChild(this);
         this.addChild(showView);
         showView.setData(param1);
      }
      
      public function closeShow() : void
      {
         showView.removeFromParent();
      }
      
      override public function dispose() : void
      {
         effects = null;
         icons = null;
         super.dispose();
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.cloudLadder.model.CloudLadderProxy;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class ShowView extends BasicView
{
   
   private var index:int = 0;
   
   private var txt:TextField;
   
   private var btnGet:SimpleButton;
   
   private var propMessage:PropMessage;
   
   public function ShowView(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("rewardItem");
      btnGet = this.getBtn("btn_get");
      btnGet.addEventListener("click",onClick);
      this.getBtn("btn_close").addEventListener("click",onClick);
      txt = this.createTextField(323,221,302,27);
      this.propMessage = this.createPropBodyMessage(365,282,3,3,15);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:int = 0;
      var _loc2_:PropBody = null;
      index = int(param1);
      var _loc7_:int = int(CloudLadderProxy.helpVo.cloudLadder.split(";")[index]);
      var _loc5_:int = int(CloudLadderProxy.helpVo.rewardId.split(";")[index]);
      var _loc4_:RewardVo = ItemVoManager.getIns().getConfigVoById(_loc5_,"Reward.xml") as RewardVo;
      var _loc3_:Boolean = CloudLadderProxy.cloudLadder.pos >= _loc7_;
      txt.text = "领取条件：达到" + _loc7_ + "格" + (_loc3_ ? "" : "（未达到）");
      Unify.hide(propMessage.array);
      removePropBodyAll(propMessage);
      _loc6_ = 0;
      while(_loc6_ < _loc4_.itemIds.length)
      {
         _loc2_ = propMessage.propBodys[_loc6_];
         _loc2_.visible = true;
         _loc2_.addPropByItemVo(new ItemVo(_loc4_.itemIds[_loc6_],_loc4_.nums[_loc6_]));
         _loc6_++;
      }
      addPropBodyEvent(propMessage);
      buttonIsGray(btnGet,!_loc3_);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == btnGet)
      {
         this.newDispatchEvent("event-click",{"i":index});
      }
      else
      {
         this.removeFromParent();
      }
   }
   
   override public function dispose() : void
   {
      btnGet.removeEventListener("click",onClick);
      this.getBtn("btn_close").removeEventListener("click",onClick);
      super.dispose();
   }
}
