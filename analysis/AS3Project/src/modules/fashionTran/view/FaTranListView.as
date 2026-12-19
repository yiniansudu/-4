package modules.fashionTran.view
{
   import models.vo.module.FashionTransformVo;
   import modules.basic.BasicViewNumPage;
   import modules.fashionTran.model.FaTranManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FaTranListView extends BasicViewNumPage
   {
      
      protected var nodes:Vector.<Node> = new Vector.<Node>();
      
      protected var tabBar:McTabBar;
      
      protected var datas:Vector.<FashionTransformVo>;
      
      public function FaTranListView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Node = null;
         this.moduleName = "fashionTran";
         mainPanel = getMovieClip("list_panel");
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Node();
            mainPanel.addChild(_loc1_);
            _loc1_.x = 220;
            _loc1_.y = 115 + _loc2_ * 93;
            nodes.push(_loc1_);
            _loc2_++;
         }
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         tabBar = getMcTabBar(["btn_1","btn_2","btn_3","btn_4","btn_5"],mainPanel);
         tabBar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         update();
      }
      
      public function update() : void
      {
         datas = FaTranManager.getIns().getListSameVos(tabBar.tabbarIndex);
         createNumPageBar(datas.length,470,500);
      }
      
      private function removeNodes() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Node = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = nodes[_loc2_];
            _loc1_.visible = false;
            _loc2_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Node = null;
         var _loc3_:Vector.<FashionTransformVo> = FaTranManager.getIns().getCurrentPageVector(datas,onePageNum,param1);
         removeNodes();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = nodes[_loc4_];
            _loc2_.visible = true;
            _loc2_.setData(_loc3_[_loc4_]);
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.Bitmap;
import flash.text.TextField;
import models.vo.module.FashionTransformVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class Node extends BasicView
{
   
   private var vo:FashionTransformVo;
   
   private var propMessage:PropMessage;
   
   public function Node()
   {
      this.moduleName = "fashionTran";
      super();
   }
   
   public function setData(param1:FashionTransformVo) : void
   {
      var _loc7_:int = 0;
      var _loc4_:ItemVo = null;
      var _loc6_:TextField = null;
      var _loc3_:Bitmap = null;
      tipType = "mall";
      this.vo = param1;
      removeData();
      var _loc5_:int = int(param1.itemIds.length);
      propMessage = createPropBodyMessage(0,0,_loc5_,_loc5_,50);
      var _loc2_:PropBody = propMessage.propBodys[_loc5_ - 1];
      _loc2_.x += 40;
      _loc7_ = 0;
      while(_loc7_ < _loc5_)
      {
         _loc2_ = propMessage.propBodys[_loc7_];
         _loc4_ = new ItemVo();
         _loc4_.id = param1.itemIds[_loc7_];
         _loc4_.count = param1.nums[_loc7_];
         _loc2_.addPropByItemVo(_loc4_);
         _loc6_ = CreateComponent.createTextField(_loc2_.x - 10,62,81,20,"center",14,0,false);
         this.addChild(_loc6_);
         _loc6_.text = ItemVoManager.getIns().getPropName(param1.itemIds[_loc7_]);
         _loc7_++;
      }
      addPropBodyEvent(propMessage);
      _loc5_--;
      _loc7_ = 0;
      while(_loc7_ < _loc5_)
      {
         if(_loc7_ < _loc5_ - 1)
         {
            _loc3_ = getBitmap("add");
         }
         else
         {
            _loc3_ = getBitmap("arrow");
         }
         this.addChild(_loc3_);
         _loc3_.y = 11;
         _loc3_.x = 65 + _loc7_ * 103;
         if(_loc7_ == _loc5_ - 1)
         {
            _loc3_.x += 10;
         }
         _loc7_++;
      }
   }
   
   private function removeData() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
      }
      this.removeChildAll(0);
   }
}
