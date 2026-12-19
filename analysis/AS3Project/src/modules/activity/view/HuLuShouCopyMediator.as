package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HuLuShouCopyMediator extends ActivityCopyMediator
   {
      
      public function HuLuShouCopyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new HuLuShouCopyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.getBtn("btn_help").addEventListener("click",onClick);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
         _viewer.newAddEventListener("AGAIN_FIGHT",onSendMessage);
         _viewer.newAddEventListener("COPY_UPGRADE",onSendMessage);
         _viewer.newAddEventListener("COPY_DOWNGRADE",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == _viewer.getBtn("btn_help"))
         {
            facade.sendNotification("OPEN_ACTIVITY_HELP",HuLuShouCopyView(_viewer).helpData);
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(param1.type == "GOTO_COPY")
         {
            facade.sendNotification("cmdCreateBattle",param1.data);
            facade.sendNotification("CLOSE_MAIN");
         }
         else if(param1.type == "COPY_UPGRADE")
         {
            _loc3_ = new RequestVO("scene.copyHandler.upCopyLevel",{"copyId":param1.data},backFunction);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
         else if(param1.type == "COPY_DOWNGRADE")
         {
            _loc3_ = new RequestVO("scene.copyHandler.downCopyLevel",{"copyId":param1.data},backFunction);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
         else
         {
            _loc2_ = int(param1.data.copyId);
            _loc4_ = int(param1.data.YB);
            facade.sendNotification("AGAIN_FIGHT",{
               "copyId":_loc2_,
               "YB":_loc4_
            });
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1.copyId);
         _loc2_.level = param1.level;
         viewer.updateLevel(param1);
         if(param1.totalSpirit)
         {
            UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         }
      }
      
      override protected function closeMyself() : void
      {
         facade.sendNotification("CLOSE_MAIN");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HULUSHOU_COPY","UPDATE_TIME_REPEAT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_TIME_REPEAT":
               if(_viewer.parent)
               {
                  _viewer.updateActivity();
               }
               break;
            case "OPEN_HULUSHOU_COPY":
               container.addChild(_viewer);
               _viewer.setData(null);
         }
      }
      
      private function get viewer() : HuLuShouCopyView
      {
         return _viewer as HuLuShouCopyView;
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.getBtn("btn_help").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("GOTO_COPY",onSendMessage);
         viewer.newRemoveEventListener("GOTO_COPY",onSendMessage);
         viewer.newRemoveEventListener("COPY_UPGRADE",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

