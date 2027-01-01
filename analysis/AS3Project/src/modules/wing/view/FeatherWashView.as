package modules.wing.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.wing.model.WingModelManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class FeatherWashView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var propNum:int = 6;
      
      protected var targetProp:TargetProp;
      
      protected var proTxts:Vector.<PropertyText>;
      
      protected var btnMore:McMoreButton;
      
      protected var wingItemVo:ItemVo;
      
      protected var wingVo:WingVo;
      
      protected var featherItemVo:ItemVo;
      
      protected var washNumTxt:TextField;
      
      protected var luckyTxt:TextField;
      
      protected var washItemNumTxt:TextField;
      
      protected var isSendMessage:Boolean;
      
      protected var propWashNameNum:String;
      
      protected var propWashItemNum:int;
      
      protected var tabbar:McTabBar;
      
      protected var help:BasicHelp;
      
      public function FeatherWashView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "wing";
         mainPanel = getMovieClip("wash_panel");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(150,143,propNum,2,530,65);
         createPropMessageIcon();
         createPropertyText();
         btnMore = new McMoreButton();
         btnMore.buttonmc = mainPanel["btn_wash"];
         btnMore.addEvent();
         btnMore.isButtonModel = true;
         btnMore.newAddEventListener("event-down",onSendMessage);
         washNumTxt = this.createTextField(340,400,258,26,"center",18,16750848);
         washItemNumTxt = this.createTextField(340,509,50,22,"left",16);
         luckyTxt = this.createTextField(580,508,50,22,"left",16);
         targetProp = new TargetProp();
         targetProp.newAddEventListener("LOCK",onLock);
         mainPanel.addChild(targetProp);
         tabbar = this.getMcTabBar(["btn_1","btn_2"],mainPanel);
         tabbar.tabbarIndex = 0;
         updateWashItemNum();
         createChangePropBg();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(535);
      }
      
      private function createChangePropBg() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propNum)
         {
            propMessage.propBodys[_loc1_].resetPropBody(getMovieClip("newPropBg"),-5,-5);
            _loc1_++;
         }
      }
      
      private function onLock(param1:MoonEvent) : void
      {
         updateWashNum();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc5_:int = 0;
         var _loc4_:Array = [];
         if(targetProp.washData.hasOwnProperty("lockAttrArray"))
         {
            _loc5_ = int(targetProp.washData.lockAttrArray.length);
            _loc4_ = targetProp.washData.lockAttrArray;
         }
         if(_loc5_ == targetProp.propertyNum)
         {
            CreateComponent.createAutoWarnBar("至少有一个属性不能锁定",3,80);
            return;
         }
         if(targetProp.maxAttrs.length > 0)
         {
            _loc2_ = CommonConfig.featherReset.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc6_];
               if(targetProp.maxAttrs.indexOf(_loc3_) >= 0)
               {
                  if(_loc4_.indexOf(_loc3_) == -1)
                  {
                     this.againSure(473).backFunction = sendMessage;
                     return;
                  }
               }
               _loc6_++;
            }
         }
         sendMessage();
      }
      
      private function sendMessage() : void
      {
         var my:FeatherWashView;
         var warnBar:WarnBar;
         var isFree:Boolean = btnMore.currentPage == 0 ? true : false;
         var param:Object = targetProp.washData;
         param.wingId = wingItemVo.id;
         my = this;
         if(isFree)
         {
            if(freeWashNum > 0)
            {
               my.newDispatchEvent("WASH_FEATHER",param);
            }
            else
            {
               CreateComponent.createAutoWarnBar("今日免费洗炼已用完");
            }
         }
         else
         {
            if(WingModelManager.getIns().washItemNum < propWashItemNum)
            {
               CreateComponent.createAutoWarnBar("道具不足");
               return;
            }
            warnBar = CreateComponent.createWarnBar("你确定使用" + propWashNameNum + "来进行羽毛属性洗炼？");
            warnBar.newAddEventListener("sure",(function():*
            {
               var onWarnBar:Function;
               return onWarnBar = function(param1:MoonEvent):void
               {
                  param["isProp"] = 1;
                  my.newDispatchEvent("event-click",param);
               };
            })());
         }
      }
      
      private function createPropMessageIcon() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propNum)
         {
            propMessage.propBodys[_loc1_].setIcon(MaterialManager.getIns().getBitmap("min_lock"));
            _loc1_++;
         }
      }
      
      public function initSelectLight() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propNum)
         {
            propMessage.propBodys[_loc1_].getPropBg().gotoAndStop(1);
            _loc1_++;
         }
         propMessage.propBodys[0].getPropBg().gotoAndStop(3);
      }
      
      private function createPropertyText() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc1_:PropertyText = null;
         proTxts = new Vector.<PropertyText>();
         _loc3_ = 0;
         while(_loc3_ < propNum)
         {
            _loc2_ = int(_loc3_ % 2) == 0 ? "left" : "right";
            _loc1_ = new PropertyText(_loc2_);
            _loc1_.x = 210 + Math.floor(_loc3_ % 2) * 430;
            _loc1_.y = 135 + Math.floor(_loc3_ / 2) * 120;
            proTxts.push(_loc1_);
            mainPanel.addChild(_loc1_);
            _loc3_++;
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
         else if(_loc2_.getPropBg().currentFrame != 3)
         {
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(_loc2_.prop.itemVo.cloneToObject());
            targetProp.setData(_loc3_,true);
            updateWashNum();
            selectLight(_loc2_);
         }
      }
      
      private function selectLight(param1:PropBody) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < propNum)
         {
            propMessage.propBodys[_loc2_].getPropBg().gotoAndStop(1);
            _loc2_++;
         }
         param1.getPropBg().gotoAndStop(3);
         if(param1.prop)
         {
            this.featherItemVo = param1.prop.itemVo;
            this.newDispatchEvent("change",param1.prop.itemVo);
         }
      }
      
      public function setData(param1:ItemVo) : void
      {
         wingItemVo = param1;
         wingVo = ItemVoManager.getIns().getWingVoById(param1.id);
         updateFeather();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         btnMore.setCurrentFame(tabbar.tabbarIndex);
         var _loc2_:int = freeWashNum;
         if(tabbar.tabbarIndex == 0)
         {
            washNumTxt.text = "今日可免费洗炼" + _loc2_ + "次";
         }
         else
         {
            _loc4_ = 0;
            if(targetProp.washData.hasOwnProperty("lockAttrArray"))
            {
               _loc4_ = int(targetProp.washData.lockAttrArray.length);
            }
            _loc2_ = targetProp.prop.featherVo.washNum;
            _loc2_ *= 1 + _loc4_;
            propWashItemNum = _loc2_;
            _loc3_ = ItemVoManager.getIns().getPropName(targetProp.prop.featherVo.washItemId);
            propWashNameNum = _loc3_ + "x" + _loc2_;
            washNumTxt.text = "洗炼需要使用" + propWashNameNum + "个";
         }
      }
      
      public function updateWashNum() : void
      {
         if(freeWashNum > 0)
         {
            tabbar.tabbarIndex = 0;
         }
         else
         {
            tabbar.tabbarIndex = 1;
         }
      }
      
      public function get freeWashNum() : int
      {
         return WingModelManager.getIns().freeWashNum;
      }
      
      public function updateFeather(param1:int = 1) : void
      {
         var _loc2_:PropBody = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc3_:Object = null;
         _loc6_ = 0;
         while(_loc6_ < propNum)
         {
            _loc2_ = propMessage.propBodys[_loc6_];
            _loc2_.removeProp();
            removePropBodyAll(propMessage);
            if(_loc6_ < wingVo.featherNum)
            {
               _loc2_.icon.visible = false;
            }
            else
            {
               _loc2_.icon.visible = true;
            }
            proTxts[_loc6_].removeData();
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < wingItemVo.featherInfo.length)
         {
            _loc4_ = new ItemVo();
            _loc3_ = wingItemVo.featherInfo[_loc6_];
            _loc4_.buildFromObject(_loc3_);
            _loc2_ = propMessage.propBodys[_loc4_.pos - 1];
            _loc2_.addPropByItemVo(_loc4_);
            addPropBodyEvent(propMessage);
            if(_loc3_.pos == param1)
            {
               _loc5_ = _loc3_;
            }
            proTxts[_loc4_.pos - 1].setData(_loc2_.prop);
            _loc6_++;
         }
         if(_loc5_ == null)
         {
            if(param1 == 1)
            {
               _loc6_ = 2;
               while(_loc6_ <= propNum)
               {
                  if(_loc3_.pos == _loc6_)
                  {
                     _loc5_ = _loc3_;
                     break;
                  }
                  _loc6_++;
               }
            }
            else
            {
               _loc5_ = wingItemVo.featherInfo[0];
            }
         }
         _loc4_ = new ItemVo();
         _loc4_.buildFromObject(_loc5_);
         targetProp.setData(_loc4_);
         this.selectLight(propMessage.propBodys[_loc4_.pos - 1]);
         updateWashNum();
      }
      
      public function get wItemVo() : ItemVo
      {
         return wingItemVo;
      }
      
      public function get luckyParam() : Object
      {
         return {
            "itemVo":featherItemVo,
            "wingItemVo":wingItemVo
         };
      }
      
      public function resetLock() : void
      {
         targetProp.resetLock();
         targetProp.resetLockAttrArray();
      }
      
      public function updateWashItemNum() : void
      {
         washItemNumTxt.text = "" + WingModelManager.getIns().washItemNum;
         luckyTxt.text = "" + WingModelManager.getIns().lucky;
         if(tabbar.tabbarIndex == 0)
         {
            washNumTxt.text = "今日可免费洗炼" + freeWashNum + "次";
         }
      }
      
      override public function dispose() : void
      {
         if(btnMore)
         {
            btnMore.newRemoveEventListener("event-down",onSendMessage);
            btnMore.dispose();
            btnMore = null;
         }
         if(targetProp)
         {
            targetProp.newRemoveEventListener("LOCK",onLock);
            targetProp.removeFromParent(true);
            targetProp = null;
         }
         if(proTxts)
         {
            proTxts.length = 0;
            proTxts = null;
         }
         if(help)
         {
            help.dispose();
            help = null;
         }
         propMessage.removeFromParent(true);
         propMessage = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.wing.FeatherVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.PercentText;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import modules.wing.model.WingModelManager;

class PropertyText extends Sprite
{
   
   protected var num:int = 3;
   
   protected var nameTxt:TextField;
   
   protected var proTxt1:TextField;
   
   protected var proTxt2:TextField;
   
   protected var proTxt3:TextField;
   
   protected var proTxt4:TextField;
   
   protected var proTxts:Vector.<TextField> = new Vector.<TextField>();
   
   public function PropertyText(param1:String = "left")
   {
      super();
      nameTxt = CreateComponent.createTextField(0,0,90,25,param1,18,16776960);
      proTxt1 = CreateComponent.createTextField(0,24,90,25,param1,16,0,true);
      proTxt2 = CreateComponent.createTextField(0,46,90,25,param1,16,0,true);
      proTxt3 = CreateComponent.createTextField(0,68,90,25,param1,16,0,true);
      proTxt4 = CreateComponent.createTextField(0,90,90,25,param1,16,0,true);
      this.addChild(nameTxt);
      this.addChild(proTxt1);
      this.addChild(proTxt2);
      this.addChild(proTxt3);
      this.addChild(proTxt4);
      proTxts.push(proTxt1,proTxt2,proTxt3,proTxt4);
      removeData();
   }
   
   public function removeData() : void
   {
      nameTxt.text = proTxt1.text = proTxt2.text = proTxt3.text = proTxt4.text = "";
   }
   
   public function setData(param1:Prop) : void
   {
      var _loc6_:int = 0;
      var _loc5_:Object = null;
      var _loc4_:Number = NaN;
      var _loc3_:String = null;
      var _loc2_:String = null;
      nameTxt.htmlText = changeColor2(param1.Name,param1.Quality.color);
      var _loc7_:Array = AttributeValue.getNameValues(param1.featherVo);
      _loc6_ = 0;
      while(_loc6_ < num)
      {
         proTxts[_loc6_].visible = false;
         _loc6_++;
      }
      _loc6_ = 0;
      while(_loc6_ < _loc7_.length)
      {
         _loc5_ = _loc7_[_loc6_];
         if(_loc6_ < proTxts.length)
         {
            proTxts[_loc6_].visible = true;
            _loc3_ = "";
            if(_loc5_.num.split("%").length == 2)
            {
               _loc4_ = Number(_loc5_.num.split("%")[0]);
               _loc4_ = _loc4_ / 100;
               _loc3_ = "%";
            }
            else
            {
               _loc4_ = Number(_loc5_.num);
            }
            _loc2_ = WingModelManager.getIns().changeColor(_loc5_.numName,_loc5_.name + _loc5_.sign,_loc4_,_loc3_);
            proTxts[_loc6_].htmlText = _loc2_;
         }
         _loc6_++;
      }
   }
   
   private function changeColor2(param1:String, param2:int) : String
   {
      var _loc3_:String = param2.toString(16);
      return "<font color=\'#" + _loc3_ + "\'>" + param1 + "</font>";
   }
}

class TargetProp extends BasicView
{
   
   public static const LOCK:String = "LOCK";
   
   protected var num:int = 4;
   
   protected var nameTxt:TextField;
   
   protected var washPropertys:Vector.<MovieClip> = new Vector.<MovieClip>();
   
   protected var targetPropBody:PropBody;
   
   protected var featherItemVo:ItemVo;
   
   public var maxAttrs:Array;
   
   private var lockAttrArray:Array = [];
   
   public function TargetProp()
   {
      var _loc3_:int = 0;
      var _loc1_:MovieClip = null;
      var _loc2_:TextField = null;
      super();
      this.moduleName = "wing";
      targetPropBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
      targetPropBody.x = 440;
      targetPropBody.y = 152;
      this.addChild(targetPropBody);
      targetPropBody.addEvent();
      targetPropBody.newAddEventListener("mouseOver",onMousePropHandler);
      nameTxt = this.createTextField(375,122,181,28,"center",20,16776960);
      _loc3_ = 0;
      while(_loc3_ < num)
      {
         _loc1_ = getMovieClip("wash_property");
         _loc1_.bg.gotoAndStop(_loc3_ == num - 1 ? 2 : 1);
         _loc1_.x = 326;
         _loc1_.y = 222 + _loc3_ * 42;
         _loc2_ = CreateComponent.createTextField(5,7,170,23,"left",16,16776960);
         _loc2_.name = "txt";
         _loc1_.addChild(_loc2_);
         _loc1_.lock.visible = false;
         _loc1_.btn.gotoAndStop(1);
         _loc1_.btn.addEventListener("click",onLock);
         _loc1_.btn.buttonMode = true;
         _loc1_.btn.useHandCursor = true;
         this.addChild(_loc1_);
         washPropertys.push(_loc1_);
         _loc3_++;
      }
   }
   
   private function onLock(param1:MouseEvent) : void
   {
      var _loc7_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc3_:MovieClip = param1.currentTarget as MovieClip;
      _loc3_.gotoAndStop(3 - _loc3_.currentFrame);
      var _loc6_:MovieClip = _loc3_.parent as MovieClip;
      if(_loc3_.currentFrame == 2)
      {
         _loc6_.lock.visible = true;
      }
      else
      {
         _loc6_.lock.visible = false;
      }
      var _loc4_:int = 0;
      var _loc5_:int = 0;
      _loc7_ = 0;
      while(_loc7_ < washPropertys.length)
      {
         _loc2_ = washPropertys[_loc7_];
         if(_loc2_.visible == true)
         {
            _loc4_++;
         }
         if(_loc2_.lock.visible == true)
         {
            _loc5_++;
         }
         _loc7_++;
      }
      if(_loc4_ == _loc5_)
      {
         _loc3_.gotoAndStop(1);
         _loc6_.lock.visible = false;
         CreateComponent.createAutoWarnBar("至少有一个属性不能锁定",3,80);
         return;
      }
      this.newDispatchEvent("LOCK",_loc3_.currentFrame);
   }
   
   public function get washData() : Object
   {
      var _loc3_:int = 0;
      var _loc1_:MovieClip = null;
      var _loc2_:Object = {};
      _loc2_.eId = featherItemVo.entityId;
      _loc2_.pos = featherItemVo.pos;
      _loc2_.pNum = UserModelManager.getIns().getCurretPlayerInfo().pNum;
      lockAttrArray = [];
      _loc3_ = 0;
      while(_loc3_ < washPropertys.length)
      {
         _loc1_ = washPropertys[_loc3_];
         if(_loc1_.lock.visible == true)
         {
            lockAttrArray.push(_loc1_.name);
         }
         _loc3_++;
      }
      if(lockAttrArray.length > 0)
      {
         _loc2_.lockAttrArray = lockAttrArray;
      }
      return _loc2_;
   }
   
   public function get prop() : Prop
   {
      return targetPropBody.prop;
   }
   
   public function get propertyNum() : int
   {
      var _loc3_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc1_:int = 0;
      _loc3_ = 0;
      while(_loc3_ < washPropertys.length)
      {
         _loc2_ = washPropertys[_loc3_];
         if(_loc2_.visible == true)
         {
            _loc1_++;
         }
         _loc3_++;
      }
      return _loc1_;
   }
   
   public function resetLock() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < num)
      {
         washPropertys[_loc1_].visible = false;
         washPropertys[_loc1_].lock.visible = false;
         washPropertys[_loc1_].btn.gotoAndStop(1);
         _loc1_++;
      }
   }
   
   public function resetLockAttrArray() : void
   {
      lockAttrArray.length = 0;
   }
   
   public function setData(param1:ItemVo, param2:Boolean = false) : void
   {
      var _loc10_:int = 0;
      var _loc12_:Object = null;
      var _loc3_:MovieClip = null;
      var _loc9_:TextField = null;
      var _loc13_:FeatherVo = null;
      var _loc4_:String = null;
      var _loc5_:Array = null;
      var _loc6_:String = null;
      var _loc7_:int = 0;
      var _loc11_:String = null;
      var _loc8_:int = 0;
      maxAttrs = [];
      targetPropBody.removeProp();
      targetPropBody.addPropByItemVo(param1);
      featherItemVo = param1;
      nameTxt.text = prop.Name;
      var _loc14_:Array = AttributeValue.getNameValues(prop.featherVo);
      if(param2 == true)
      {
         resetLockAttrArray();
      }
      resetLock();
      _loc10_ = 0;
      while(_loc10_ < num)
      {
         _loc3_ = washPropertys[_loc10_];
         _loc3_.name = "";
         _loc10_++;
      }
      _loc10_ = 0;
      while(_loc10_ < _loc14_.length)
      {
         _loc12_ = _loc14_[_loc10_];
         if(_loc10_ < washPropertys.length)
         {
            _loc3_ = washPropertys[_loc10_];
            _loc3_.visible = true;
            _loc9_ = _loc3_.getChildByName("txt") as TextField;
            _loc13_ = ItemVoManager.getIns().getFeatherVoById(param1.id);
            _loc4_ = "";
            _loc5_ = _loc13_[_loc12_.numName].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc11_ = _loc5_[_loc7_];
               _loc4_ += Number(_loc11_) < 1 ? PercentText.ratio(Number(_loc11_)) : _loc11_;
               // Keep the original comparison string for maxAttrs.
               if((Number(_loc11_)) < 1)
               {
                  _loc11_ = Number(_loc11_) * 100 + "%";
               }
               if(_loc7_ < _loc5_.length - 1)
               {
                  _loc4_ += "-";
               }
               if(_loc7_ == _loc5_.length - 1)
               {
                  _loc6_ = _loc11_;
               }
               _loc7_++;
            }
            _loc3_.name = _loc12_.numName;
            _loc9_.text = _loc12_.name + _loc12_.sign + _loc12_.num + "(" + _loc4_ + ")";
            if(_loc12_.num == _loc6_)
            {
               maxAttrs.push(_loc12_.numName);
            }
         }
         _loc10_++;
      }
      _loc10_ = 0;
      while(_loc10_ < num)
      {
         _loc3_ = washPropertys[_loc10_];
         if(lockAttrArray.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < lockAttrArray.length)
            {
               if(_loc3_.name == lockAttrArray[_loc8_])
               {
                  _loc3_.visible = true;
                  _loc3_.lock.visible = true;
                  _loc3_.btn.gotoAndStop(2);
               }
               _loc8_++;
            }
         }
         _loc10_++;
      }
   }
   
   override public function dispose() : void
   {
      featherItemVo = null;
      if(targetPropBody)
      {
         targetPropBody.newRemoveEventListener("mouseOver",onMousePropHandler);
         targetPropBody.removeFromParent(true);
         targetPropBody = null;
      }
      if(washPropertys)
      {
         washPropertys.length = 0;
         washPropertys = null;
      }
      if(lockAttrArray)
      {
         lockAttrArray.length = 0;
         lockAttrArray = null;
      }
   }
}
