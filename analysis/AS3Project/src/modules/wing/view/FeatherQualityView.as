package modules.wing.view
{
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherAdvanceVo;
   import models.vo.wing.WingItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class FeatherQualityView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var txtTip:TextField;
      
      protected var itemLeft:TextItem;
      
      protected var itemRight:TextItem;
      
      protected var vo:FeatherAdvanceVo;
      
      protected var help:BasicHelp;
      
      protected var itemVo:ItemVo;
      
      protected var wingItemVo:WingItemVo;
      
      public function FeatherQualityView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("feather_quality_change");
         super.render();
         propMessage = this.createPropBodyMessage(405,380,2,2,7);
         this.createTitleText(360,485,200,"",388,"center",16);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(389);
         itemLeft = new TextItem(0);
         itemRight = new TextItem(1);
         itemLeft.x = 177;
         itemLeft.y = 149;
         itemRight.x = 532;
         itemRight.y = 149;
         this.addChild(itemLeft);
         this.addChild(itemRight);
         this.addMcButton(472,352);
      }
      
      public function setData(param1:Object) : void
      {
         itemVo = param1.itemVo;
         wingItemVo = param1.wingItemVo;
         vo = Unify.vo(itemVo.id,"FeatherAdvance.xml");
         this.updateItem();
      }
      
      public function updateItem() : void
      {
         var _loc5_:int = 0;
         var _loc1_:PropBody = null;
         var _loc4_:Object = null;
         var _loc3_:Array = vo.itemId.split(";");
         var _loc2_:Array = vo.itemNum.split(";");
         this.removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc1_.addPropByItemVo(new ItemVo(_loc3_[_loc5_],0));
            _loc4_ = Unify.getShowFmFz(_loc3_[_loc5_],_loc2_[_loc5_]);
            _loc1_.addFenShu(_loc4_.numFormat,_loc4_.color);
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
         itemLeft.setData(itemVo);
         itemRight.setDataRight(itemVo,vo);
      }
      
      public function addMcButton(param1:int, param2:int) : void
      {
         var x:int = param1;
         var y:int = param2;
         CreateComponent.createMcButtonGet(x,y,this,function(param1:*):void
         {
            Unify.openModule("shop");
         });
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
   }
}

import flash.text.TextField;
import models.vo.players.ItemVo;
import models.vo.wing.FeatherAdvanceVo;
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
   
   protected var txtXx:TextField;
   
   protected var txtFs:TextField;
   
   protected var txtName:TextField;
   
   public function TextItem(param1:int = 0)
   {
      var _loc2_:int = 0;
      super();
      propMessage = this.createPropBodyMessage(80,24,1);
      txtName = this.createTextField(20,-1,182,25,"center",18);
      _loc2_ = 0;
      while(_loc2_ < 3)
      {
         txts.push(this.createTextField(20,96 + _loc2_ * 44,182,25,"center",16,16776960));
         _loc2_++;
      }
      if(param1)
      {
         txtXx = this.createTextField(60,222,110,25,"left",16,16776960);
         txtFs = this.createTextField(60,253,110,25,"left",16,16776960);
      }
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc3_:Object = null;
      var _loc4_:TextField = null;
      this.removePropBodyAll(propMessage);
      var _loc7_:ItemVo = param1 as ItemVo;
      var _loc2_:PropBody = propMessage.propBodys[0];
      _loc2_.addPropByItemVo(_loc7_);
      txtName.htmlText = TipsManager.selectColor(_loc2_.prop.Name,_loc2_.prop.Quality.color);
      var _loc6_:Array = AttributeValue.getNameValues(_loc7_);
      _loc5_ = 0;
      while(_loc5_ < _loc6_.length)
      {
         _loc3_ = _loc6_[_loc5_];
         _loc4_ = txts[_loc5_];
         _loc4_.text = _loc3_.name + _loc3_.sign + _loc3_.num;
         _loc5_++;
      }
   }
   
   public function setDataRight(param1:Object, param2:FeatherAdvanceVo) : void
   {
      var _loc7_:int = 0;
      var _loc5_:Object = null;
      var _loc6_:TextField = null;
      var _loc9_:ItemVo = new ItemVo();
      _loc9_.buildFromObject(param1.orgData);
      _loc9_.id = param2.targetId;
      this.setData(_loc9_);
      var _loc4_:FeatherVo = Unify.vo(_loc9_.id,"Feather.xml");
      var _loc8_:Array = AttributeValue.getNameValues(_loc4_);
      _loc7_ = 0;
      while(_loc7_ < _loc8_.length)
      {
         _loc5_ = _loc8_[_loc7_];
         if(_loc5_.name == "吸血")
         {
            txtXx.text = _loc5_.name + _loc5_.sign + _loc5_.num;
         }
         else if(_loc5_.name == "反伤")
         {
            txtFs.text = _loc5_.name + _loc5_.sign + _loc5_.num;
         }
         _loc7_++;
      }
      var _loc3_:Object = WingModelManager.getIns().featherAdvance(param2.id,param2.targetId,Unify.cloneToObject(param1.orgData));
      _loc8_ = AttributeValue.getNameValues(_loc3_);
      _loc7_ = 0;
      while(_loc7_ < _loc8_.length)
      {
         _loc5_ = _loc8_[_loc7_];
         _loc6_ = txts[_loc7_];
         _loc6_.text = _loc5_.name + _loc5_.sign + _loc5_.num;
         _loc7_++;
      }
   }
}
