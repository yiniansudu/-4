package controllers
{
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import modules.achieve.model.AchieveModelManager;
   import modules.mail.model.MailManager;
   import modules.redPacket.model.RedPacketManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartRequestDataCmd extends SimpleCommand
   {
      
      public function StartRequestDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         "CMD_START_REQUEST_DATA";
         var _loc3_:Array = ["mail","redPacket"];
         if(param1.getBody())
         {
            _loc3_ = param1.getBody() as Array;
         }
         else
         {
            sendMessage2();
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_ == "mail")
            {
               getMail({});
            }
            else if(_loc2_ == "redPacket")
            {
               getRedPacket({});
            }
            _loc4_++;
         }
      }
      
      protected function sendMessage(param1:String, param2:Function, param3:Object = null) : void
      {
         var _loc4_:RequestProxy = new RequestProxy();
         _loc4_.sendMessage(param1,param2,param3);
      }
      
      public function getMail(param1:Object) : void
      {
         sendMessage("scene.mailHandler.getAllMail",getMailBack,param1);
      }
      
      private function getMailBack(param1:Object) : void
      {
         MailManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_MAIL");
      }
      
      public function getRedPacket(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getHolidayRedPacketData",getRedPacketBack,param1);
      }
      
      private function getRedPacketBack(param1:Object) : void
      {
         RedPacketManager.getIns().initData(param1);
      }
      
      private function sendMessage2() : void
      {
         sendMessage("scene.playerThirdHandler.getAchievementInfo",(function():*
         {
            var cb:Function;
            return cb = function(param1:Object):void
            {
               AchieveModelManager.getIns().setData(param1);
               AchieveModelManager.getIns().initContentData();
               if(param1.achievementReward)
               {
                  AchieveModelManager.getIns().setAchievementReward(param1.achievementReward);
               }
               facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_cj");
               facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_cb");
               facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_jn");
            };
         })(),{});
      }
   }
}

