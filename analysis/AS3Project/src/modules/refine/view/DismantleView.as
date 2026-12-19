package modules.refine.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.RefineVo;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McCheckBox;
   
   public class DismantleView extends CompoundView
   {
      
      private var btnDismantle:McButton;
      
      private var btnCheck:McCheckBox;
      
      private var targetItemVo:ItemVo;
      
      private var txt:TextField;
      
      private const BS1:int = 106000001;
      
      private const BS2:int = 106100002;
      
      private const BS3:int = 106200003;
      
      private const BS4:int = 106300004;
      
      private var dismantleProp:Prop;
      
      private var selectOldOrNew:SelectOldOrNew;
      
      public function DismantleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("dismantle_panel");
         btnDismantle = createMcButton("btn_cj");
         this.addChild(mainPanel);
         onePageNum = 5;
         createPropMessage();
         btnCheck = getMcCheckBox("btn_gx");
         dismantleProp = new Prop(CommonConfig.dismantleItemId);
         txt = CreateComponent.createTextField(280,467,300,25,"left",16,0,false);
         txt.text = "" + dismantleProp.propVo.name + "x1，保留原装备";
         mainPanel.addChild(txt);
         selectOldOrNew = new SelectOldOrNew(this.moduleName);
         selectOldOrNew.newAddEventListener("complete",onComplete);
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         this.sendMessage2(int(param1.data));
      }
      
      override protected function createPropMessage() : void
      {
         var _loc1_:int = 0;
         super.createPropMessage();
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            propMessage.propBodys[_loc1_].x = mainPanel["prop_" + _loc1_].x;
            propMessage.propBodys[_loc1_].y = mainPanel["prop_" + _loc1_].y;
            propMessage.propBodys[_loc1_].removeEvent();
            propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
            propMessage.propBodys[_loc1_].addEvent();
            propMessage.propBodys[_loc1_].newAddEventListener("mouseOver",onMouseHandler);
            if(_loc1_ == 0)
            {
               propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
            }
            _loc1_++;
         }
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc10_:int = 0;
         var _loc3_:RefineVo = null;
         var _loc16_:* = 0;
         var _loc14_:Array = null;
         var _loc9_:int = 0;
         var _loc19_:PropVo = null;
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc20_:Array = null;
         var _loc21_:PropVo = null;
         var _loc15_:int = 0;
         var _loc5_:int = 0;
         var _loc18_:PropVo = null;
         var _loc13_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Object = null;
         var _loc17_:Object = null;
         var _loc6_:ItemVo = null;
         var _loc12_:PropBody = null;
         if(targetItemVo)
         {
            this.alert(0,"请先卸下装备");
            return;
         }
         if(ItemVoManager.getIns().getPropItemType(param1.id) != "equipment")
         {
            return;
         }
         if(ItemVoManager.getIns().getPropItemType(param1.id) == "equipment")
         {
            if(!param1.isCanRefine)
            {
               return;
            }
         }
         if(param1.level < 3)
         {
            CreateComponent.createAutoWarnBar("强化等级3级以上的装备才可以拆解");
            return;
         }
         if(propMessage.propBodys[0].prop)
         {
            return;
         }
         targetItemVo = param1;
         param1.count = 1;
         var _loc11_:int = 0;
         _loc10_ = 1;
         while(_loc10_ <= param1.level)
         {
            _loc3_ = RefineModelManager.getIns().getRefineVoByLevel(_loc10_);
            _loc16_ = ItemVoManager.getIns().getPropQuality(param1.id,2);
            _loc14_ = _loc3_.quality.split(";");
            _loc9_ = 0;
            while(_loc9_ < _loc14_.length)
            {
               if(_loc14_[_loc9_] == _loc16_)
               {
                  _loc16_ = _loc9_;
                  break;
               }
               _loc9_++;
            }
            _loc11_ += int(_loc3_.refineValue.split(";")[_loc16_]);
            _loc10_++;
         }
         if(VipModelManager.getIns().vipVo.isHighDismantle != 1)
         {
            _loc19_ = ItemVoManager.getIns().getPropVoById(106000001);
            _loc2_ = Math.floor(_loc11_ / _loc19_.attributV3);
            _loc2_ = _loc2_ > 0 ? _loc2_ : 1;
            _loc4_ = [{"vo":param1},{
               "id":param1.id,
               "num":1
            },{
               "id":106000001,
               "num":_loc2_
            }];
         }
         else
         {
            _loc20_ = [];
            _loc19_ = ItemVoManager.getIns().getPropVoById(106200003);
            _loc2_ = Math.floor(_loc11_ / _loc19_.attributV3);
            _loc21_ = ItemVoManager.getIns().getPropVoById(106100002);
            _loc15_ = _loc11_ % _loc19_.attributV3;
            _loc5_ = Math.floor(_loc15_ / _loc21_.attributV3);
            _loc18_ = ItemVoManager.getIns().getPropVoById(106000001);
            _loc13_ = _loc15_ % _loc21_.attributV3;
            _loc8_ = Math.floor(_loc13_ / _loc18_.attributV3);
            _loc20_.push({
               "id":106200003,
               "num":_loc2_
            },{
               "id":106100002,
               "num":_loc5_
            },{
               "id":106000001,
               "num":_loc8_
            });
            trace(_loc2_,_loc11_);
            _loc4_ = [{"vo":param1},{
               "id":param1.id,
               "num":1
            }];
            _loc10_ = 0;
            while(_loc10_ < _loc20_.length)
            {
               _loc7_ = _loc20_[_loc10_];
               if(_loc7_.num > 0)
               {
                  _loc4_.push({
                     "id":_loc7_.id,
                     "num":_loc7_.num
                  });
               }
               _loc10_++;
            }
         }
         _loc10_ = 0;
         while(_loc10_ < _loc4_.length)
         {
            _loc17_ = _loc4_[_loc10_];
            if(_loc17_.vo)
            {
               _loc6_ = _loc17_.vo;
            }
            else
            {
               _loc6_ = new ItemVo();
               _loc6_.id = _loc17_.id;
               _loc6_.count = _loc17_.num;
            }
            _loc12_ = propMessage.propBodys[_loc10_];
            _loc12_.visible = true;
            _loc12_.addPropByItemVo(_loc6_,5,5);
            if(_loc10_ == 1)
            {
               imageIsGray(_loc12_.prop,true);
            }
            _loc10_++;
         }
         this.newDispatchEvent("DELETE_BAG_PROP");
         checkBtnCheck();
      }
      
      private function getMcCheckBox(param1:String) : McCheckBox
      {
         var _loc2_:McCheckBox = new McCheckBox();
         _loc2_.buttonmc = mainPanel[param1];
         _loc2_.addEvent();
         _loc2_.isButtonModel = true;
         _loc2_.newAddEventListener("event-down",onMoonHandler);
         return _loc2_;
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         var _loc3_:ItemVo = _loc2_.prop.itemVo;
         if(param1.type == "click" && _loc3_ && _loc3_.level > 0)
         {
            devLocal_removeAllProp();
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            if(_loc2_.prop.filters == null || _loc2_.prop.filters.length == 0)
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
            }
            else
            {
               TipsManager.getIns().showSimple(TipsManager.white("拆解之后该装备销毁，可花费一个" + dismantleProp.propVo.name + "保留装备"),_loc2_);
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         if(e.currentTarget == btnDismantle)
         {
            if(propMessage.propBodys[0].prop == null)
            {
               CreateComponent.createAutoWarnBar("没有装备要拆解");
               return;
            }
            if(btnCheck.index == 1)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(dismantleProp.ID))
               {
                  sendMessage();
               }
               else
               {
                  CreateComponent.createAutoWarnBar("道具不足");
               }
            }
            else
            {
               warnBar = CreateComponent.createWarnBar("当前没有使用护刃钳，拆解会造成装备消失");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     sendMessage();
                  };
               })());
            }
         }
         else
         {
            checkBtnCheck();
         }
      }
      
      private function checkBtnCheck() : void
      {
         var _loc1_:PropBody = propMessage.propBodys[1];
         if(_loc1_.prop)
         {
            if(btnCheck.index == 1)
            {
               imageIsGray(_loc1_.prop,false);
            }
            else
            {
               imageIsGray(_loc1_.prop,true);
            }
         }
      }
      
      private function sendMessage() : void
      {
         var _loc1_:int = btnCheck.index;
         if(_loc1_ == 1)
         {
            this.addChild(selectOldOrNew);
         }
         else
         {
            sendMessage2(0);
         }
      }
      
      private function sendMessage2(param1:int) : void
      {
         var _loc2_:Object = {
            "entityId":targetItemVo.entityId,
            "type":param1
         };
         this.newDispatchEvent("CLICK_DISMANTLE",_loc2_);
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
      {
         btnCheck.index = 0;
         if(propMessage)
         {
            devLocal_removeAllProp(param1);
         }
      }
      
      private function devLocal_removeAllProp(param1:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            if(_loc3_ == 0 && _loc2_.prop && param1 == false)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
            }
            removePropBody(_loc2_);
            _loc3_++;
         }
         _loc3_ = 3;
         while(_loc3_ <= 4)
         {
            mainPanel["prop_" + _loc3_].visible = false;
            mainPanel["cailiao_" + _loc3_].visible = false;
            mainPanel["arrow_" + _loc3_].visible = false;
            _loc3_++;
         }
         targetItemVo = null;
      }
      
      public function get isUseProp() : Boolean
      {
         return btnCheck.index == 1;
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import org.moon.sun.McTabBar;

class SelectOldOrNew extends BasicView
{
   
   private var tabbar:McTabBar;
   
   public function SelectOldOrNew(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("selectOldOrNew");
      createText();
      getBtn("btn_sure").addEventListener("click",onSendMessage);
      getBtn("btn_cancel").addEventListener("click",onSendMessage);
   }
   
   private function createText() : void
   {
      var _loc6_:int = 0;
      var _loc3_:String = null;
      var _loc1_:MovieClip = null;
      var _loc5_:TextField = null;
      this.createTitleText(333,241,276,"确认消耗护刃钳，保留原装备进行拆解",355,"center",18,0,false);
      var _loc4_:Array = ["保留原装备属性","重置原装备属性"];
      var _loc2_:Array = [];
      _loc6_ = 0;
      while(_loc6_ < 2)
      {
         _loc3_ = "btn_" + _loc6_;
         _loc2_.push(_loc3_);
         _loc1_ = this.getMc(_loc3_);
         _loc5_ = this.createTextField(24,-1,102,25,"left",18);
         _loc5_.text = _loc4_[_loc6_];
         _loc1_.txt = _loc5_;
         _loc1_.addChild(_loc5_);
         _loc6_++;
      }
      tabbar = this.getMcTabBar(_loc2_,mainPanel);
      tabbar.tabbarIndex = 0;
   }
   
   private function onSendMessage(param1:MouseEvent) : void
   {
      var _loc2_:String = param1.currentTarget.name;
      var _loc3_:int = 2 - tabbar.tabbarIndex;
      if(_loc2_ == "btn_sure")
      {
         this.newDispatchEvent("complete",_loc3_);
      }
      this.removeFromParent();
   }
}
