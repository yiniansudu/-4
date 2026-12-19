package modules.swordYi.view
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.text.TextField;
   import models.vo.module.SwordYiZhuanJingVo;
   import modules.basic.BasicView;
   import modules.swordYi.utils.SwordYiConst;
   import modules.utils.AttributeValue;
   
   public class AttrItem extends BasicView
   {
      
      protected var txtKey:TextField;
      
      protected var txtValue:TextField;
      
      protected var data:Object;
      
      public var index:int = 0;
      
      public function AttrItem(param1:String, param2:String)
      {
         this.moduleName = param1;
         this.name = param2;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip(this.name);
         mainPanel.gotoAndStop(1);
         super.render();
         txtKey = this.createTextField(6,2,34,20,"center",14,16578745);
         txtValue = this.createTextField(45,2,120,20);
         renderNext();
      }
      
      protected function renderNext() : void
      {
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         txtKey.text = AttributeValue.attributeToName(param1.name);
         txtValue.text = AttributeValue.attributeToPercent(param1.name,param1.value);
         mainPanel.gotoAndStop(1);
         SimpleTextLog.getIns().log("SWORDYI_ATTR_ITEM name=" + param1.name + " raw=" + param1.value + " keyText=" + txtKey.text + " valueText=" + txtValue.text + " itemVisible=" + this.visible + " panelVisible=" + mainPanel.visible + " children=" + this.numChildren);
      }
      
      public function setZero() : void
      {
         txtValue.text = "0";
      }
      
      public function unOpen() : void
      {
         mainPanel.gotoAndStop(2);
      }
      
      public function get attrName() : String
      {
         return this.data.name;
      }
      
      public function getAttrData() : Object
      {
         var _loc5_:String = null;
         var _loc6_:SwordYiZhuanJingVo = SwordYiConst.getZhuanJingVo();
         var _loc4_:Array = _loc6_.open.split(";");
         if(index == 0 || index == 1)
         {
            _loc5_ = _loc4_[0];
            _loc5_ = _loc5_.split(",")[index];
         }
         else
         {
            _loc5_ = _loc4_[index - 1];
         }
         var _loc2_:Array = _loc6_[_loc5_].split(";");
         var _loc1_:String = AttributeValue.attributeToName(_loc5_);
         var _loc3_:String = AttributeValue.attributeToPercent(_loc5_,_loc2_[0]) + "~" + AttributeValue.attributeToPercent(_loc5_,_loc2_[1]);
         return {
            "key":_loc5_,
            "keyName":_loc1_,
            "value":_loc3_
         };
      }
   }
}

