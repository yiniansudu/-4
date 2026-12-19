package modules.fashionTran
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.FashionTransformVo;
   import modules.ModuleBasic;
   import modules.fashionTran.model.FaTranManager;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FashionTranModule extends ModuleBasic
   {
      
      private var nodes:Vector.<Node> = new Vector.<Node>();
      
      protected var onePageNum:int = 18;
      
      protected var numPagebar:McTabBar;
      
      protected var tabBar:McTabBar;
      
      protected var recordPage:int = 0;
      
      protected var datas:Vector.<FashionTransformVo>;
      
      public function FashionTranModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "fashionTran";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         createNodes(177,144,onePageNum,6,9,8);
         datas = FaTranManager.getIns().getData(0);
         createNumPageBar(datas.length,480,518);
         tabBar = getMcTabBar(["btn_1","btn_2","btn_3"],mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabBar)
         {
            datas = FaTranManager.getIns().getData(tabBar.tabbarIndex);
            updateViewer(0);
         }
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
      
      private function createNodes(param1:int, param2:int, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0) : void
      {
         var _loc8_:int = 0;
         var _loc7_:Node = null;
         _loc8_ = 0;
         while(_loc8_ < param3)
         {
            _loc7_ = new Node();
            mainContent.addChild(_loc7_);
            _loc7_.x = param1 + int(_loc8_ % param4) * (param5 + _loc7_.width);
            _loc7_.y = param2 + int(_loc8_ / param4) * (param6 + _loc7_.height);
            _loc7_.getBtn("btn_xz").addEventListener("click",onClick);
            nodes.push(_loc7_);
            _loc8_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Node = param1.currentTarget.parent.parent as Node;
         FaTranManager.getIns().doVo = _loc2_.vo;
         this.backFunction();
      }
      
      protected function createNumPageBar(param1:int, param2:int, param3:int) : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc4_:int = Math.ceil(param1 / onePageNum);
         if(_loc4_ >= 2)
         {
            numPagebar = getNumMcTabBar(param2,param3,_loc4_);
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         updateViewer(recordPage);
      }
      
      protected function updateViewer(param1:int) : void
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
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"mall");
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

import models.vo.module.FashionTransformVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropMessage;

class Node extends BasicView
{
   
   private var propMessage:PropMessage;
   
   public var vo:FashionTransformVo;
   
   public function Node()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "fashionTran";
      mainPanel = getMovieClip("mc_xzsz");
      this.addChild(mainPanel);
      propMessage = createPropBodyMessage(17,11,1);
   }
   
   public function setData(param1:FashionTransformVo) : void
   {
      this.vo = param1;
      removePropBodyAll(propMessage);
      var _loc2_:ItemVo = new ItemVo();
      _loc2_.id = param1.targetFashionId;
      propMessage.propBodys[0].addPropByItemVo(_loc2_);
      addPropBodyEvent(propMessage);
      tipType = "mall";
   }
}
