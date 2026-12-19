package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LevelRewardMediator extends TSMediator
   {
      
      public function LevelRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new LevelRewardView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.setStudentGift(param1.data);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            view.removeFromParent();
         }
      }
      
      override protected function setList() : void
      {
         super.setList();
         list.push("OPEN_LEVEL_REWARD");
         list.push("scene.socialHandler.getPrenticeLevelGift");
      }
      
      override public function listNotificationInterests() : Array
      {
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("scene.socialHandler.getPrenticeLevelGift" === _loc2_)
         {
            if(view.parent)
            {
               view.setData(proxy.accountInfoVo.gift);
            }
         }
      }
      
      override protected function setData() : void
      {
         view.setData(proxy.accountInfoVo.gift);
      }
      
      private function get view() : LevelRewardView
      {
         return LevelRewardView(_viewer);
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("event-click",onSendMessage);
         super.onRemove();
      }
   }
}

