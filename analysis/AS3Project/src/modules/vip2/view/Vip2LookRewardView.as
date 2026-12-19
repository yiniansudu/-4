package modules.vip2.view
{
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.module.VIPVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class Vip2LookRewardView extends BasicViewNumPage
   {
      
      private var tabbar:McTabBar;
      
      private var items:Array = [];
      
      private var datas:Object = {
         0:[],
         1:[]
      };
      
      private var currData:Array;
      
      private var txtTip:TextField;
      
      public function Vip2LookRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("lookRewardPanel");
         super.render();
         txtTip = this.createTextField(0,508,940,20,"center",16);
         this.onePageNum = 4;
         tabbar = this.getMcTabBar(["btn_1","btn_2"],mainPanel);
         tabbar.tabbarIndex = 0;
         this.createItem();
         this.createData();
      }
      
      private function createData() : void
      {
         var _loc6_:int = 0;
         var _loc5_:VIPVo = null;
         var _loc3_:RewardVo = null;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc4_:Vector.<VIPVo> = VipModelManager.getIns().vipVos;
         this.total = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            if(_loc5_.id > 0)
            {
               _loc3_ = ItemVoManager.getIns().getRewardById(_loc5_.rewardId);
               _loc1_ = _loc3_.itemIds;
               _loc2_ = _loc3_.nums;
               datas[0].push({
                  "frame":_loc5_.id,
                  "itemIds":_loc1_,
                  "nums":_loc2_
               });
               _loc1_ = _loc5_.vipDayItem.split(";");
               _loc2_ = _loc5_.vipDayItemNum.split(";");
               datas[1].push({
                  "frame":_loc5_.id + 10,
                  "itemIds":_loc1_,
                  "nums":_loc2_
               });
               this.total++;
            }
            _loc6_++;
         }
         currData = datas[0];
         this.createNumPageBar(this.total,470,461);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new Item(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,3,3,247,184);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(items.length > 0)
         {
            currData = datas[tabbar.tabbarIndex];
            numPagebar.tabbarIndex = 0;
         }
         txtTip.text = Unify.tip(481 + tabbar.tabbarIndex);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         this.hides(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = this.getIndex(_loc4_);
            if(_loc3_ < currData.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(currData[_loc3_]);
            }
            _loc4_++;
         }
      }
   }
}

import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("rewardItem");
      pMessage = this.createPropBodyMessage(101,3,5,5,13);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      this.getMc("icon").gotoAndStop(param1.frame);
      Unify.hide(pMessage.array);
      this.removePropBodyAll(pMessage);
      _loc2_ = 0;
      while(_loc2_ < param1.itemIds.length)
      {
         pMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(param1.itemIds[_loc2_],param1.nums[_loc2_]));
         pMessage.propBodys[_loc2_].visible = true;
         _loc2_++;
      }
      this.addPropBodyEvent(pMessage);
   }
}
