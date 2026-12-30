package modules.collect.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class CollectRoleView extends BasicView
   {
      
      private var role:MovieClip;
      
      private var tipTxt:TextField;
      
      private var items:Array = [];
      
      public function CollectRoleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:CollectItem = null;
         this.moduleName = "collect";
         mainPanel = getMovieClip("CollectRole");
         this.addChild(mainPanel);
         tipTxt = this.createTitleText(664,294,190,"采集结束可领取",0,"center",22,16750848,true,6170121);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new CollectItem(mainPanel["c" + _loc2_]);
            _loc1_.name = String(_loc2_);
            _loc1_.newAddEventListener("change",onSend);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",param1.data);
      }
      
      protected function initData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:CollectItem = null;
         this.initRole();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = items[_loc2_];
            _loc1_.initData();
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:CollectItem = null;
         this.initData();
         if(param1 == null)
         {
            return;
         }
         var _loc4_:Boolean = false;
         if(param1.slots)
         {
            _loc5_ = 0;
            while(_loc5_ < 3)
            {
               _loc2_ = param1.slots[_loc5_];
               if(_loc2_)
               {
                  _loc3_ = items[_loc5_];
                  _loc3_.setData(_loc2_);
                  _loc4_ = true;
               }
               _loc5_++;
            }
         }
         if(_loc4_)
         {
            tipTxt.text = "采集结束可领取";
            addRole(1 + Math.ceil(Math.random() * 3));
         }
         else
         {
            tipTxt.text = "当前无采集任务";
         }
      }
      
      private function removeRole() : void
      {
         if(role)
         {
            this.removeChild(role);
            role = null;
         }
      }
      
      private function addRole(param1:int) : void
      {
         removeRole();
         role = getMovieClip(UserModelManager.getIns().getCurretPlayerInfo().p1.charID + "_" + param1);
         role.x = 750;
         role.y = 255;
         this.addChild(role);
      }
      
      public function initRole() : void
      {
         addRole(1);
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         removeRole();
         super.removeFromParent(param1);
      }
      
      override public function dispose() : void
      {
         removeRole();
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.Timer;
import models.GameData;
import models.managers.DateModelManager;
import models.managers.VipModelManager;
import models.vo.module.CollectVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.collect.model.CollectProxy;
import modules.utils.prop.PropMessage;
import modules.utils.time.ITime;
import modules.utils.time.TimeFactory;

class CollectItem extends BasicView
{
   
   private var btn_ljwc:SimpleButton;
   
   private var btn_tzcj:SimpleButton;
   
   private var btn_lq:SimpleButton;
   
   private var propMessage:PropMessage;
   
   private var timeTxt:TextField;
   
   public var collectVo:CollectVo;
   
   private var remainTime:Number;
   
   private var timer:Timer;
   
   private var startTime:Number;
   
   private var collectTotal:int;
   
   private var collectNum:int;

   private var ticketPrice:int;
   
   private var propName:String;
   
   public function CollectItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      timeTxt = this.createTextField(2,75,55,20,"center",14);
      btn_ljwc = this.getBtn("btn_ljwc");
      btn_tzcj = this.getBtn("btn_tzcj");
      btn_lq = this.getBtn("btn_lq");
      btn_lq.y = btn_tzcj.y;
      propMessage = this.createPropBodyMessage(0,0,1);
      param1.addChild(timeTxt);
      param1.addChild(propMessage);
      this.getBtn("btn_tzcj").addEventListener("click",onSendMessage);
      this.getBtn("btn_ljwc").addEventListener("click",onSendMessage);
      this.getBtn("btn_lq").addEventListener("click",onSendMessage);
   }
   
   public function initData() : void
   {
      this.removeTime();
      this.removePropBodyAll(propMessage);
      timeTxt.text = "等待采集";
      btn_lq.visible = false;
      btn_ljwc.visible = false;
      btn_tzcj.visible = false;
      collectVo = null;
   }
   
   public function setData(param1:Object) : void
   {
      this.initData();
      if(param1 == null)
      {
         return;
      }
      collectVo = ItemVoManager.getIns().getCollectVoById(param1.id);
      ticketPrice = int(param1.ticketPrice);
      propName = ItemVoManager.getIns().getPropName(collectVo.propId);
      remainTime = Math.max(0,Math.ceil((param1.endTime - GameData.time) / 1000));
      startTime = DateModelManager.getIns().getLocalDate().getTime();
      this.removePropBodyAll(propMessage);
      var _loc2_:int = param1.num * collectVo.collectNum;
      if(VipModelManager.getIns().vipVo.id >= 5)
      {
         _loc2_ *= 2;
      }
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(collectVo.propId,_loc2_));
      this.addPropBodyEvent(propMessage);
      addTime();
   }
   
   private function addTime() : void
   {
      var _loc2_:CollectProxy = null;
      var _loc1_:ITime = null;
      if(remainTime > 0)
      {
         btn_lq.visible = false;
         btn_ljwc.visible = true;
         btn_tzcj.visible = true;
         _loc2_ = new CollectProxy();
         _loc1_ = _loc2_.getTimerCountDown(this.name,remainTime);
         _loc1_.showNum = 2;
         _loc1_.setBackFunction(onTimer);
         _loc1_.setTimeStart(remainTime);
      }
      else
      {
         this.timeOver();
      }
   }
   
   protected function onTimer(param1:Object) : void
   {
      remainTime = param1.value;
      if(param1.value > 0)
      {
         timeTxt.text = param1.show;
      }
      else
      {
         timeOver();
      }
   }
   
   private function timeOver() : void
   {
      timeTxt.text = "完成采集";
      btn_lq.visible = true;
      btn_ljwc.visible = false;
      btn_tzcj.visible = false;
   }
   
   private function removeTime() : void
   {
      TimeFactory.getIns().removeTime(this.name);
   }
   
   public function get remainCollectNum() : int
   {
      collectNum = Math.ceil(remainTime / collectVo.collectTime);
      return collectNum;
   }
   
   private function onSendMessage(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      var _loc3_:Object = {
         "type":0,
         "isSubGem":0,
         "index":this.name,
         "num":remainCollectNum
      };
      switch(_loc2_.name)
      {
         case "btn_tzcj":
            _loc3_.ticketPrice = ticketPrice;
            _loc3_.type = 0;
            break;
         case "btn_ljwc":
            _loc3_.ticketPrice = ticketPrice;
            _loc3_.type = 1;
            break;
         case "btn_lq":
            _loc3_.type = 2;
      }
      this.newDispatchEvent("change",_loc3_);
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn_tzcj").removeEventListener("click",onSendMessage);
      this.getBtn("btn_ljwc").removeEventListener("click",onSendMessage);
      this.getBtn("btn_lq").removeEventListener("click",onSendMessage);
   }
}
