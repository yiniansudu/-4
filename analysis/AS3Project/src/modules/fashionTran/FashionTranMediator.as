package modules.fashionTran
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.fashionTran.view.FaTranDoMediator;
   import modules.fashionTran.view.FaTranListMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionTranMediator extends MediatorBasic
   {
      
      private var _viewer:FashionTranModule;
      
      public function FashionTranMediator(param1:String = null, param2:Object = null)
      {
         NAME = "FashionTranMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as FashionTranModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction() : void
      {
         facade.sendNotification("OPEN_FA_TRAN_DO");
         _viewer;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new FaTranListMediator("FA_TRAN_LIST_MEDIATOR",_viewer));
         facade.registerMediator(new FaTranDoMediator("FA_TRAN_DO_MEDIATOR",_viewer));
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
         facade.removeMediator("FA_TRAN_LIST_MEDIATOR");
         facade.removeMediator("FA_TRAN_DO_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

