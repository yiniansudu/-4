package modules.soul.view
{
   import modules.utils.PercentText;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.SoulResetVo;
   import models.vo.module.SoulVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class SoulXiLingView extends SoulBasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var sureView:SureView;
      
      protected var washOnes:Array = [];
      
      protected var washOneTicke:int = 0;
      
      public var resetVo:SoulResetVo;
      
      public function SoulXiLingView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("xilingPanel");
         this.createProp();
         this.createText();
         sureView = new SureView(this.moduleName);
         sureView.newAddEventListener("event-click",onClick);
         this.getBtn("btn_sure_ticket").addEventListener("mouseOver",onOverAll);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
         var _loc2_:int = int(param1.data.replace);
         if(_loc2_ == 0)
         {
            this.updateItem(param1.data.currItemVo.orgData);
         }
         else
         {
            this.updateItem(param1.data.newItemVo.orgData);
         }
      }
      
      protected function createProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = this.createPropBodyMessage(0,0,3,1,0,0);
         var _loc2_:Array = ["魂器","道具","道具"];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            _loc4_++;
         }
         this.setFristPropBody();
         var _loc3_:Array = [];
         _loc4_ = 1;
         while(_loc4_ < propMessage.array.length)
         {
            _loc3_.push(propMessage.array[_loc4_]);
            _loc4_++;
         }
         Unify.displayRank(_loc3_,2,15,0,247,286);
      }
      
      protected function createText() : void
      {
         txtCurr = TextManager.createTextMultiline(202,398,210,110,16,0,true);
         this.addChild(txtCurr);
      }
      
      public function showSure(param1:Object) : void
      {
         this.addChild(sureView);
         sureView.showSure(param1,currItemVo);
      }
      
      protected function setWashOne(param1:Number, param2:Number, param3:String) : void
      {
         var _loc4_:SimpleButton = getSimpleButton("washOne");
         _loc4_.name = param3;
         _loc4_.x = param1;
         _loc4_.y = param2;
         this.addChild(_loc4_);
         _loc4_.addEventListener("click",onWashOne);
         _loc4_.addEventListener("mouseOver",onOverOne);
         washOnes.push(_loc4_);
      }
      
      protected function onOverOne(param1:MouseEvent) : void
      {
         var _loc2_:Object = resetVo.washItemOne;
         TipsManager.getIns().showSimpleHtml(Unify.tip(536,[_loc2_.num,_loc2_.name]),DisplayObject(param1.target));
      }
      
      protected function onOverAll(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         if(resetVo)
         {
            _loc2_ = resetVo.washItemAll;
            TipsManager.getIns().showSimpleHtml(Unify.tip(537,[_loc2_.num,_loc2_.name]),DisplayObject(param1.target));
         }
      }
      
      protected function removeWashOnes() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < washOnes.length)
         {
            _loc1_ = washOnes[_loc2_];
            _loc1_.removeEventListener("click",onWashOne);
            _loc1_.removeEventListener("mouseOver",onOverOne);
            this.removeChild(_loc1_);
            _loc1_ = null;
            _loc2_++;
         }
         washOnes.length = 0;
      }
      
      protected function onWashOne(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:Object = this.param;
         _loc3_["type"] = 2;
         _loc3_["attr"] = _loc2_.name;
         _loc3_["ticket"] = washOneTicke;
         this.newDispatchEvent("event-up",_loc3_);
      }
      
      override public function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = propMessage.propBodys[0];
         if(_loc1_.prop)
         {
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",this.currItemVo);
         }
         this.removePropBodyAll(propMessage);
         this.currItemVo = null;
         _loc2_ = 0;
         while(_loc2_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.icon.visible = true;
            _loc2_++;
         }
         this.update();
      }
      
      override public function update() : void
      {
         var _loc1_:int = 0;
         var _loc13_:int = 0;
         var _loc17_:Array = null;
         var _loc12_:String = null;
         var _loc9_:SoulVo = null;
         var _loc6_:int = 0;
         var _loc14_:Object = null;
         var _loc16_:String = null;
         var _loc3_:Array = null;
         var _loc18_:int = 0;
         var _loc4_:* = undefined;
         var _loc15_:String = null;
         var _loc7_:SoulResetVo = null;
         var _loc8_:Array = null;
         var _loc11_:Array = null;
         var _loc10_:PropBody = null;
         var _loc5_:ItemVo = null;
         var _loc2_:Object = null;
         if(currPropBody && currPropBody.prop)
         {
            _loc1_ = currItemVo.level;
            _loc13_ = currPropBody.prop.soulVo.quality;
            _loc17_ = AttributeValue.getNameValues(currPropBody.prop.soulVo,_loc1_);
            _loc12_ = "";
            _loc9_ = Unify.vo(currPropBody.prop.ID,"Soul.xml");
            resetVo = Unify.vo(currPropBody.prop.ID,"SoulReset.xml");
            this.removeWashOnes();
            _loc6_ = 0;
            while(_loc6_ < _loc17_.length)
            {
               _loc14_ = _loc17_[_loc6_];
               _loc16_ = _loc9_[_loc14_.numName];
               _loc3_ = _loc16_.split(";");
               _loc16_ = "";
               _loc18_ = 0;
               while(_loc18_ < _loc3_.length)
               {
                  _loc4_ = _loc3_[_loc18_];
                  _loc4_ = Math.abs(_loc4_) < 1 ? PercentText.ratio(_loc4_) : _loc4_;
                  _loc16_ += _loc4_;
                  if(_loc18_ == 0)
                  {
                     _loc16_ += "-";
                  }
                  _loc18_++;
               }
               _loc15_ = String(_loc14_.num).split("(")[0];
               _loc12_ += TipsManager.setColor(_loc14_.name + _loc14_.sign + _loc15_ + "（" + _loc16_ + "）\n","#fff8b9");
               setWashOne(420,400 + _loc6_ * 22,_loc14_.numName);
               _loc6_++;
            }
            txtCurr.htmlText = TipsManager.align(_loc12_);
            _loc7_ = Unify.vo(currPropBody.prop.ID,"SoulReset.xml");
            _loc8_ = _loc7_.itemId.split(";");
            _loc11_ = _loc7_.itemNum.split(";");
            _loc6_ = 1;
            while(_loc6_ < propMessage.array.length)
            {
               _loc10_ = propMessage.propBodys[_loc6_];
               _loc5_ = new ItemVo(_loc8_[_loc6_ - 1],_loc11_[_loc6_ - 1]);
               _loc10_.addPropByItemVo(_loc5_);
               _loc10_.icon.visible = false;
               _loc2_ = Unify.getShowFmFz(_loc5_.id,_loc5_.count);
               _loc10_.addFenShu(_loc2_.numFormat,_loc2_.color);
               _loc6_++;
            }
         }
         else
         {
            this.removeWashOnes();
            txtCurr.text = "";
         }
      }
      
      override public function dispose() : void
      {
         this.getBtn("btn_sure_ticket").removeEventListener("mouseOver",onOverAll);
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.SoulVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import org.moon.TextManager;
import org.moon.TipsManager;

class SureView extends BasicView
{
   
   protected var txtCurr:TextField;
   
   protected var txtNext:TextField;
   
   protected var currItemVo:ItemVo;
   
   protected var newItemVo:ItemVo;
   
   public function SureView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("xilingTwoSurePanel");
      this.createText();
      this.getBtn("btn_1").addEventListener("click",onClick);
      this.getBtn("btn_2").addEventListener("click",onClick);
   }
   
   protected function createText() : void
   {
      txtCurr = TextManager.createTextMultiline(156,414,170,110,16,0,true);
      txtNext = TextManager.createTextMultiline(360,414,170,110,16,0,true);
      this.addChild(txtCurr);
      this.addChild(txtNext);
   }
   
   public function showSure(param1:Object, param2:ItemVo) : void
   {
      var _loc9_:int = 0;
      var _loc7_:Object = null;
      this.newItemVo = new ItemVo();
      this.newItemVo.buildFromObject(param1);
      this.currItemVo = param2;
      var _loc3_:SoulVo = Unify.vo(param2.id,"Soul.xml");
      var _loc4_:SoulVo = _loc3_.cloneSoul;
      var _loc8_:SoulVo = _loc3_.cloneSoul;
      var _loc6_:Prop = new Prop(param2.id);
      _loc6_.itemVo = param2;
      _loc8_ = _loc6_.soulVo;
      _loc6_ = new Prop(param2.id);
      _loc6_.itemVo = newItemVo;
      _loc4_ = _loc6_.soulVo;
      var _loc10_:Array = AttributeValue.getNameValues(_loc8_,param2.level);
      var _loc5_:String = "";
      _loc9_ = 0;
      while(_loc9_ < _loc10_.length)
      {
         _loc7_ = _loc10_[_loc9_];
         _loc5_ += TipsManager.setColor(_loc7_.name + _loc7_.sign + _loc7_.num + "\n","#fff8b9");
         _loc9_++;
      }
      txtCurr.htmlText = _loc5_;
      _loc10_ = AttributeValue.getNameValues(_loc4_,newItemVo.level);
      _loc5_ = "";
      _loc9_ = 0;
      while(_loc9_ < _loc10_.length)
      {
         _loc7_ = _loc10_[_loc9_];
         _loc5_ += TipsManager.setColor(_loc7_.name + _loc7_.sign + _loc7_.num + "\n","#fff8b9");
         _loc9_++;
      }
      txtNext.htmlText = _loc5_;
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:int = 0;
      if(param1.currentTarget == this.getBtn("btn_2"))
      {
         _loc2_ = 1;
      }
      this.newDispatchEvent("event-click",{
         "replace":_loc2_,
         "newItemVo":newItemVo,
         "currItemVo":currItemVo
      });
      this.removeFromParent();
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn_1").removeEventListener("click",onClick);
      this.getBtn("btn_2").removeEventListener("click",onClick);
      super.dispose();
   }
}
