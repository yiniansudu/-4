package modules.refine.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.YiPanVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.refine.model.RefineModelManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class YiPanView extends CompoundView
   {
      
      protected var bagPropMessage:PropMessage;
      
      protected var targetItemVo:ItemVo;
      
      protected var newPropBody:PropBody;
      
      protected var itemYiPans:Array = [];
      
      protected var itemYiPan1:ItemYiPan;
      
      protected var itemYiPan2:ItemYiPan;
      
      protected var txtTip:TextField;
      
      protected var txtAdd:TextField;
      
      protected var propNum:int = 8;
      
      protected var btnAttr:SimpleButton;
      
      protected var help:BasicHelp;
      
      public function YiPanView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("yipan_panel");
         this.addChild(mainPanel);
         btnCompound = createMcButton("btn_zr");
         createPropMessage();
         createText();
         btnAttr = this.getBtn("btnAttr");
         btnAttr.addEventListener("mouseOver",onMouseOver);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(341);
      }
      
      override protected function render() : void
      {
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc4_:Object = null;
         var _loc3_:String = null;
         if(newPropBody.prop)
         {
            _loc2_ = "0";
            _loc4_ = RefineModelManager.getIns().getYiPanBasicValue(targetItemVo);
            if(_loc4_)
            {
               _loc2_ = _loc4_.name + "+" + _loc4_.num;
            }
            _loc3_ = Unify.tip(newPropBody.prop.yiPanVo.tipsId,_loc2_);
            _loc3_ = TipsManager.selectColor(_loc3_,"#FFFFFF");
            TipsManager.getIns().showSimple(_loc3_,btnAttr);
         }
      }
      
      override protected function createPropMessage() : void
      {
         onePageNum = 2;
         propMessage = this.createPropBodyMessage(193,188,onePageNum,onePageNum,157);
         bagPropMessage = this.createPropBodyMessage(195,357,propNum,4,13,13);
         comPropBody = propMessage.propBodys[0];
         newPropBody = propMessage.propBodys[1];
      }
      
      protected function createText() : void
      {
         txtTip = this.createTextField(175,290,304,50,"center",16,6233605,false);
         txtAdd = this.createTextField(245,232,166,23,"center",16,0,false);
         var _loc6_:TextField = this.createTextField(138,157,166,23,"center",16,5121792,false);
         var _loc5_:TextField = this.createTextField(349,157,166,23,"center",16,5121792,false);
         var _loc3_:TextField = this.createTextField(151,257,140,23,"center",14,16777215,true);
         var _loc2_:TextField = this.createTextField(364,257,140,23,"center",14,16777215,true);
         var _loc4_:McProgressBar = this.getMcProgress(this.getMc("progress_1"));
         var _loc1_:McProgressBar = this.getMcProgress(this.getMc("progress_2"));
         itemYiPan1 = new ItemYiPan(_loc6_,_loc3_,_loc4_);
         itemYiPan2 = new ItemYiPan(_loc5_,_loc2_,_loc1_);
         itemYiPans.push(itemYiPan1);
         itemYiPans.push(itemYiPan2);
         itemYiPan2.txtAdd = txtAdd;
         itemYiPan2.propBody = newPropBody;
         updateTxtTip();
      }
      
      protected function updateTxtTip() : void
      {
         var _loc2_:YiPanVo = null;
         var _loc1_:int = 335;
         if(targetItemVo)
         {
            _loc2_ = Unify.vo(targetItemVo.id,"YiPan.xml");
            _loc1_ = _loc2_.panType + 347;
         }
         txtTip.htmlText = TipsManager.align(Unify.tip(_loc1_));
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            removePropEvent(_loc2_);
            if(_loc2_.prop)
            {
               addPropEvent(_loc2_);
            }
            _loc4_++;
         }
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc2_:* = null;
         var _loc3_:String = ItemVoManager.getIns().getPropItemType(param1.id);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         param1.count = 1;
         if(param1.data && param1.data.body)
         {
            if(targetItemVo)
            {
               this.removeBag();
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",targetItemVo.clone);
            }
            targetItemVo = param1;
            comPropBody.addPropByItemVo(param1);
            comPropBody.visible = true;
            this.newDispatchEvent("DELETE_BAG_PROP",{"entityId":targetItemVo.entityId});
            itemYiPan1.addData(comPropBody.prop);
            this.checkNewPropBody();
            this.addPropBodyEvent(propMessage);
            this.updateTxtTip();
            return;
         }
         if(targetItemVo)
         {
            this.addPropValue(param1);
         }
         else
         {
            this.alert(336,"未放入身上易盘");
         }
      }
      
      protected function addPropValue(param1:ItemVo) : void
      {
         var _loc3_:PropVo = null;
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:YiPanVo = comPropBody.prop.yiPanVo;
         if(String(param1.id).substr(0,1) == "1")
         {
            _loc3_ = ItemVoManager.getIns().getPropVoById(param1.id);
            if(_loc4_.stonePropType.indexOf(String(_loc3_.propType)) == -1)
            {
               this.alert(337,"不可注入此宝石");
               return;
            }
         }
         else if(Unify.vo(param1.id,"YiPan.xml").panType != _loc4_.panType)
         {
            this.alert(338,"不可注入此盘");
            return;
         }
         if(itemYiPan2.isMaxLevel)
         {
            this.alert(0,"当前已满级");
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < propNum)
         {
            _loc2_ = bagPropMessage.propBodys[_loc5_];
            if(!_loc2_.prop)
            {
               _loc2_.addPropByItemVo(param1);
               this.newDispatchEvent("DELETE_BAG_PROP",{
                  "id":param1.id,
                  "entityId":param1.entityId
               });
               itemYiPan2.addExp(param1);
               break;
            }
            _loc5_++;
         }
         this.addPropBodyEvent(bagPropMessage);
      }
      
      protected function checkNewPropBody() : void
      {
         if(targetItemVo)
         {
            newPropBody.addPropByItemVo(targetItemVo);
            itemYiPan2.addData(newPropBody.prop);
         }
      }
      
      public function updateYiPan(param1:Object) : void
      {
         this.removeBag();
         targetItemVo.buildFromObject(param1);
         comPropBody.addPropByItemVo(targetItemVo);
         itemYiPan1.addData(comPropBody.prop);
         checkNewPropBody();
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
      {
         if(propMessage)
         {
            devLocal_removeAllProp();
         }
      }
      
      protected function removeBag() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         _loc2_ = 0;
         while(_loc2_ < propNum)
         {
            _loc1_ = bagPropMessage.propBodys[_loc2_];
            if(_loc1_.prop)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc1_.prop.itemVo.clone);
            }
            _loc2_++;
         }
         this.removePropBodyAll(bagPropMessage);
         itemYiPan2.txtAdd.text = "";
      }
      
      protected function devLocal_removeAllProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            if(_loc2_ == 0 && _loc1_.prop)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc1_.prop.itemVo.clone);
            }
            removePropBody(_loc1_);
            itemYiPans[_loc2_].clear();
            _loc2_++;
         }
         removeBag();
         targetItemVo = null;
         this.updateTxtTip();
      }
      
      override protected function removePropBody(param1:PropBody) : void
      {
         if(param1)
         {
            param1.removeProp();
            removePropEvent(param1);
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            if(_loc2_ == comPropBody)
            {
               if(_loc2_.prop)
               {
                  devLocal_removeAllProp();
                  return;
               }
            }
            if(_loc2_.parent == bagPropMessage)
            {
               itemYiPan2.removeExp(_loc2_.prop.itemVo);
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
               removePropBody(_loc2_);
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc5_:Array = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:PropBody = null;
         if(targetItemVo)
         {
            _loc3_ = targetItemVo.data.pNum;
            _loc6_ = targetItemVo.data.part;
            _loc5_ = [];
            _loc2_ = [];
            _loc7_ = 0;
            while(_loc7_ < propNum)
            {
               _loc4_ = bagPropMessage.propBodys[_loc7_];
               if(_loc4_.prop)
               {
                  if(_loc4_.prop.itemVo && _loc4_.prop.itemVo.entityId)
                  {
                     _loc2_.push(_loc4_.prop.itemVo.entityId);
                  }
                  else
                  {
                     _loc5_.push(_loc4_.prop.ID);
                  }
               }
               _loc7_++;
            }
            this.newDispatchEvent("scene.equipSecondHandler.injectPan",{
               "pNum":_loc3_,
               "part":_loc6_,
               "stuffPanIds":_loc2_,
               "stuffItemIds":_loc5_
            });
         }
      }
   }
}

import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.PropVo;
import models.vo.module.YiPanVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import org.moon.sun.McProgressBar;

class ItemYiPan extends BasicView
{
   
   protected var txtName:TextField;
   
   protected var txtExp:TextField;
   
   protected var expProgress:McProgressBar;
   
   protected var exp:Number;
   
   protected var add:Number;
   
   protected var currExp:Number;
   
   protected var id:int;
   
   protected var currVo:YiPanVo;
   
   protected var yiPanVo:YiPanVo;
   
   protected var yiPanName:String;
   
   protected var itemVoClone:ItemVo;
   
   public var txtAdd:TextField;
   
   public var propBody:PropBody;
   
   public function ItemYiPan(param1:TextField, param2:TextField, param3:McProgressBar)
   {
      super();
      this.txtName = param1;
      this.txtExp = param2;
      expProgress = param3;
      expProgress.value = 0;
   }
   
   public function addData(param1:Prop) : void
   {
      exp = param1.itemVo.exp;
      itemVoClone = param1.itemVo.clone;
      currVo = param1.yiPanVo;
      add = 0;
      txtName.text = currVo.name;
      id = currVo.id;
      var _loc4_:int = id + 1;
      var _loc2_:YiPanVo = Unify.vo(_loc4_,"YiPan.xml");
      var _loc3_:int = int(Unify.vo(param1.ID,"YiPan.xml").level);
      if(_loc3_ < currVo.maxLevel)
      {
         txtExp.text = exp + "/" + _loc2_.value;
         expProgress.value = exp / _loc2_.value;
      }
      else
      {
         txtExp.text = "满级";
         expProgress.value = 1;
      }
   }
   
   public function addExp(param1:ItemVo) : void
   {
      updateNext(param1,1);
   }
   
   public function removeExp(param1:ItemVo) : void
   {
      updateNext(param1,-1);
   }
   
   public function updateNext(param1:ItemVo, param2:int) : void
   {
      var _loc4_:PropVo = null;
      var _loc6_:YiPanVo = null;
      var _loc5_:int = 0;
      if(String(param1.id).substr(0,1) == "1")
      {
         _loc4_ = ItemVoManager.getIns().getPropVoById(param1.id);
         _loc5_ += Number(_loc4_.attributV4) * param2;
      }
      else
      {
         _loc6_ = Unify.vo(param1.id,"YiPan.xml");
         _loc5_ += (_loc6_.injectValue + param1.exp) * param2;
      }
      exp += _loc5_;
      add += _loc5_;
      if(add > 0)
      {
         txtAdd.text = "注入值+" + add;
      }
      else
      {
         txtAdd.text = "";
      }
      var _loc3_:YiPanVo = getNextVo();
      if(_loc3_.level < _loc3_.maxLevel)
      {
         txtExp.text = currExp + "/" + _loc3_.value;
         expProgress.value = currExp / _loc3_.value;
      }
      else
      {
         txtExp.text = "满级";
         expProgress.value = 1;
      }
      txtName.text = yiPanName;
      setPropBody(yiPanVo,currExp);
   }
   
   protected function getLevel(param1:Object) : int
   {
      return Unify.vo(param1.id,"YiPan.xml").level;
   }
   
   protected function setPropBody(param1:YiPanVo, param2:int) : void
   {
      var _loc11_:YiPanVo = null;
      var _loc7_:Array = null;
      var _loc10_:int = 0;
      var _loc5_:Object = null;
      var _loc6_:int = int(getLevel(param1));
      var _loc4_:int = int(getLevel(itemVoClone));
      var _loc9_:Object = {
         "attrs":itemVoClone.attrs,
         "exp":param2
      };
      var _loc3_:int = param1.id;
      _loc9_.id = param1.id;
      _loc9_.entityId = itemVoClone.entityId;
      while(_loc6_-- >= 0)
      {
         _loc11_ = Unify.vo(_loc3_--,"YiPan.xml");
         _loc7_ = AttributeValue.getNameValues(_loc11_);
         _loc10_ = 0;
         while(_loc10_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc10_];
            if(!_loc9_[_loc5_.numName])
            {
               _loc9_[_loc5_.numName] = 0;
            }
            if(_loc6_ == -1)
            {
               if(_loc9_.attrs.indexOf(_loc5_.numName) >= 0)
               {
                  _loc9_[_loc5_.numName] = Number(_loc9_[_loc5_.numName]) + Number(_loc11_[_loc5_.numName]);
               }
            }
            else
            {
               _loc9_[_loc5_.numName] = Number(_loc9_[_loc5_.numName]) + Number(_loc11_[_loc5_.numName]);
            }
            _loc10_++;
         }
      }
      var _loc8_:ItemVo = new ItemVo();
      _loc8_.buildFromObject(_loc9_);
      propBody.addPropByItemVo(_loc8_);
   }
   
   protected function getNextVo() : YiPanVo
   {
      currExp = exp;
      var _loc2_:int = 1;
      var _loc3_:int = int(id);
      yiPanName = currVo.name;
      yiPanVo = currVo;
      var _loc1_:YiPanVo = Unify.vo(_loc3_ + 1,"YiPan.xml");
      while(_loc1_ && _loc1_.value <= currExp)
      {
         _loc3_ = id + _loc2_++;
         _loc1_ = Unify.vo(_loc3_,"YiPan.xml");
         currExp -= _loc1_.value;
         yiPanName = _loc1_.name;
         yiPanVo = _loc1_;
         if(_loc1_.level == _loc1_.maxLevel)
         {
            break;
         }
      }
      if(yiPanVo.level == 0)
      {
         yiPanVo = yiPanVo.cloneYiPan;
         yiPanVo.value = _loc1_.value;
      }
      return yiPanVo;
   }
   
   public function clear() : void
   {
      this.txtName.text = this.txtExp.text = "";
      expProgress.value = 0;
   }
   
   public function get isMaxLevel() : Boolean
   {
      var _loc1_:YiPanVo = Unify.vo(propBody.prop.ID,"YiPan.xml");
      return _loc1_.level == _loc1_.maxLevel;
   }
}
