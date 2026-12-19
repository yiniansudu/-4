package modules.unionRedpacket
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.unionRedpacket.view.UnRedGetMediator;
   import modules.unionRedpacket.view.UnRedMyMediator;
   import modules.unionRedpacket.view.UnRedSetMediator;
   import modules.unionRedpacket.view.UnRedTotalMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionRedpacketMediator extends MediatorBasic
   {
      
      private var _viewer:UnionRedpacketModule;
      
      public function UnionRedpacketMediator(param1:String = null, param2:Object = null)
      {
         NAME = "UnionRedpacketMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as UnionRedpacketModule;
         super.onRegister();
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new UnRedSetMediator("UN_RED_SET_MEDIATOR",_viewer));
         facade.registerMediator(new UnRedMyMediator("UN_RED_MY_MEDIATOR",_viewer));
         facade.registerMediator(new UnRedGetMediator("UN_RED_GET_MEDIATOR",_viewer));
         facade.registerMediator(new UnRedTotalMediator("UN_RED_TOTAL_MEDIATOR",_viewer));
      }
      
      public function open(param1:int) : void
      {
         if(param1 == 1)
         {
            facade.sendNotification("OPEN_UN_RED_SET");
         }
         else if(param1 == 2)
         {
            facade.sendNotification("OPEN_UN_RED_MY");
         }
         else if(param1 == 3)
         {
            facade.sendNotification("OPEN_UN_RED_TOTAL");
         }
         else if(param1 == 4)
         {
            facade.sendNotification("OPEN_UN_RED_GET");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if(Const.CLOSE_MODULE === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("UN_RED_SET_MEDIATOR");
         facade.removeMediator("UN_RED_MY_MEDIATOR");
         facade.removeMediator("UN_RED_GET_MEDIATOR");
         facade.removeMediator("UN_RED_TOTAL_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

