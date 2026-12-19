package controllers.battle.qc
{
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCOnInviteCmd extends SimpleCommand
   {
      
      private var inviteeUserId:Number;
      
      private var inviteUserId:Number;
      
      public function QCOnInviteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:WarnBar = null;
         if(Unify.doNotPk)
         {
            return;
         }
         var _loc2_:Object = param1.getBody().message;
         var _loc5_:int = int(_loc2_.isInviteType);
         var _loc3_:String = _loc2_.inviteName;
         var _loc8_:int = int(_loc2_.inviteUserId);
         var _loc4_:int = int(_loc2_.inviteeUserId);
         var _loc6_:int = int(_loc2_.isAgree);
         var _loc7_:String = _loc2_.inviteRecordId;
         if(_loc5_ == 1)
         {
            _loc9_ = CreateComponent.createWarnBar("你确定接受" + _loc3_ + "的切磋邀请吗？");
            _loc9_.newAddEventListener("sure",onWarn);
            _loc9_.newAddEventListener("cancel",onWarn);
            _loc9_.setDownTime(10);
            _loc9_.data = [_loc8_];
         }
         else if(_loc5_ == 2)
         {
            if(_loc6_ == 1)
            {
               CreateComponent.createAutoWarnBar("对方拒绝你的邀请");
            }
            else if(_loc6_ == 2)
            {
               facade.sendNotification("cmdStartqc",{
                  "rid":_loc7_,
                  "uid":_loc4_
               });
            }
         }
      }
      
      private function onWarn(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:Array = _loc3_.data;
         if(param1.type == "sure")
         {
            facade.sendNotification("qcAnswerinvite",{
               "inviteUserId":_loc2_[0],
               "isAgree":2
            });
         }
         else
         {
            facade.sendNotification("qcAnswerinvite",{
               "inviteUserId":_loc2_[0],
               "isAgree":1
            });
         }
      }
   }
}

