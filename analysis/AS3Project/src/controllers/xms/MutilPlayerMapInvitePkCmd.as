package controllers.xms
{
   import com.game.engine.utils.SimpleTextLog;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MutilPlayerMapInvitePkCmd extends SimpleCommand
   {
      
      public static const Invite:int = 0;
      
      public static const Answer:int = 1;
      
      public static const EXIT:int = 3;
      
      public static const BROADCASET:int = 4;
      
      public static const GET_SERVRE_TIME:int = 5;
      
      public static const KICK:int = 6;
      
      private var route:String;
      
      private var op:int;
      
      private var callBack:Function;
      
      private var requ:RequestVO;
      
      public function MutilPlayerMapInvitePkCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc5_:WarnBar = null;
         if(Unify.doNotPk)
         {
            return;
         }
         if(param1.getType() == "server")
         {
            if(param1.getBody().type == "onRequestPK")
            {
               _loc2_ = param1.getBody().message;
               _loc3_ = _loc2_.name;
               _loc5_ = CreateComponent.createWarnBar("你确定接受" + _loc3_ + "的切磋邀请吗？");
               _loc5_.newAddEventListener("sure",onWarn);
               _loc5_.newAddEventListener("cancel",onWarn);
               _loc5_.setDownTime(10);
               _loc5_.data = [_loc2_.uid];
            }
            else if(param1.getBody().type == "onRequestPKResult")
            {
               CreateComponent.createAutoWarnBar("对方拒绝你的邀请");
            }
            return;
         }
         op = param1.getBody().op;
         callBack = param1.getBody().back;
         var _loc4_:Object = null;
         switch(op)
         {
            case 0:
               route = "map.mainlandHandler.requestPK";
               _loc4_ = param1.getBody();
               break;
            case 1:
               route = "map.mainlandHandler.doRequestPK";
               _loc4_ = param1.getBody();
               break;
            case 3:
               route = "map.mainlandHandler.endPk";
               break;
            case 4:
               route = "map.mainlandHandler.broadcast";
         }
         requ = new RequestVO(route,_loc4_,handReceiveOnRequest);
         facade.sendNotification("cmdRequestServer",requ);
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         if(param1.error)
         {
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         if(param1.code == 200)
         {
            if(op == 0)
            {
               SimpleTextLog.getIns().log("发出邀请成功");
            }
            else if(op == 1)
            {
               SimpleTextLog.getIns().log("发出邀请应答成功");
            }
            else if(op == 3)
            {
               SimpleTextLog.getIns().log("退出pk成功");
            }
            else if(op == 4)
            {
               trace("进入");
            }
            if(callBack != null)
            {
               callBack.call();
            }
         }
      }
      
      private function onWarn(param1:MoonEvent) : void
      {
         var _loc4_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:Array = _loc4_.data;
         var _loc3_:int = 0;
         if(param1.type == "sure")
         {
            _loc3_ = 1;
         }
         else
         {
            _loc3_ = 0;
         }
         facade.sendNotification("cmdMutilplayerInvite",{
            "op":1,
            "isAgree":_loc3_,
            "targetId":_loc2_[0]
         });
      }
   }
}

