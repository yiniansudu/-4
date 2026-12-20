package modules.recharge.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.RecordNewManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeAddVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class RechargeTotal5View extends BasicView
   {
      
      private var items:Vector.<FBItem5> = new Vector.<FBItem5>();
      
      private var preload:MovieClip;
      
      private var fashionIcon:MovieClip;
      
      private var txtGem:TextField;
      
      private var txtPre:TextField;
      
      private var title:IconLoad;
      
      public function RechargeTotal5View()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "recharge";
         mainPanel = getMovieClip("total5");
         preload = mainPanel.preload;
         preload.gotoAndStop(1);
         Unify.doSafeLev1(mainPanel);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         createText();
         createItem();
      }
      
      private function createItem() : void
      {
         var vo:RechargeAddVo;
         var titleComplete:*;
         var item:FBItem5;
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
               title = new IconLoad();
               title.type = "RechargeAdd";
               title.load(vo.icon,480,0,null,titleComplete);
               title.y = 77;
               this.addChild(title);
            }
            i++;
         }
         i = 0;
         while(i < vos.length)
         {
            item = new FBItem5(vos[i]);
            item.newAddEventListener("GET_REWARD",onGetReward);
            item.index = i + 1;
            item.x = 46 + i * 175;
            item.y = 347;
            mainPanel.addChild(item);
            items.push(item);
            i++;
         }
      }
      
      private function createText() : void
      {
         var _loc2_:TextField = CreateComponent.createTextField(48,550,440,28,"center",20);
         _loc2_.text = "任选一个礼包，奖励直接进入背包，可重复领取。";
         mainPanel.addChild(_loc2_);
         var _loc1_:TextField = CreateComponent.createTextField(564,550,295,28,"center",20);
         _loc1_.text = "无需充值，所有档位均可领取。";
         mainPanel.addChild(_loc1_);
         txtGem = CreateComponent.createTextField(433,147,81,28,"center",18,16777062);
         mainPanel.addChild(txtGem);
         txtPre = createTextField(617,116,54,19);
         mainPanel.addChild(txtPre);
      }
      
      private function onGetReward(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:FBItem5 = null;
         var _loc1_:int = 0;
         _loc3_ = RecordNewManager.getIns().rechargeAdd;
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_];
            if(_loc3_.repeatableOffline || _loc3_.count >= _loc2_.vo.recharge)
            {
               _loc2_.setBtn(true);
               if(_loc3_.giftList[_loc2_.index] && _loc3_.giftList[_loc2_.index].length == 4)
               {
                  _loc2_.setBtn(false,true);
               }
            }
            _loc4_++;
         }
         if(_loc3_.count < 1000)
         {
            _loc1_ = _loc3_.count / 1000 * 100;
            txtPre.text = "1000";
         }
         else if(_loc3_.count >= 1000 && _loc3_.count < 3000)
         {
            _loc1_ = _loc3_.count / 3000 * 100;
            txtPre.text = "3000";
         }
         else if(_loc3_.count >= 3000 && _loc3_.count < 10000)
         {
            _loc1_ = _loc3_.count / 10000 * 100;
            txtPre.text = "10000";
         }
         else
         {
            _loc1_ = _loc3_.count / 20000 * 100;
            txtPre.text = "20000";
         }
         preload.gotoAndStop(Math.max(1, Math.min(100, _loc1_)));
         txtGem.text = String(Math.min(int(txtPre.text), _loc3_.count));
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:FBItem5 = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         super.dispose();
      }
   }
}

import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.managers.RecordNewManager;
import models.managers.UserModelManager;
import models.vo.module.RechargeAddVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class FBItem5 extends BasicView
{
   
   public var vo:RechargeAddVo;
   
   public var index:int = 0;
   
   private var propMessage:PropMessage;
   
   private var iconLoad:IconLoad;
   
   private var total:int = 4;
   
   public function FBItem5(param1:RechargeAddVo)
   {
      this.vo = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "recharge";
      mainPanel = getMovieClip("FBItem5");
      this.addChild(mainPanel);
      getBtn("btn_lq").addEventListener("click",onClick);
      createProp();
      createIcon();
      setBtn(false);
   }
   
   private function createIcon() : void
   {
      var _loc3_:int = 0;
      var _loc1_:Array = this.vo.icon.split(";");
      if(_loc1_.length == 1)
      {
         _loc3_ = 0;
      }
      else
      {
         _loc3_ = Unify.getRoleIndex(UserModelManager.getIns().getCurretPlayerInfo().p1.charID);
      }
      var _loc2_:String = _loc1_[_loc3_];
      iconLoad = new IconLoad();
      mainPanel.icon.addChild(iconLoad);
      iconLoad.type = "RechargeAdd";
      iconLoad.load(_loc2_);
   }
   
   private function createProp() : void
   {
      var _loc3_:int = 0;
      var _loc1_:ItemVo = null;
      var _loc2_:MovieClip = null;
      propMessage = createPropBodyMessage(18,9,total,2,2);
      _loc3_ = 0;
      while(_loc3_ < total)
      {
         _loc1_ = new ItemVo();
         _loc1_.id = vo.itemIds[_loc3_];
         _loc1_.count = vo.nums[_loc3_];
         propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
         _loc2_ = this.getMovieClip("gou");
         _loc2_.name = "gou";
         _loc2_.x = 3;
         _loc2_.y = 3;
         _loc2_.visible = false;
         propMessage.propBodys[_loc3_].addChild(_loc2_);
         _loc3_++;
      }
      addPropBodyEvent(propMessage);
      this.updateGou();
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("GET_REWARD",{"id":index});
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
      var _loc2_:int = 0;
      var _loc6_:int = 0;
      var _loc1_:PropBody = null;
      var _loc3_:DisplayObject = null;
      var _loc4_:Array = (RecordNewManager.getIns().rechargeAdd.giftList || {})[vo.id] || [];
      if(_loc4_.length > 0)
      {
         _loc2_ = 0;
         _loc6_ = 0;
         while(_loc6_ < total)
         {
            _loc1_ = propMessage.propBodys[_loc6_];
            _loc3_ = _loc1_.getChildByName("gou");
            _loc3_.visible = false;
            if(_loc4_.indexOf(_loc6_) >= 0)
            {
               _loc3_.visible = true;
            }
            _loc6_++;
         }
      }
   }
   
   override public function dispose() : void
   {
      getBtn("btn_lq").removeEventListener("click",onClick);
      removePropBodyAll(propMessage);
      propMessage.dispose();
      propMessage = null;
   }
}
