package modules.achieve
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import modules.ModuleBasic;
   import modules.achieve.model.AchieveComManager;
   import modules.achieve.model.AchieveModelManager;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   import org.moon.sun.McTreeCellRenderer;
   import org.moon.tree.Tree;
   import org.moon.tree.TreeEvent;
   
   public class AchieveModule extends ModuleBasic
   {
      
      private var tree:Tree;
      
      private var numPoint:NumberCom = new NumberCom();
      
      private var numBg:MovieClip;
      
      private var num:String;
      
      private var tabbar:McTabBar;
      
      public function AchieveModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         createTree();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "achieve";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         numBg = mainContent.numBg;
         numBg.stop();
         numPoint.setTextures(getClass("num"));
         numPoint.x = 529;
         numPoint.y = 505;
         numPoint.intervel = -4;
         mainContent.addChild(numPoint);
         this.createTabbar();
      }
      
      private function createTabbar() : void
      {
         var _loc1_:Array = ["btn_1","btn_2"];
         if(mainContent["btn_3"])
         {
            _loc1_.push("btn_3");
         }
         tabbar = this.getMcTabBar(_loc1_,mainContent);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(this.backFunction != null)
         {
            this.updateTreeItem();
            _loc2_ = {
               "type":"tabbar",
               "page":tabbar.tabbarIndex
            };
            this.updatePoint();
            this.backFunction(_loc2_);
            updateRedPoint2();
         }
      }
      
      public function initView() : void
      {
         tree.openId("1");
         updatePoint();
      }
      
      public function updatePoint() : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            numPoint.number = AchieveModelManager.getIns().point;
            numBg.gotoAndStop(1);
         }
         else
         {
            numPoint.number = AchieveModelManager.getIns().getRewardPoint(num);
            numBg.gotoAndStop(2);
         }
      }
      
      private function createTree() : void
      {
         var _loc1_:XML = AchieveModelManager.getIns().xml;
         McTreeCellRenderer.skinData[1] = getClass("btn1");
         McTreeCellRenderer.skinData[2] = getClass("btn2");
         McTreeCellRenderer.skinData[3] = getClass("label");
         tree = new Tree();
         tree.isCloseAll = true;
         tree.itemRenderer = McTreeCellRenderer;
         tree.treeWidth = 180;
         tree.x = 159;
         tree.y = 109;
         tree.dataProvider = _loc1_;
         tree.addEventListener("clickNode",onClickTreeNode);
         this.addChild(tree);
      }
      
      private function onClickTreeNode(param1:TreeEvent) : void
      {
         var _loc2_:Object = null;
         num = String(param1.item.data.id);
         if(num.length == 1)
         {
            num += "1";
            tree.openId(num);
         }
         if(this.backFunction != null)
         {
            _loc2_ = {
               "page":tabbar.tabbarIndex,
               "num":num,
               "label":param1.item.data.id
            };
            this.updatePoint();
            this.backFunction(_loc2_);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function updateRedPoint() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            _loc1_ = mainContent["btn_" + _loc2_];
            if(_loc1_.redPoint)
            {
               _loc1_.removeChild(_loc1_.redPoint);
               _loc1_.redPoint = null;
            }
            if(AchieveComManager.getIns().getHasRed(_loc2_))
            {
               _loc1_.redPoint = Unify.redPoint(16,8);
               _loc1_.addChild(_loc1_.redPoint);
            }
            _loc2_++;
         }
         updateRedPoint2();
      }
      
      public function updateRedPoint2() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Sprite = null;
         var _loc1_:Object = null;
         var _loc4_:Sprite = null;
         var _loc2_:Array = tree.treeCellArray;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc5_ = tabbar.tabbarIndex + 1;
            _loc3_ = _loc2_[_loc6_];
            _loc1_ = AchieveComManager.getIns().getChildHasRed(_loc5_);
            _loc4_ = _loc3_.getChildByName("redPoint") as Sprite;
            if(_loc4_)
            {
               _loc3_.removeChild(_loc4_);
            }
            if(_loc1_[String(_loc6_ + 1)])
            {
               _loc4_ = Unify.redPoint(10,8);
               _loc4_.name = "redPoint";
               _loc3_.addChild(_loc4_);
            }
            _loc6_++;
         }
      }
      
      public function updateTreeItem() : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc1_:McTreeCellRenderer = null;
         if(tabbar.tabbarIndex == 0)
         {
            _loc3_ = AchieveComManager.getIns().checkObj;
         }
         else
         {
            _loc3_ = AchieveComManager.getIns().rewardObj;
         }
         _loc4_ = 0;
         while(_loc4_ < tree.treeCellList.length)
         {
            _loc1_ = tree.treeCellList[_loc4_];
            _loc1_.removeIconMc();
            for(var _loc2_:String in _loc3_)
            {
               if(_loc2_ == _loc1_.data.id)
               {
                  if(_loc3_[_loc2_].isHas == true)
                  {
                     _loc1_.addIconMc(getMovieClip("has_icon"),97,3);
                     break;
                  }
               }
            }
            _loc4_++;
         }
      }
      
      override public function destroy() : void
      {
         if(tree)
         {
            tree.dispose();
            tree.removeEventListener("clickNode",onClickTreeNode);
            this.removeChild(tree);
            tree = null;
         }
         super.destroy();
      }
   }
}

