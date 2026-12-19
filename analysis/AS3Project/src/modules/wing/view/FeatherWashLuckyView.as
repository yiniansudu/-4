package modules.wing.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.wing.model.WingModelManager;
   
   public class FeatherWashLuckyView extends BasicView
   {
      
      protected var txtTip:TextField;
      
      protected var itemLeft:TextItem;
      
      protected var itemRight:TextItem;
      
      protected var vo:FeatherVo;
      
      protected var help:BasicHelp;
      
      protected var itemVo:ItemVo;
      
      protected var wingItemVo:WingItemVo;
      
      protected var txtTotal:TextField;
      
      protected var txtCurr:TextField;
      
      protected var washLuckyBg:MovieClip;
      
      public function FeatherWashLuckyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("feather_lucky_change");
         super.render();
         txtTotal = this.createTextField(441,406,66,23,"center",16);
         txtCurr = this.createTextField(393,447,164,23,"center",16,0,false);
         itemLeft = new TextItem(0);
         itemRight = new TextItem(1);
         itemLeft.x = 160;
         itemLeft.y = 126;
         itemRight.x = 550;
         itemRight.y = 126;
         this.addChild(itemLeft);
         this.addChild(itemRight);
         washLuckyBg = this.getMc("washLuckyBg");
      }
      
      public function setData(param1:Object) : void
      {
         itemVo = param1.itemVo;
         wingItemVo = param1.wingItemVo;
         vo = Unify.vo(itemVo.id,"Feather.xml");
         itemLeft.setData(itemVo);
         itemRight.setDataRight(itemVo,vo);
         washLuckyBg.gotoAndStop(itemLeft.number);
         updateTxt();
      }
      
      public function get canWash() : Boolean
      {
         if(itemLeft.attrs == itemRight.attrs)
         {
            this.alert(391);
            return false;
         }
         return true;
      }
      
      public function get tips() : String
      {
         return Unify.tip(392,[vo.luckyReset,vo.name]);
      }
      
      public function get param() : Object
      {
         var _loc1_:int = wingItemVo.id;
         return {
            "eId":itemVo.entityId,
            "pos":itemVo.pos,
            "wingId":_loc1_,
            "pNum":ClickRoleHead.pNum
         };
      }
      
      public function updateTxt() : void
      {
         txtTotal.text = "" + WingModelManager.getIns().lucky;
         txtCurr.text = "消耗强运值：" + vo.luckyReset;
      }
   }
}

import flash.text.TextField;
import models.vo.players.ItemVo;
import models.vo.wing.FeatherVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import modules.wing.model.WingModelManager;
import org.moon.TipsManager;

class TextItem extends BasicView
{
   
   protected var propMessage:PropMessage;
   
   protected var txts:Array = [];
   
   protected var txtName:TextField;
   
   protected var array:Array;
   
   public var number:int = 0;
   
   public function TextItem(param1:int = 0)
   {
      var _loc2_:int = 0;
      super();
      propMessage = this.createPropBodyMessage(80,0,1);
      txtName = this.createTextField(18,68,182,25,"center",18);
      _loc2_ = 0;
      while(_loc2_ < 4)
      {
         txts.push(this.createTextField(20,113 + _loc2_ * 45,182,25,"center",16,16776960));
         _loc2_++;
      }
   }
   
   public function setData(param1:Object) : void
   {
      this.removePropBodyAll(propMessage);
      var _loc4_:ItemVo = param1 as ItemVo;
      var _loc2_:PropBody = propMessage.propBodys[0];
      _loc2_.addPropByItemVo(_loc4_);
      txtName.htmlText = TipsManager.selectColor(_loc2_.prop.Name,_loc2_.prop.Quality.color);
      var _loc3_:FeatherVo = Unify.vo(_loc4_.id,"Feather.xml").cloneFeather;
      _loc3_.buildFromObject(_loc4_.orgData);
      array = AttributeValue.getNameValues(_loc3_);
      this.setText(array);
   }
   
   public function clear() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < txts.length)
      {
         txts[_loc1_].text = "";
         _loc1_++;
      }
   }
   
   private function setText(param1:Array, param2:Object = null) : void
   {
      var _loc9_:int = 0;
      var _loc7_:Object = null;
      var _loc3_:String = null;
      var _loc8_:TextField = null;
      var _loc6_:* = undefined;
      var _loc5_:String = null;
      var _loc4_:String = null;
      this.clear();
      number = array.length;
      _loc9_ = 0;
      while(_loc9_ < number)
      {
         _loc7_ = array[_loc9_];
         _loc3_ = _loc7_.num;
         _loc8_ = txts[_loc9_];
         if(param2 && param2.hasOwnProperty(_loc7_.numName))
         {
            _loc3_ = param2[_loc7_.numName].split(";")[1];
            if(AttributeValue.isPercent(_loc7_.numName))
            {
               _loc3_ = 100 * Number(_loc3_) + "%";
            }
         }
         _loc5_ = "";
         if(_loc3_.split("%").length == 2)
         {
            _loc6_ = _loc3_.split("%")[0];
            _loc6_ = _loc6_ / 100;
            _loc5_ = "%";
         }
         else
         {
            _loc6_ = _loc3_;
         }
         _loc4_ = WingModelManager.getIns().changeColor(_loc7_.numName,_loc7_.name + _loc7_.sign,_loc6_,_loc5_);
         _loc8_.htmlText = _loc4_;
         _loc9_++;
      }
   }
   
   public function setDataRight(param1:Object, param2:FeatherVo) : void
   {
      this.setData(param1);
      var _loc3_:Object = param2.cloneToObject();
      this.setText(array,_loc3_);
   }
   
   public function get attrs() : String
   {
      var _loc3_:int = 0;
      var _loc2_:TextField = null;
      var _loc1_:String = "";
      _loc3_ = 0;
      while(_loc3_ < txts.length)
      {
         _loc2_ = txts[_loc3_];
         _loc1_ += _loc2_.text;
         _loc3_++;
      }
      return _loc1_;
   }
}
