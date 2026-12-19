package modules.refine.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.YiPanTransformVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class YiPanMakeView extends YiPanView
   {
      
      private var txtTop:TextField;
      
      private var txtBottom:TextField;
      
      private var mcBtn:McMoreButton;
      
      private var stonePropBody:PropBody;
      
      private var tranVo:YiPanTransformVo;
      
      private var selectYiPanView:SelectYiPanView;
      
      private var cvo:Object;
      
      public function YiPanMakeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         onePageNum = 3;
         mainPanel = getMovieClip("yipan_make_panel");
         mcBtn = createMcMoreButton("btn_qh");
         mcBtn.currentPage = 0;
         this.txtTop = this.createTextField(242,118,187,23,"center",18,16764722,true,0);
         this.txtBottom = this.createTextField(242,466,187,23,"center",16,0,false);
         mainPanel.addChild(this.txtTop);
         mainPanel.addChild(this.txtBottom);
         selectYiPanView = new SelectYiPanView(this.moduleName);
         selectYiPanView.newAddEventListener("complete",onRenderComplete);
      }
      
      protected function onRenderComplete(param1:MoonEvent) : void
      {
         selectYiPanView.getBtn("btn_sure").addEventListener("click",onSendMessage);
         selectYiPanView.getBtn("btn_cancel").addEventListener("click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         if(_loc2_ == "btn_sure")
         {
            if(selectYiPanView.selectIndex == "")
            {
               selectYiPanView.alert(0,"请选择一项你想要的");
               return;
            }
            newDispatchEvent("CLICK_STRENGTHEN",selectYiPanView.param);
         }
         selectYiPanView.removeFromParent();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         devLocal_createPropMessage();
      }
      
      private function devLocal_createPropMessage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         propMessage = new PropMessage(getClass("handbook_propbody"),onePageNum,1,1,1);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = mainPanel["prop_" + _loc2_];
            propMessage.propBodys[_loc2_].x = _loc1_.x;
            propMessage.propBodys[_loc2_].y = _loc1_.y;
            propMessage.propBodys[_loc2_].propBgVisible = false;
            _loc2_++;
         }
         comPropBody = propMessage.propBodys[0];
         stonePropBody = propMessage.propBodys[1];
         newPropBody = propMessage.propBodys[2];
         this.addChild(propMessage);
      }
      
      public function devLocal_removePropAll() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               this.devLocal_removePropBody(_loc1_);
               _loc2_++;
            }
         }
         targetItemVo = null;
      }
      
      override protected function devLocal_removeAllProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               if(_loc2_ == 0 && _loc1_.prop)
               {
                  this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc1_.prop.itemVo.clone);
               }
               devLocal_removePropBody(_loc1_);
               _loc2_++;
            }
            targetItemVo = null;
         }
         devLocal_removePropAll();
         this.updateTxtTip();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var newName:String;
         var e:MoonEvent = param1;
         if(comPropBody.prop)
         {
            if(cvo.hasItem)
            {
               if(hasGood)
               {
                  this.parent.parent.parent.addChild(selectYiPanView);
                  selectYiPanView.setData(targetItemVo);
               }
               else
               {
                  newName = Unify.vo(tranVo.newYiPan,"YiPan.xml").name;
                  this.againSure(0,Unify.tip(362,[tranVo.name,newName])).backFunction = function():void
                  {
                     var _loc1_:Object = {"panEntityId":comPropBody.prop.itemVo.entityId};
                     newDispatchEvent("CLICK_STRENGTHEN",_loc1_);
                  };
               }
            }
            else
            {
               this.alert(0,"道具不足");
            }
         }
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc2_:* = null;
         var _loc3_:String = ItemVoManager.getIns().getPropItemType(param1.id);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         param1.count = 1;
         if(targetItemVo)
         {
            this.devLocal_removePropBody(comPropBody);
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",targetItemVo.clone);
         }
         targetItemVo = param1;
         comPropBody.addPropByItemVo(param1,5,5);
         this.newDispatchEvent("DELETE_BAG_PROP",{"entityId":targetItemVo.entityId});
         this.checkNewPropBody();
         this.addPropBodyEvent(propMessage);
         this.updateTxtTip();
      }
      
      override protected function checkNewPropBody() : void
      {
         var _loc1_:ItemVo = null;
         var _loc2_:ItemVo = null;
         if(targetItemVo)
         {
            tranVo = Unify.vo(comPropBody.prop.ID,"YiPanTransform.xml");
            _loc1_ = new ItemVo();
            _loc1_.buildFromObject(targetItemVo.orgData);
            _loc1_.id = tranVo.newYiPan;
            _loc1_.data = {"yiPanAttName":(hasGood ? "自选属性" : "随机属性")};
            newPropBody.addPropByItemVo(_loc1_,5,5);
            _loc2_ = new ItemVo(tranVo.itemId);
            stonePropBody.addPropByItemVo(_loc2_,5,5);
            cvo = Unify.getShowFmFz(tranVo.itemId,tranVo.num);
            stonePropBody.addFenShu(cvo.numFormat,cvo.color);
         }
      }
      
      override protected function updateTxtTip() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         txtTop.text = txtBottom.text = "";
         if(comPropBody && comPropBody.prop)
         {
            _loc2_ = 357;
            _loc1_ = 358;
            if(hasGood)
            {
               _loc2_ = 359;
               _loc1_ = 360;
            }
            txtTop.text = Unify.tip(_loc2_);
            txtBottom.text = Unify.tip(_loc1_);
            mcBtn.currentPage = hasGood ? 1 : 0;
         }
      }
      
      public function get hasGood() : Boolean
      {
         if(targetItemVo && targetItemVo.attrs.length > 0)
         {
            return true;
         }
         return false;
      }
      
      private function devLocal_removePropBody(param1:PropBody) : void
      {
         param1.removeProp();
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         if(propMessage)
         {
            _loc3_ = 0;
            while(_loc3_ < onePageNum)
            {
               _loc2_ = propMessage.propBodys[_loc3_];
               if(_loc2_.prop)
               {
                  if(_loc3_ == 0)
                  {
                     this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
                  }
                  devLocal_removePropBody(_loc2_);
               }
               _loc3_++;
            }
         }
         targetItemVo = null;
         this.updateTxtTip();
      }
      
      override public function dispose() : void
      {
         clearPropBody();
         devLocal_removeAllProp();
         propMessage = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.YiPanVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class SelectYiPanView extends BasicView
{
   
   private var itemVo:ItemVo;
   
   private var userChoose:String;
   
   private var array:Array;
   
   private var tabbar:McTabBar;
   
   private var total:int = 6;
   
   private var txtSelect:TextField;
   
   private var txtName:TextField;
   
   public function SelectYiPanView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function render() : void
   {
      tipType = "mall";
      mainPanel = addMovieClipAt("selectYiPan");
      super.render();
      this.createText();
      this.newDispatchEvent("complete");
   }
   
   private function createText() : void
   {
      var _loc5_:int = 0;
      var _loc3_:String = null;
      var _loc1_:MovieClip = null;
      var _loc4_:TextField = null;
      txtName = this.createTextField(276,177,366,25,"center",18,0,false);
      txtSelect = this.createTextField(276,362,366,25,"center",18);
      var _loc2_:Array = [];
      _loc5_ = 0;
      while(_loc5_ < total)
      {
         _loc3_ = "btn_" + _loc5_;
         _loc2_.push(_loc3_);
         _loc1_ = this.getMc(_loc3_);
         _loc4_ = this.createTextField(24,-1,102,25,"left",18);
         _loc1_.txt = _loc4_;
         _loc1_.addChild(_loc4_);
         _loc5_++;
      }
      tabbar = this.getMcTabBar(_loc2_,mainPanel);
   }
   
   private function initSel() : void
   {
      userChoose = "";
      txtSelect.text = "";
      tabbar.tabbarIndex = -1;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc3_:MovieClip = null;
      var _loc2_:Object = null;
      this.initSel();
      itemVo = param1 as ItemVo;
      var _loc4_:YiPanVo = Unify.vo(itemVo.id,"YiPan.xml");
      if(_loc4_.level > 0)
      {
         _loc4_ = Unify.vo(itemVo.id - _loc4_.level,"YiPan.xml");
      }
      array = AttributeValue.getNameValuesNumber(_loc4_);
      _loc5_ = 0;
      while(_loc5_ < total)
      {
         _loc3_ = tabbar.getMcButtonByIndex(_loc5_).buttonmc;
         _loc2_ = array[_loc5_];
         _loc3_.txt.text = _loc2_.name + "+" + _loc2_.num;
         _loc5_++;
      }
      txtName.htmlText = Unify.tip(363,_loc4_.name);
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:Object = null;
      var _loc4_:String = null;
      var _loc3_:int = int(tabbar.tabbarIndex);
      if(_loc3_ >= 0)
      {
         _loc2_ = array[_loc3_];
         userChoose = _loc2_.numName;
         _loc4_ = TipsManager.selectColor(_loc2_.name + "+" + _loc2_.num,"#FF9900");
         txtSelect.htmlText = "你已选择 " + _loc4_;
         if(userChoose == itemVo.attrs[0])
         {
            this.alert(364);
            this.initSel();
         }
      }
   }
   
   public function get selectIndex() : String
   {
      return userChoose;
   }
   
   public function get param() : Object
   {
      return {
         "panEntityId":itemVo.entityId,
         "attr":selectIndex
      };
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
