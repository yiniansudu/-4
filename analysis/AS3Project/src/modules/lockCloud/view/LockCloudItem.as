package modules.lockCloud.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.managers.RecordNewManager;
   import models.vo.module.DungeonRewardVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   
   public class LockCloudItem extends BasicView implements IData
   {
      
      public static const ACTIVITY:String = "btn_activity";
      
      public static const REWARD:String = "btn_reward";
      
      public static const BATTLE:String = "btn_battle";
      
      private var item:ItemBasic;
      
      private var vo:DungeonRewardVo;
      
      public function LockCloudItem()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         vo = param1 as DungeonRewardVo;
         if(RecordNewManager.getIns().activeList.hasOwnProperty(vo.activityId))
         {
            item = new ItemBattle();
            this.addChild(item);
         }
         else
         {
            item = new ItemActivity();
            this.addChild(item);
         }
         item.setData(vo);
         addEvent();
      }
      
      private function removeEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < item.container.numChildren)
         {
            _loc1_ = item.container.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.removeEventListener("click",onClick);
            }
            _loc2_++;
         }
      }
      
      private function addEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < item.container.numChildren)
         {
            _loc1_ = item.container.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.addEventListener("click",onClick);
            }
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:Object = {"type":_loc2_.name};
         switch(_loc2_.name)
         {
            case "btn_activity":
               _loc3_.activeId = vo.activityId;
               _loc3_.cdkey = item.cdkey;
               break;
            case "btn_reward":
               _loc3_.activeId = vo.activityId;
               break;
            case "btn_battle":
               _loc3_.battleId = vo.dungeonId;
         }
         this.newDispatchEvent("event-click",_loc3_);
      }
      
      public function update() : void
      {
         if(item is ItemActivity)
         {
            if(RecordNewManager.getIns().activeList.hasOwnProperty(vo.activityId))
            {
               removeEvent();
               item.removeFromParent(true);
               item = null;
               item = new ItemBattle();
               item.setData(vo);
               this.addChild(item);
               addEvent();
            }
         }
         else
         {
            item.update();
         }
      }
      
      public function get activityId() : int
      {
         return vo.activityId;
      }
      
      override public function dispose() : void
      {
         removeEvent();
         super.dispose();
      }
   }
}

