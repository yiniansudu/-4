package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.LevelModelManager;
   import models.vo.module.ActivityVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EDCChildMediator extends Mediator
   {
      
      protected var _viewer:EDCChildView;
      
      protected var container:Sprite;
      
      public function EDCChildMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new EDCChildView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         closeMyself();
      }
      
      protected function closeMyself() : void
      {
         facade.sendNotification("CLOSE_MAIN");
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc5_:ActivityVo = param1.data.vo;
         var _loc2_:int = int(param1.data.index);
         var _loc3_:int = int(_loc5_.targetDungeonIds[_loc2_]);
         var _loc4_:int = LevelModelManager.getIns().getLevelByID(_loc3_).consumePointTicket;
         facade.sendNotification("AGAIN_FIGHT",{
            "copyId":_loc3_,
            "YB":_loc4_
         },"-1");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EDCCHILD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_EDCCHILD" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("GOTO_COPY",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

