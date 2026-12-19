package modules.teacherStudent.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   
   public class LevelRewardView extends BasicView implements IData
   {
      
      private var items:Vector.<Item>;
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      public function LevelRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         this.moduleName = "teacherStudent";
         mainPanel = getMovieClip("levelReward_panel");
         this.addChild(mainPanel);
         createScroll();
         var _loc1_:Array = [];
         _loc3_ = 101;
         while(_loc3_ <= 110)
         {
            _loc2_ = Unify.getObjByArray(ItemVoManager.getIns().teacherRewardVos,"id",_loc3_);
            _loc2_ && _loc1_.push(_loc2_);
            _loc3_++;
         }
         createItem(_loc1_);
      }
      
      protected function createScroll() : void
      {
         container = new Sprite();
         container.graphics.drawRect(0,0,537,372);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,730,132,537,372,null);
         this.addChild(scrollBar);
      }
      
      public function get curMainPanel() : MovieClip
      {
         return getMainPanel();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            items[_loc2_].setData(param1);
            _loc2_++;
         }
      }
      
      public function createItem(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         items = new Vector.<Item>();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = new Item();
            _loc2_.createItem(param1[_loc3_]);
            _loc2_.x = 0;
            _loc2_.y = 93 * _loc3_;
            _loc2_.newAddEventListener("event-click",onClick);
            container.addChild(_loc2_);
            items.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].newRemoveEventListener("event-click",onClick);
            items[_loc1_].removeFromParent(true);
            items[_loc1_] = null;
            _loc1_++;
         }
         items.length = 0;
         items = null;
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.module.TeacherRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.utils.prop.PropMessage;

class Item extends BasicView implements IData
{
   
   private var propMessage:PropMessage;
   
   private var vo:TeacherRewardVo;
   
   private var icon:MovieClip;
   
   private var propNum:int = 4;
   
   private var rewardVo:RewardVo;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "teacherStudent";
      mainPanel = getMovieClip("reward_item");
      this.addChild(mainPanel);
      icon = getMc("mc_icon");
      icon.visible = false;
      getBtn("btn_lq").addEventListener("click",onClick);
      propMessage = createPropBodyMessage(157,18,propNum,propNum,5);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"giftId":vo.id});
   }
   
   public function setData(param1:Object) : void
   {
      if(param1[vo.id])
      {
         icon.visible = true;
         getBtn("btn_lq").visible = false;
      }
   }
   
   public function createItem(param1:Object) : void
   {
      var _loc3_:int = 0;
      var _loc2_:ItemVo = null;
      vo = param1 as TeacherRewardVo;
      getMc("mc_level").gotoAndStop(vo.id - 100);
      rewardVo = ItemVoManager.getIns().getRewardById(vo.rewardId);
      hidePropBody(propMessage);
      _loc3_ = 0;
      while(_loc3_ < rewardVo.itemIds.length)
      {
         _loc2_ = new ItemVo();
         _loc2_.setItemIdNum(rewardVo.itemIds[_loc3_],rewardVo.nums[_loc3_]);
         if(_loc3_ >= propNum)
         {
            throw new Error("等级礼包奖励超过" + propNum + "个");
         }
         propMessage.propBodys[_loc3_].visible = true;
         propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
         _loc3_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   override public function dispose() : void
   {
      getBtn("btn_lq").removeEventListener("click",onClick);
      removePropBodyAll(propMessage);
      propMessage.removeFromParent(true);
      propMessage = null;
   }
}
