package modules.zhouYin.view
{
   import models.vo.module.ZhouYinVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.zhouYin.model.ZhouYinProxy;
   
   public class ZYUpgradeView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var nextCfg:ZhouYinVo;
      
      protected var currCfg:ZhouYinVo;
      
      public function ZYUpgradeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         mainPanel = addMovieClip("upgradePanel");
         super.render();
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            _loc1_ = new ItemView(this.getMc("item" + _loc2_));
            items.push(_loc1_);
            _loc2_++;
         }
         pMessage = this.createPropBodyMessage(447,454);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemView = null;
         var _loc2_:int = int(param1);
         currCfg = Unify.vo(_loc2_,"ZhouYin.xml");
         nextCfg = Unify.vo(currCfg.nextZhouYin,"ZhouYin.xml");
         var _loc4_:Array = [currCfg,nextCfg];
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc3_ = items[_loc5_];
            _loc3_.setData(_loc4_[_loc5_]);
            _loc5_++;
         }
         setProp();
      }
      
      public function get param() : Object
      {
         var _loc1_:int = ZhouYinProxy.checkPNum(currCfg);
         return {
            "pNum":_loc1_,
            "id":nextCfg.id
         };
      }
      
      protected function setProp() : void
      {
         this.removePropBodyAll(pMessage);
         var _loc1_:int = nextCfg.itemId;
         var _loc2_:int = Unify.getItemNumById(_loc1_);
         pMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc1_));
         pMessage.propBodys[0].addFenShu(_loc2_ + "/" + nextCfg.num,_loc2_ >= nextCfg.num ? 62470 : 16711680);
         this.addPropBodyEvent(pMessage);
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ZhouYinVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;

class ItemView extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtDesc:TextField;
   
   private var txtValue:TextField;
   
   public function ItemView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtName = this.createTextField(41,18,136,25,"center",18,16776960);
      txtValue = this.createtTitleTextMultiline(5,85,110,150,"",0,14,0);
      txtDesc = this.createtTitleTextMultiline(5,265,212,77,"",0,14,0);
      this.addItem(txtName);
      this.addItem(txtValue);
      this.addItem(txtDesc);
   }
   
   public function setData(param1:ZhouYinVo) : void
   {
      var _loc3_:int = 0;
      var _loc2_:Object = null;
      txtName.text = param1.name + "Lv" + param1.lv;
      txtDesc.text = param1.describe;
      txtValue.text = "";
      var _loc4_:Array = AttributeValue.getNameValuesNumber(param1);
      _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = _loc4_[_loc3_];
         txtValue.appendText(_loc2_.name + "+" + _loc2_.num + "\n");
         _loc3_++;
      }
   }
}
