package modules.createTeam.controller
{
   import controllers.team2.TeamHorseModelManager;
   import flash.display.MovieClip;
   import models.GameData;
   import models.proxys.RequestProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PingRoomCmd extends SimpleCommand
   {
      
      public static const TIME:int = 5000;
      
      public function PingRoomCmd()
      {
         super();
      }
      
      public static function setWeb(param1:MovieClip, param2:Object) : void
      {
         if(!param2)
         {
            param1.gotoAndStop(4);
            return;
         }
         if(param2.time <= 50)
         {
            param1.gotoAndStop(1);
         }
         else if(param2.time > 51 && param2.time <= 100)
         {
            param1.gotoAndStop(2);
         }
         else
         {
            param1.gotoAndStop(3);
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = param1.getBody().roomId;
         this.ping({"roomId":_loc2_});
      }
      
      public function ping(param1:Object) : void
      {
         param1.code = 200;
         param1.time = new Date().time;
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage("room.awaitHandler.ping",pingBack,param1);
      }
      
      private function pingBack(param1:Object) : void
      {
         var _loc2_:Number = new Date().time - param1.time;
         var _loc3_:Object = {
            "code":200,
            "time":_loc2_,
            "uid":GameData.uid,
            "roomId":param1.roomId
         };
         var _loc4_:RequestProxy = new RequestProxy();
         _loc4_.sendMessage("room.awaitHandler.broadcastMessagePingTime",null,_loc3_);
         TeamHorseModelManager.getIns().setTime(param1.serverTime);
      }
   }
}

