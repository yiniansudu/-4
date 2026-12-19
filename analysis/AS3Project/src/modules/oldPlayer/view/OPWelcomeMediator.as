package modules.oldPlayer.view
{
   import flash.display.Sprite;
   import models.GameData;
   import models.constants.Const;
   import modules.EventMediator;
   import modules.oldPlayer.model.OldPlayerProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPWelcomeMediator extends EventMediator
   {
      
      protected var viewer:OPWelcomeView = new OPWelcomeView();
      
      protected var proxy:OldPlayerProxy;
      
      public function OPWelcomeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("OldPlayerProxy") as OldPlayerProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
         else if(param1 == "btn_get")
         {
            proxy.getScoreReward({"index":0});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WELCOME","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_WELCOME":
               GameData.stage.addChild(viewer);
               break;
            case "UPDATE_REWARD":
               if(viewer.parent)
               {
                  facade.sendNotification(Const.CLOSE_MODULE);
               }
         }
      }
   }
}

