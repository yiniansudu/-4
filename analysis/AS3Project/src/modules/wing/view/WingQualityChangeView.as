package modules.wing.view
{
   import models.vo.wing.WingVo;
   import modules.basic.BasicView;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.wing.model.WingModelManager;
   
   public class WingQualityChangeView extends BasicView
   {
      
      private var wingVo:WingVo;
      
      private var propMessage:PropMessage;
      
      private var currText:TextItem;
      
      private var nextText:TextItem;
      
      public function WingQualityChangeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "wing";
         mainPanel = getMovieClip("quality_change_panel");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(205,180,3,3,180);
         currText = new TextItem();
         currText.x = 97;
         currText.y = 257;
         nextText = new TextItem();
         nextText.x = 558;
         nextText.y = 257;
         this.addChild(currText);
         this.addChild(nextText);
      }
      
      public function setData(param1:WingVo) : void
      {
         wingVo = param1;
         removePropBodyAll(propMessage);
         addProp();
      }
      
      private function addProp() : void
      {
         var _loc8_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:int = 0;
         var _loc3_:String = null;
         var _loc4_:uint = 0;
         var _loc6_:int = wingVo.evolveProp;
         var _loc7_:int = wingVo.evolvePropNum;
         var _loc5_:Array = new Array(wingVo.id,_loc6_,wingVo.nextWingId);
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc2_ = propMessage.propBodys[_loc8_];
            _loc2_.addProp(new Prop(_loc5_[_loc8_]));
            if(_loc8_ == 0)
            {
               currText.setData(wingVo.id);
            }
            else if(_loc8_ == 1)
            {
               _loc1_ = WingModelManager.getIns().washItemNum;
               _loc3_ = _loc7_ + "/" + _loc1_;
               _loc4_ = uint(_loc7_ <= _loc1_ ? 16777215 : 16711680);
               _loc2_.addFenShu(_loc3_,_loc4_);
               _loc2_.y = 41;
            }
            else
            {
               nextText.setData(wingVo.nextWingId);
            }
            _loc8_++;
         }
      }
      
      public function get wingId() : int
      {
         return wingVo.id;
      }
   }
}

import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.wing.WingVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.CreateComponent;
import modules.utils.prop.PropColor;

class TextItem extends BasicView
{
   
   private var nameTxt:TextField;
   
   private var featherNumTxt:TextField;
   
   private var describeTxt:TextField;
   
   private var values:Vector.<TextField> = new Vector.<TextField>();
   
   private var _wingVo:WingVo;
   
   public function TextItem()
   {
      super();
      nameTxt = CreateComponent.createTextField(0,0,287,27,"center",20);
      featherNumTxt = CreateComponent.createTextField(0,38,287,27,"center",18);
      describeTxt = CreateComponent.createTextField(0,74,287,27,"center",16,16737792);
      this.addChild(nameTxt);
      this.addChild(featherNumTxt);
      this.addChild(describeTxt);
   }
   
   public function setData(param1:int) : void
   {
      _wingVo = ItemVoManager.getIns().getWingVoById(param1);
      nameTxt.text = _wingVo.name;
      nameTxt.textColor = PropColor.getColorType(_wingVo.quality).color;
      featherNumTxt.text = "可装备羽毛数量:" + _wingVo.featherNum;
      describeTxt.text = "隐藏属性";
      updateValues();
   }
   
   private function removeValues() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      _loc2_ = 0;
      while(_loc2_ < values.length)
      {
         _loc1_ = values[_loc2_];
         this.removeChild(_loc1_);
         _loc2_++;
      }
      values.length = 0;
   }
   
   private function updateValues() : void
   {
      var _loc6_:int = 0;
      var _loc4_:String = null;
      var _loc1_:String = null;
      var _loc3_:String = null;
      var _loc2_:String = null;
      var _loc5_:TextField = null;
      removeValues();
      _loc6_ = 0;
      while(_loc6_ < _wingVo.openTs.length)
      {
         _loc4_ = AttributeValue.attributeToName(_wingVo.openTs[_loc6_]);
         _loc1_ = AttributeValue.attributeToPercent(_wingVo.openTs[_loc6_],_wingVo.attributVs[_loc6_]);
         _loc3_ = AttributeValue.attributeToPercent(_wingVo.openTs[_loc6_],_wingVo.openVs[_loc6_]);
         _loc2_ = _loc4_ + "+" + _loc1_ + "(羽毛总" + _loc4_ + "达到" + _loc3_ + ")";
         _loc5_ = CreateComponent.createTextField(0,100 + _loc6_ * 20,287,25,"center",16,0,false);
         _loc5_.text = _loc2_;
         this.addChild(_loc5_);
         values.push(_loc5_);
         _loc6_++;
      }
   }
}
