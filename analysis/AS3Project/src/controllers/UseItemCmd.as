package controllers
{
   import models.GameData;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UseItemCmd extends SimpleCommand
   {
      
      private var proxy:RequestProxy;
      
      private var callBack:Function;
      
      private var param:Object;
      
      private var type:String;
      
      private var propType:int;
      
      private var tips:String;
      
      public function UseItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_USE_ITEM";
         proxy = new RequestProxy();
         var _loc2_:Object = param1.getBody();
         param = _loc2_.param;
         type = _loc2_.type;
         propType = _loc2_.propType;
         callBack = _loc2_.callBack;
         switch(propType - 30)
         {
            case 0:
               this.sameCard();
               break;
            default:
               this.sendMessage();
         }
      }
      
      private function sameCard() : void
      {
         var name:String = GameData.token.split("|")[2];
         name = Unify.getSimpleString(name);
         tips = ItemVoManager.getIns().getTipReplace(193,name);
         proxy.againSure(0,tips).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage();
            };
         })();
      }
      
      private function sendMessage() : void
      {
         if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
         {
            param.backFun = backFun;
            param.type = type;
            facade.sendNotification("CMD_SECOND_PASSWORD",param,"input");
         }
         else
         {
            proxy.sendMessage(type,backFun,param);
         }
      }
      
      private function backFun(param1:*) : void
      {
         if(Boolean(callBack))
         {
            callBack(param1);
         }
      }
   }
}

