package modules.fishing.view
{
   import flash.display.Sprite;
   import models.constants.Const;
   import modules.EventMediator;
   import modules.fishing.model.FishingProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FishGameMediator extends EventMediator
   {
      
      protected var viewer:FishGameView;
      
      protected var help:FishHelpView;
      
      protected var record:FishRecordView;
      
      protected var proxy:FishingProxy;
      
      public function FishGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initViewr(param3);
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as FishingProxy;
         viewer.newAddEventListener("complete",onSend);
      }
      
      private function initViewr(param1:String) : void
      {
         help = new FishHelpView();
         record = new FishRecordView();
         help.setModuleName(param1);
         record.setModuleName(param1);
         viewer = new FishGameView();
         viewer.help = help;
         viewer.record = record;
      }
      
      private function onSend(param1:MoonEvent) : void
      {
         proxy.getFish(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
         else if(param1 == "btn_help")
         {
            viewer.addChild(help);
         }
         else if(param1 == "btn_record")
         {
            viewer.addChild(record);
            record.setData();
         }
         else if(param1 == "btn_main")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_shop")
         {
            facade.sendNotification("CMD_CREATE_SHOP",21);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FISH_GAME","GET_FISH","CLOSE_OVER_WIN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_FISH_GAME":
               container.addChild(viewer);
               if(FishingProxy.cdTime > 0)
               {
                  viewer.showCd();
               }
               break;
            case "GET_FISH":
               viewer.getFishShow(param1.getBody());
               break;
            case "CLOSE_OVER_WIN":
               viewer.closeOverWin();
         }
      }
   }
}

