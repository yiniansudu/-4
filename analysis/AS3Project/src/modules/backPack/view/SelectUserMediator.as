package modules.backPack.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SelectUserMediator extends Mediator
   {
      
      private var _viewer:SelectUserView;
      
      private var container:Sprite;
      
      private var data:Object;
      
      public function SelectUserMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new SelectUserView();
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:RequestVO = null;
         var _loc2_:int = int(param1.data);
         var _loc3_:Object = {
            "itemId":data.itemId,
            "pNum":_loc2_
         };
         if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
         {
            _loc3_.backFun = backFunction;
            _loc3_.type = data.type;
            facade.sendNotification("CMD_SECOND_PASSWORD",_loc3_,"input");
            return;
         }
         _loc4_ = new RequestVO(data.type,_loc3_,backFunction);
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function backFunction(param1:Object) : void
      {
         facade.sendNotification("OPEN_BOX_COMPLETE",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT_USER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SELECT_USER" === _loc2_)
         {
            data = param1.getBody();
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

