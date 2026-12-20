package modules.recharge.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.*;
   import models.vo.module.*;
   import modules.basic.BasicView;
   import modules.utils.*;
   import org.moon.event.MoonEvent;

   public class RechargeTotal6View extends BasicView
   {

      private var items:Vector.<FBItem6> = new Vector.<FBItem6>();

      private var preload:MovieClip;

      private var fashionIcon:MovieClip;

      private var txtGem:TextField;

      private var txtPre:TextField;

      private var title:IconLoad;

      public function RechargeTotal6View()
      {
         super();
      }

      override protected function initialization() : void
      {
         this.moduleName = "recharge";
         mainPanel = getMovieClip("total6");
         this.preload = mainPanel.preload;
         this.preload.gotoAndStop(1);
         Unify.doSafeLev1(mainPanel);
      }

      override protected function render() : void
      {
         this.addChild(mainPanel);
         this.createText();
         this.createItem();
      }

      private function createItem() : void
      {
         var vo:RechargeAddVo = null;
         var titleComplete:* = undefined;
         var item:FBItem6 = null;
         var array:Vector.<RechargeAddVo> = ItemVoManager.getIns().rechargeAddVos;
         var vos:Vector.<RechargeAddVo> = new Vector.<RechargeAddVo>();
         var i:int = 0;
         while(i < array.length)
         {
            vo = array[i];
            if(vo.id < 10)
            {
               vos.push(vo);
            }
            else if(vo.id == 10001)
            {
               titleComplete = function():void
               {
                  title.x = 940 - title.width >> 1;
               };
               this.title = new IconLoad();
               this.title.type = "RechargeAdd";
               this.title.load(vo.icon,480,0,null,titleComplete);
               this.title.y = 77;
               this.addChild(this.title);
            }
            i++;
         }
         i = 0;
         while(i < vos.length)
         {
            item = new FBItem6(vos[i]);
            item.newAddEventListener("GET_REWARD",this.onGetReward);
            item.newAddEventListener("SHOW_REWARD",this.onGetReward);
            item.index = i + 1;
            item.x = 7 + i * 155;
            item.y = 347;
            mainPanel.addChild(item);
            this.items.push(item);
            i++;
         }
      }

      private function createText() : void
      {
         var _loc1_:TextField = CreateComponent.createTextField(48,550,440,28,"center",20);
         _loc1_.text = "任选一个礼包，奖励直接进入背包，可重复领取。";
         mainPanel.addChild(_loc1_);
         var _loc2_:TextField = CreateComponent.createTextField(564,550,295,28,"center",20);
         _loc2_.text = ItemVoManager.getIns().getTipsContentById(133);
         mainPanel.addChild(_loc2_);
         this.txtGem = CreateComponent.createTextField(433,147,81,28,"center",18,16777062);
         mainPanel.addChild(this.txtGem);
         this.txtPre = createTextField(617,116,54,19);
         mainPanel.addChild(this.txtPre);
      }

      private function onGetReward(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }

      public function setData() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:FBItem6 = null;
         var _loc4_:int = 0;
         _loc1_ = RecordNewManager.getIns().rechargeAdd;
         _loc2_ = 0;
         while(_loc2_ < this.items.length)
         {
            _loc3_ = this.items[_loc2_];
            if(_loc1_.count >= _loc3_.vo.recharge)
            {
               _loc3_.setBtn(true);
               if(Boolean(_loc1_.giftList[_loc3_.index]) && _loc1_.giftList[_loc3_.index].length == 4)
               {
                  _loc3_.setBtn(false,true);
               }
            }
            _loc2_++;
         }
         if(_loc1_.count < 1000)
         {
            _loc4_ = _loc1_.count / 1000 * 100;
            this.txtPre.text = "1000";
         }
         else if(_loc1_.count >= 1000 && _loc1_.count < 3000)
         {
            _loc4_ = _loc1_.count / 3000 * 100;
            this.txtPre.text = "3000";
         }
         else if(_loc1_.count >= 3000 && _loc1_.count < 10000)
         {
            _loc4_ = _loc1_.count / 10000 * 100;
            this.txtPre.text = "10000";
         }
         else if(_loc1_.count >= 10000 && _loc1_.count < 20000)
         {
            _loc4_ = _loc1_.count / 20000 * 100;
            this.txtPre.text = "20000";
         }
         else
         {
            _loc4_ = _loc1_.count / 40000 * 100;
            this.txtPre.text = "40000";
         }
         this.preload.gotoAndStop(_loc4_);
         this.txtGem.text = _loc1_.count;
      }

      override public function dispose() : void
      {
         var _loc1_:int = 0;
         var _loc2_:FBItem6 = null;
         _loc1_ = 0;
         while(_loc1_ < this.items.length)
         {
            _loc2_ = this.items[_loc1_];
            _loc2_.removeFromParent(true);
            _loc2_ = null;
            _loc1_++;
         }
         this.items.length = 0;
         this.items = null;
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.*;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.managers.*;
import models.vo.module.PropVo;
import models.vo.module.RechargeAddVo;
import models.vo.players.*;
import modules.basic.BasicView;
import modules.utils.*;
import modules.utils.prop.*;
import org.moon.event.MoonEvent;

class FBItem6 extends BasicView
{

   public var vo:RechargeAddVo;

   public var index:int = 0;

   private var propMessage:PropMessage;

   private var iconLoad:IconLoad;

   private var total:int = 4;

   public function FBItem6(param1:RechargeAddVo)
   {
      this.vo = param1;
      super();
   }

   override protected function initialization() : void
   {
      this.moduleName = "recharge";
      mainPanel = getMovieClip("FBItem5");
      this.addChild(mainPanel);
      getBtn("btn_lq").addEventListener("click",this.onClick);
      this.createProp();
      this.createIcon();
      this.setBtn(true,false);
   }

   private function createIcon() : void
   {
      var _loc1_:int = 0;
      var _loc2_:Array = this.vo.icon.split(";");
      if(_loc2_.length == 1)
      {
         _loc1_ = 0;
      }
      else
      {
         _loc1_ = int(Unify.getRoleIndex(UserModelManager.getIns().getCurretPlayerInfo().p1.charID));
      }
      var _loc3_:String = _loc2_[_loc1_];
      this.iconLoad = new IconLoad();
      mainPanel.icon.addChild(this.iconLoad);
      this.iconLoad.type = "RechargeAdd";
      this.iconLoad.load(_loc3_);
   }

   private function createProp() : void
   {
      var _loc1_:int = 0;
      var _loc2_:ItemVo = null;
      var _loc3_:MovieClip = null;
      this.propMessage = createPropBodyMessage(18,9,this.total,2,2);
      _loc1_ = 0;
      while(_loc1_ < this.total)
      {
         _loc2_ = new ItemVo();
         _loc2_.id = this.vo.itemIds[_loc1_];
         _loc2_.count = this.vo.nums[_loc1_];
         this.propMessage.propBodys[_loc1_].addPropByItemVo(_loc2_);
         LocalHold.showMsg("=++= 充值大回馈道具id触发：" + _loc2_.id);
         _loc3_ = this.getMovieClip("gou");
         _loc3_.name = "gou";
         _loc3_.x = 3;
         _loc3_.y = 3;
         _loc3_.visible = false;
         this.propMessage.propBodys[_loc1_].addChild(_loc3_);
         _loc1_++;
      }
      addPropBodyEvent(this.propMessage);
      this.updateGou();
   }

   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:Object = null;
      var _loc3_:PropBody = param1.currentTarget as PropBody;
      if(Boolean(_loc3_.prop) && param1.type == "click")
      {
         if(_loc3_.prop.propType == 96)
         {
            _loc2_ = _loc3_.prop.propVo;
            if(Boolean(_loc3_.data) && Boolean(_loc3_.data.propType))
            {
               _loc2_ = _loc3_.data;
            }
            this.newDispatchEvent("SHOW_REWARD",{"vo":_loc2_});
         }
      }
   }

   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("GET_REWARD",{"id":this.index});
   }

   public function setBtn(param1:Boolean, param2:Boolean = false) : void
   {
      btnIsMouseEnabled(getBtn("btn_lq"),param1);
      getMc("mc_klq").visible = param1;
      getMc("mc_klq").mouseEnabled = false;
      getMc("mc_klq").play();
      getMc("mc_ylq").visible = false;
      imageIsGray(getMc("mc_ylq"),true);
      if(param2 == true)
      {
         getMc("mc_ylq").visible = true;
      }
      this.updateGou();
   }

   private function updateGou() : void
   {
      var _loc1_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:PropBody = null;
      var _loc4_:DisplayObject = null;
      var _loc5_:Object = null;
      var _loc6_:int = 0;
      var _loc7_:int = 0;
      var _loc8_:PropVo = null;
      var _loc9_:Array = (RecordNewManager.getIns().rechargeAdd.giftList || {})[this.vo.id] || [];
      if(_loc9_.length > 0)
      {
         _loc1_ = 0;
         _loc2_ = 0;
         while(_loc2_ < this.total)
         {
            _loc3_ = this.propMessage.propBodys[_loc2_];
            _loc4_ = _loc3_.getChildByName("gou");
            _loc4_.visible = false;
            if(_loc9_.indexOf(_loc2_) >= 0)
            {
               _loc4_.visible = true;
               _loc5_ = RechargeManager.getIns().getSelectRewardId(_loc3_.prop.ID);
               _loc6_ = int(_loc5_.id);
               if(_loc6_ > 0)
               {
                  _loc7_ = int(_loc3_.prop.propType);
                  _loc8_ = _loc3_.prop.propVo;
                  _loc3_.addPropByItemVo(new ItemVo(_loc6_,_loc5_.num));
                  _loc4_.parent.setChildIndex(_loc4_,_loc4_.parent.numChildren - 1);
                  _loc3_.prop.propType = _loc7_;
                  _loc3_.data = _loc8_;
               }
            }
            _loc2_++;
         }
      }
   }

   override public function dispose() : void
   {
      getBtn("btn_lq").removeEventListener("click",this.onClick);
      removePropBodyAll(this.propMessage);
      this.propMessage.dispose();
      this.propMessage = null;
   }
}
